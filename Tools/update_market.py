#!/usr/bin/env python3
"""Toolbox market updater: public hourly auction snapshots -> Toolbox/Data/Market.lua.

Source: the public price bucket at https://prices.twinmap.app/prices (no account, no credentials). Per house it
publishes <region>/<house>.json (lots on sale as [unit price, units] per item key, from Blizzard's hourly snapshot),
<region>/<house>/hours.json (the last 24 snapshots: [lowest, typical, units] per key) and <region>/<house>/<day>.json
(per day: [lowest, mean typical, mean units, hours seen]). Only the endpoint and the JSON layout were learned from
Twinmap (GPL-3.0, formats and protocols only, clean-room); this file is Toolbox's own code.

Detection: region from <WoW>/WTF/Config.wtf (SET portal), faction from ToolboxDB (WTF/Account/*/SavedVariables/
Toolbox.lua); ruleset 2 (Normal) unless %APPDATA%\\Toolbox\\market.json says otherwise ({"region", "ruleset",
"faction"} override any detected value). Houses: own faction plus the neutral Blackwater house of that ruleset.

Interval: the bucket gets a new snapshot about once an hour; the task asks every 15 minutes and an unchanged house
answers 304 to its ETag, so nothing is written then.

  python update_market.py --setup         print what was detected and the steps to start the updates
  python update_market.py --once          fetch once and write Data/Market.lua (default)
  python update_market.py --probe         print what was detected and the houses that would be asked
  python update_market.py --install-task  run --once every 15 minutes (Windows Task Scheduler)

Exit codes: 0 written or skipped (no new snapshot), 1 error. Python 3.10+ standard library only.
"""
# Made by Kirchlive  Beta push not for Share or Curseforge
import argparse
import json
import logging
import logging.handlers
import os
import re
import subprocess
import sys
import time
import urllib.error
import urllib.request
from datetime import datetime, timedelta
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent           # Toolbox/
WOW = ROOT.parent.parent.parent                          # Toolbox -> AddOns -> Interface -> WoW folder
OUT = ROOT / 'Data' / 'Market.lua'
PRICES = 'https://prices.twinmap.app/prices'
REGIONS = ('eu', 'us', 'kr', 'tw')
# The houses of each ruleset (alliance, horde, neutral Blackwater); the same numbers in every region.
RULESET_HOUSES = {1: {'alliance': 110, 'horde': 113, 'neutral': 116}, 2: {'alliance': 111, 'horde': 114, 'neutral': 117},
                  3: {'alliance': 119, 'horde': 120, 'neutral': 121},
                  15: {'alliance': 123, 'horde': 124, 'neutral': 125}}
MAX_UNITS = 1500        # cheap units kept per item: enough to price a full 1-300 route
MAX_TIERS = 16          # price levels kept per item
TASK_NAME = 'Toolbox Market Update'
log = logging.getLogger('toolbox.market')


# ---------------------------------------------------------------------------------------------------------------
# Local folders and files (Windows %APPDATA% / %LOCALAPPDATA%; WSL asks cmd.exe; TOOLBOX_* overrides for tests)
# ---------------------------------------------------------------------------------------------------------------
def _windows_env(name):
    value = os.environ.get(name)
    if value:
        return Path(value)
    try:  # WSL: the Windows variable, mapped to /mnt/<drive>/...
        raw = subprocess.run(['cmd.exe', '/c', 'echo', f'%{name}%'], capture_output=True, text=True,
                             timeout=10).stdout.strip()
        if raw and '%' not in raw:
            win = subprocess.run(['wslpath', raw], capture_output=True, text=True, timeout=10).stdout.strip()
            if win:
                return Path(win)
    except (OSError, subprocess.SubprocessError):
        pass
    return Path.home() / ('.config' if name == 'APPDATA' else '.cache')


def appdata():
    return Path(os.environ['TOOLBOX_APPDATA']) if os.environ.get('TOOLBOX_APPDATA') else _windows_env('APPDATA') / 'Toolbox'


def localdata():
    if os.environ.get('TOOLBOX_LOCALAPPDATA'):
        return Path(os.environ['TOOLBOX_LOCALAPPDATA'])
    return _windows_env('LOCALAPPDATA') / 'Toolbox'


def read_json(path, default):
    try:
        return json.loads(Path(path).read_text(encoding='utf-8'))
    except (OSError, ValueError):
        return default


