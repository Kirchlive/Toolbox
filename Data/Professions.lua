----------------------------------------------------------------------
-- Toolbox - Profession catalogue.
-- The one ordered list of the 12 professions (sidebar order): skill line, profession spell, look and how its recipe
-- window opens. Names come from the client (C_Spell.GetSpellName), so they follow the game language.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L

-- window: the profession has a recipe window (Herbalism/Skinning have none; Fishing has Forever's Camping recipes).
-- openSpell: the window opens by casting this spell instead of OpenTradeSkill(line) (Mining = Smelting 2656).
local function P(key, line, spell, icon, color, name, desc, window, gathering, openSpell)
    return { key = key, line = line, spell = spell, icon = "Interface\\Icons\\" .. icon, color = color, name = name,
        desc = desc, window = window, gathering = gathering, openSpell = openSpell }
end

TB.PROFESSIONS = {
    P("ALCHEMY", 171, 2259, "Trade_Alchemy", { 0.67, 0.42, 0.93 }, "Alchemy",
        L["Potions, elixirs, flasks, and transmutations. Herbalism pairs naturally with it."], true, false),
    P("BLACKSMITHING", 164, 2018, "Trade_BlackSmithing", { 0.94, 0.52, 0.20 }, "Blacksmithing",
        L["Weapons, mail/plate armor, stones, and enchanting rods. Mining is the usual pairing."], true, false),
    P("ENCHANTING", 333, 7411, "Trade_Engraving", { 0.47, 0.62, 1.00 }, "Enchanting",
        L["Disenchants gear and applies permanent magical enhancements. Often paired with Tailoring."], true, false),
    P("ENGINEERING", 202, 4036, "Trade_Engineering", { 0.83, 0.64, 0.27 }, "Engineering",
        L["Gadgets, explosives, scopes, ammunition, and unusual utility items. Pairs with Mining."], true, false),
    P("LEATHERWORKING", 165, 2108, "Trade_LeatherWorking", { 0.70, 0.43, 0.23 }, "Leatherworking",
        L["Leather/mail armor, armor kits, and specialty resistance pieces. Pairs with Skinning."], true, false),
    P("TAILORING", 197, 3908, "Trade_Tailoring", { 0.88, 0.39, 0.72 }, "Tailoring",
        L["Cloth armor, bags, shirts, and specialty cloth. No gathering profession is required."], true, false),
    P("MINING", 186, 2575, "Trade_Mining", { 0.65, 0.70, 0.76 }, "Mining",
        L["Finds ore and stone for Blacksmithing and Engineering."], true, true, 2656),
    P("HERBALISM", 182, 2366, "Spell_Nature_NatureTouchGrow", { 0.32, 0.82, 0.37 }, "Herbalism",
        L["Collects herbs for Alchemy and open-world sales."], false, true),
    P("SKINNING", 393, 8613, "INV_Misc_Pelt_Wolf_01", { 0.78, 0.64, 0.43 }, "Skinning",
        L["Collects leather and hides from beasts for Leatherworking."], false, true),
    P("COOKING", 185, 2550, "INV_Misc_Food_15", { 0.94, 0.39, 0.28 }, "Cooking",
        L["Creates food buffs and recovery items. Fishing supplies several inexpensive leveling ingredients."], true, false),
    P("FIRST_AID", 129, 3273, "Spell_Holy_SealOfSacrifice", { 0.91, 0.91, 0.91 }, "First Aid",
        L["Turns cloth into combat-ready bandages without consuming a primary profession slot."], true, false),
    P("FISHING", 356, 7620, "Trade_Fishing", { 0.25, 0.68, 0.93 }, "Fishing",
        L["Catches fish for Cooking, Alchemy, and valuable open-world materials."], true, true),
}

TB.PROFESSION_BY_KEY, TB.PROFESSION_BY_LINE = {}, {}
for _, profession in ipairs(TB.PROFESSIONS) do
    TB.PROFESSION_BY_KEY[profession.key] = profession
    TB.PROFESSION_BY_LINE[profession.line] = profession
end

-- Localized profession name; the English name until the client answers.
function TB.ProfessionName(key)
    local profession = TB.PROFESSION_BY_KEY[key]
    if not profession then return tostring(key or "") end
    local name = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(profession.spell)
    return (name and name ~= "") and name or profession.name
end

-- Crafting objects a Forever camp can build (each profession's camp build menu; the campfire itself is the Cooking
-- Fire). Keys are SpellFocusObject names as TB.RECIPE_FOCUS holds them. The camp Alchemy Laboratory (GO 612139) provides
-- focus 2263, which no recipe uses; the flasks need 663 "Alchemy Lab" (a dungeon station), so it is no camp object.
TB.CAMP_OBJECTS = {
    ["Cooking Fire"] = true, ["Iron Oven"] = true,                                        -- Cooking
    ["Spinning Wheel"] = true, ["Loom"] = true,                                           -- Tailoring
    ["Tanning Rack"] = true, ["Sewing Machine"] = true,                                   -- Leatherworking
    ["Anvil"] = true, ["Master Forge"] = true,                                            -- Blacksmithing
    ["Fermenter"] = true,                                                                 -- Alchemy
    ["Arcane Forge"] = true, ["Anarchist's Workbench"] = true, ["Molten Foundry"] = true, -- Enchanting, Engineering, Mining
}