# ---------------------------------------------------------------------------------------------------------------
# Detection: region, ruleset, faction
# ---------------------------------------------------------------------------------------------------------------
def detect(wow=WOW):
    """-> {'region', 'ruleset', 'faction'} from the game folder; market.json overrides any of them."""
    cfg = {'region': 'eu', 'ruleset': 2, 'faction': 'horde'}
    try:
        portal = re.search(r'SET portal "(\w+)"', (Path(wow) / 'WTF' / 'Config.wtf').read_text(encoding='utf-8',
                                                                                          errors='replace'))
        if portal and portal.group(1).lower() in REGIONS:
            cfg['region'] = portal.group(1).lower()
    except OSError:
        pass
    counts = {}
    for sv in Path(wow).glob('WTF/Account/*/SavedVariables/Toolbox.lua'):
        try:
            text = sv.read_text(encoding='utf-8', errors='replace')
        except OSError:
            continue
        for faction in re.findall(r'\["faction"\]\s*=\s*"(Alliance|Horde)"', text):
            counts[faction.lower()] = counts.get(faction.lower(), 0) + 1
    if counts:
        cfg['faction'] = max(counts, key=counts.get)  # the faction most of the player's characters play
    override = read_json(appdata() / 'market.json', {})
    for key in ('region', 'ruleset', 'faction'):
        if override.get(key) is not None:
            cfg[key] = override[key]
    cfg['region'], cfg['ruleset'], cfg['faction'] = str(cfg['region']).lower(), int(cfg['ruleset']), str(cfg['faction']).lower()
    return cfg


def pick_houses(cfg):
    houses = RULESET_HOUSES.get(cfg['ruleset'])
    if not houses or cfg['faction'] not in houses:
        raise RuntimeError(f'no auction house known for ruleset {cfg["ruleset"]} / {cfg["faction"]}')
    return {cfg['faction']: houses[cfg['faction']], 'neutral': houses['neutral']}


# ---------------------------------------------------------------------------------------------------------------
# HTTP (one function, replaced by the tests)
# ---------------------------------------------------------------------------------------------------------------
def http(url, headers=None):
    """-> (status, headers dict lower-case, body bytes)"""
    req = urllib.request.Request(url, headers={'User-Agent': 'Toolbox-market-updater', **(headers or {})})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return r.status, {k.lower(): v for k, v in r.headers.items()}, r.read()
    except urllib.error.HTTPError as e:
        return e.code, {k.lower(): v for k, v in (e.headers or {}).items()}, b''


def get_json(path, etag=None):
    """-> ('not-modified', etag) | (data or None when missing, etag)"""
    status, headers, body = http(f'{PRICES}/{path}', {'If-None-Match': etag} if etag else None)
    if status == 304:
        return 'not-modified', etag
    if status == 404:
        return None, None
    if status != 200:
        raise RuntimeError(f'{path}: HTTP {status}')
    return json.loads(body), headers.get('etag')


# ---------------------------------------------------------------------------------------------------------------
# Items Toolbox knows (regex over the Data files; missing files are skipped)
# ---------------------------------------------------------------------------------------------------------------
def known_items(data_dir=ROOT / 'Data'):
    ids = set()
    catalog = Path(data_dir) / 'Catalog.lua'
    if catalog.exists():
        text = catalog.read_text(encoding='utf-8')
        ids.update(int(x) for x in re.findall(r'\bout=(\d+)', text))
        for body in re.findall(r'\bre=\{([^}]*)\}', text):
            nums = [int(x) for x in re.findall(r'\d+', body)]
            ids.update(nums[0::2])  # { item, count, item, count, ... }
    # pattern items (RECIPE_ITEMS[spell] = {item, ...}), tool items (TOOL_CATS items, Tools.lua keys)
    gen = Path(data_dir) / 'Generated.lua'
    if gen.exists():
        text = gen.read_text(encoding='utf-8')
        start = text.find('TB.RECIPE_ITEMS')
        body = text[start:text.find('\n}', start)] if start >= 0 else ''
        ids.update(int(x) for x in re.findall(r'=\{(\d+)', body))
    req = Path(data_dir) / 'CraftRequirements.lua'
    if req.exists():
        for body in re.findall(r'items=\{([^}]*)\}', req.read_text(encoding='utf-8')):
            ids.update(int(x) for x in re.findall(r'\d+', body))
    for name in ('Writs.lua', 'Favor.lua', 'Fishing.lua', 'Tools.lua'):
        path = Path(data_dir) / name
        if path.exists():
            text = path.read_text(encoding='utf-8')
            ids.update(int(x) for x in re.findall(r'\b(?:item|id|items?Id)\s*=\s*(\d+)', text))
            ids.update(int(x) for x in re.findall(r'\[(\d{3,7})\]\s*=', text))
            # envelopes (Journeyman = 262888) and fish pairs { item, units per catch } in spots
            ids.update(int(x) for x in re.findall(r'\b(?:Journeyman|Expert|Artisan)\s*=\s*(\d{5,7})', text))
            for body in re.findall(r'fish = \{(.*?)\}, seasonal', text):
                ids.update(int(x) for x in re.findall(r'\{ (\d+),', body))
    ids.discard(0)
    return ids


# ---------------------------------------------------------------------------------------------------------------
# Processing (pure functions, unit tested)
# ---------------------------------------------------------------------------------------------------------------
def tiers(listings):
    """cheapest price levels, cumulative units capped at MAX_UNITS, at most MAX_TIERS levels -> flat {p1,q1,...}"""
    merged = {}
    for unit, qty in listings:
        merged[unit] = merged.get(unit, 0) + qty
    out, units = [], 0
    for unit in sorted(merged):
        if units >= MAX_UNITS or len(out) >= 2 * MAX_TIERS:
            break
        qty = min(merged[unit], MAX_UNITS - units)
        out += [unit, qty]
        units += qty
    return out


def market_point(listings):
    """-> (average unit price of the cheapest 10 % of units, clamped 5..200 units; units listed)"""
    ordered = sorted(listings)
    units = sum(q for _, q in ordered)
    want = min(200, max(5, -(-units // 10)))
    got = value = 0
    for unit, qty in ordered:
        k = min(qty, want - got)
        got += k
        value += k * unit
        if got >= want:
            break
    return round(value / max(1, got)), units


def item_of(key):
    """'2589' or '2589:1.2' (bonus variant) -> 2589"""
    head = str(key).split(':', 1)[0]
    return int(head) if head.isdigit() else None


def sales(points):
    """hours.json points of one item (oldest first, None = not on sale) -> (units sold per day, average price, hours)
    or None. A drop of the units on sale between two hourly snapshots counts as sold: an upper bound, since expired
    and cancelled lots drop too (the same bound the old per-auction method gave)."""
    sold = copper = pairs = 0
    for prev, cur in zip(points, points[1:]):
        if prev is None:
            continue
        pairs += 1
        gone = max(0, prev[2] - (cur[2] if cur else 0))
        sold += gone
        copper += gone * prev[1]
    if not pairs:
        return None
    return round(sold / pairs * 24, 2), (round(copper / sold) if sold else None), pairs


def house_items(listing, hours, day72, wanted):
    """listing / hours.json / the day file of three days ago -> {item: Market.lua entry} for the items Toolbox knows.
    shortcut: trends and sales read the plain item key only, not bonus variants (mats have none); merge keys if a
    bonus-variant item ever needs them."""
    lots = {}
    for key, rows in ((listing or {}).get('items') or {}).items():
        item = item_of(key)
        if item in wanted and isinstance(rows, list):
            lots.setdefault(item, []).extend((int(r[0]), int(r[1])) for r in rows if len(r) >= 2 and r[0] and r[1])
    hour_keys = (hours or {}).get('keys') or {}
    day_keys = (day72 or {}).get('keys') or {}
    out = {}
    for item in set(lots) | {item_of(k) for k in hour_keys if item_of(k) in wanted}:
        entry = {}
        if lots.get(item):
            price, units = market_point(lots[item])
            entry.update(b=tiers(lots[item]), m=price, l=units)
        points = hour_keys.get(str(item)) or []
        trend = {}
        # like with like: Market.lua divides m by p24/p72, but m (cheapest tenth) is no column of the public files, so
        # p24/p72 carry the change of the typical column (then vs now) scaled onto m: m / p24 = typical now / then
        now = next((p[1] for p in reversed(points) if p and p[1]), None)
        scale = entry.get('m') / now if entry.get('m') and now else None
        if points and points[0]:
            trend['l24'] = points[0][2]
            if scale and points[0][1]:
                trend['p24'] = round(points[0][1] * scale)
        day = day_keys.get(str(item))
        if day:
            trend['l72'] = round(day[2])
            if scale and day[1]:
                trend['p72'] = round(day[1] * scale)
        if trend and entry:
            entry['t'] = trend
        got = sales(points)
        if got:
            entry['d'], average, entry['h'] = got
            if average:
                entry['a'] = average
        if entry:
            out[item] = entry
    return out


CARRY_SECONDS = 7 * 86400  # a last known price stays usable this long (rare crafts are often unlisted for hours)


def carry(out, last, now, wanted, keep=CARRY_SECONDS):
    """Last known prices: current priced entries refresh `last` ({item: {b, m, s}}); a wanted item missing from this
    snapshot is written from `last` with l = 0 (nothing listed now), no sales or trend, and s = the epoch it was seen.
    Entries older than `keep` or no longer wanted are pruned from `last`. Returns (out, last), both keyed by str."""
    for item, entry in out.items():
        if entry.get('m') or entry.get('b'):
            last[item] = {k: entry[k] for k in ('b', 'm') if entry.get(k)} | {'s': now}
    last = {k: v for k, v in last.items() if int(k) in wanted and now - v.get('s', 0) <= keep}
    for item, seen in last.items():
        if item not in out or not (out[item].get('m') or out[item].get('b')):
            # keep measured sales history of an item that is merely unlisted right now (d/a/h/t), add the old price
            out[item] = out.get(item, {}) | {k: seen[k] for k in ('b', 'm') if k in seen} | {'l': 0, 's': seen['s']}
    return out, last


# ---------------------------------------------------------------------------------------------------------------
# Lua output
# ---------------------------------------------------------------------------------------------------------------
def lua_value(v):
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if isinstance(v, (int, float)):
        return str(int(v)) if float(v).is_integer() else repr(round(float(v), 2))
    if isinstance(v, str):
        return json.dumps(v)  # a JSON string literal is a valid Lua string literal for plain text
    if isinstance(v, list):
        return '{' + ','.join(lua_value(x) for x in v) + '}'
    if isinstance(v, dict):
        parts = []
        for k in sorted(v, key=lambda x: (isinstance(x, str), x)):
            key = f'[{k}]' if isinstance(k, int) else (k if re.match(r'^[A-Za-z_]\w*$', k) else f'[{json.dumps(k)}]')
            parts.append(f'{key}={lua_value(v[k])}')
        return '{' + ','.join(parts) + '}'
    raise TypeError(type(v))


def write_market(data, path=OUT):
    lines = [
        '-' * 70,
        '-- Toolbox - Market data: written by Tools/update_market.py from the public hourly snapshots',
        f'-- (prices.twinmap.app; {data.get("region", "").upper()} ruleset {data.get("ruleset")}, houses {data.get("houses")}).',
        '-- Do not edit: the next update overwrites it.',
        '-- items[id] = { b = {price1, qty1, ...} cheapest tiers, m = market price, l = units listed,',
        '--   d = units sold per day, a = average sold price, h = hours of sales history, t = {p24,p72,l24,l72},',
        '--   s = epoch the price was last seen (only on items not listed in this snapshot; kept up to 7 days) }',
        '-' * 70,
        'local TB = Toolbox',
        '',
        'TB.MARKET = {',
    ]
    for key in ('updated', 'lastModified', 'region', 'ruleset', 'houses'):
        if data.get(key) is not None:
            lines.append(f'    {key} = {lua_value(data[key])},')
    for section in ('items', 'neutral'):
        if section not in data:
            continue
        lines.append(f'    {section} = {{')
        for item in sorted(data[section]):
            lines.append(f'        [{item}]={lua_value(data[section][item])},')
        lines.append('    },')
    lines.append('}')
    path = Path(path)
    tmp = path.with_name(path.name + '.tmp')
    tmp.write_text('\n'.join(lines) + '\n', encoding='utf-8')
    os.replace(tmp, path)  # atomic: the client never reads a half-written file


# ---------------------------------------------------------------------------------------------------------------
# Commands
# ---------------------------------------------------------------------------------------------------------------
def snapshot_epoch(snapshot):
    try:
        return int(datetime.fromisoformat(str(snapshot).replace('Z', '+00:00')).timestamp())
    except ValueError:
        return None


def run_once(out_path=OUT, wow=WOW):
    cfg = detect(wow)
    houses = pick_houses(cfg)
    state_path = localdata() / 'market-state.json'
    state = read_json(state_path, {})
    wanted = known_items(Path(out_path).parent)
    results, snapshots, changed = {}, {}, False
    for side, house in houses.items():
        hstate = state.setdefault(f'{cfg["region"]}-{house}', {})
        base = f'{cfg["region"]}/{house}'
        listing, etag = get_json(f'{base}.json', hstate.get('etag') if hstate.get('out') is not None else None)
        if listing == 'not-modified':
            results[side], snapshots[side] = hstate['out'], hstate.get('snapshot')
            continue
        if not isinstance(listing, dict) or not listing.get('snapshot'):
            raise RuntimeError(f'no listing for {base}')
        hours, _ = get_json(f'{base}/hours.json')
        day = (datetime.fromisoformat(listing['snapshot'].replace('Z', '+00:00')) - timedelta(days=3)).strftime('%Y-%m-%d')
        day72, _ = get_json(f'{base}/{day}.json')
        out = {str(k): v for k, v in house_items(listing, hours, day72, wanted).items()}
        out, last = carry(out, hstate.get('last') or {}, snapshot_epoch(listing['snapshot']) or int(time.time()), wanted)
        hstate.update(etag=etag, snapshot=listing['snapshot'], out=out, last=last)
        results[side], snapshots[side] = out, listing['snapshot']
        changed = True
        log.info('house %s: snapshot %s, %d items kept', base, listing['snapshot'], len(out))
    if not changed and Path(out_path).exists():
        log.info('no new auction snapshot - nothing written')
        return False
    faction = cfg['faction']
    snap = snapshots.get(faction)
    data = {'updated': snapshot_epoch(snap) or int(time.time()), 'lastModified': snap, 'region': cfg['region'].upper(),
            'ruleset': cfg['ruleset'], 'houses': houses}
    if faction in results:
        data['items'] = {int(k): v for k, v in results[faction].items()}
    if 'neutral' in results:
        data['neutral'] = {int(k): v for k, v in results['neutral'].items()}
    state_path.parent.mkdir(parents=True, exist_ok=True)
    tmp = state_path.with_name(state_path.name + '.tmp')
    keep = {f'{cfg["region"]}-{house}' for house in houses.values()}  # houses no longer read and stray keys go
    state = {k: {f: v[f] for f in ('etag', 'snapshot', 'out', 'last') if f in v} for k, v in state.items()
             if k in keep and isinstance(v, dict)}
    tmp.write_text(json.dumps(state), encoding='utf-8')
    os.replace(tmp, state_path)
    write_market(data, out_path)
    log.info('wrote %s: %d items, %d neutral', out_path, len(data.get('items', {})), len(data.get('neutral', {})))
    return True


def setup():
    cfg = detect()
    print(f'''Toolbox market updater - setup (no account or credentials needed)
  detected: region {cfg["region"].upper()}, ruleset {cfg["ruleset"]}, faction {cfg["faction"]} -> houses {pick_houses(cfg)}
  override: {appdata() / "market.json"}  e.g. {{"ruleset": 2, "faction": "horde"}}
  1. Run: python "{Path(__file__).resolve()}" --once   (writes Toolbox/Data/Market.lua; /reload in game)
  2. Run: python "{Path(__file__).resolve()}" --install-task   (updates every 15 minutes)''')


def install_task():
    exe = Path(sys.executable)
    pythonw = exe.with_name('pythonw.exe')
    runner = pythonw if pythonw.exists() else exe
    command = f'"{runner}" "{Path(__file__).resolve()}" --once'
    try:
        result = subprocess.run(['schtasks', '/Create', '/SC', 'MINUTE', '/MO', '15', '/TN', TASK_NAME, '/TR',
                                 command, '/F'], capture_output=True, text=True)
    except FileNotFoundError:
        print('schtasks not found: run --install-task with the Windows Python (cmd or PowerShell), not from WSL',
              file=sys.stderr)
        return 2
    print(result.stdout or result.stderr)
    return result.returncode


def main(argv=None):
    parser = argparse.ArgumentParser(description='Toolbox market updater (public hourly snapshots -> Data/Market.lua)')
    group = parser.add_mutually_exclusive_group()
    group.add_argument('--setup', action='store_true')
    group.add_argument('--once', action='store_true')
    group.add_argument('--probe', action='store_true')
    group.add_argument('--install-task', action='store_true')
    args = parser.parse_args(argv)
    if args.setup:
        setup()
        return 0
    if args.install_task:
        return install_task()
    if args.probe:
        cfg = detect()
        print(json.dumps({**cfg, 'houses': pick_houses(cfg), 'source': PRICES}, indent=2))
        return 0
    folder = localdata()
    folder.mkdir(parents=True, exist_ok=True)
    # every 15 minutes for good: keep the log small (one 256 KB backup)
    handler = logging.handlers.RotatingFileHandler(folder / 'market.log', maxBytes=256 * 1024, backupCount=1,
                                                   encoding='utf-8')
    logging.basicConfig(handlers=[handler], level=logging.INFO, format='%(asctime)s %(levelname)s %(message)s')
    try:
        run_once()
        return 0
    except Exception as e:  # logged for the scheduled task, which has no console
        log.exception('update failed')
        print(f'update failed: {e}', file=sys.stderr)
        return 1


if __name__ == '__main__':
    sys.exit(main())
