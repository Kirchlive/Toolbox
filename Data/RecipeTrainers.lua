----------------------------------------------------------------------
-- Toolbox - Recipe trainer catalogue.
-- [recipe spell] = { A={Alliance trainer - zone}, H={Horde}, U={unknown faction, shown on both} }.
-- RECIPE_TRAINER_TARGETS[spell][display line] = { {m=uiMap,x=percent,y=percent}, ... }.
-- RECIPE_ORIGINS[spell] = QUEST / UNAVAILABLE / TRAINER (special teacher); RECIPE_TRAINER_FEES[spell] = copper;
-- RECIPE_RANKS[spell] = learn rank of a recipe no other table ranks.
----------------------------------------------------------------------
local TB = Toolbox

TB.RECIPE_TRAINERS = {
    [2153]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Nadyia Maneweaver - Teldrassil","Peter Galen - Azshara","Randal Worth - Stormwind City","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Hahrana Ironhide - Feralas","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Narv Hidecrafter - Desolace","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff","Waldor - The Barrens"}},
    [2159]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Peter Galen - Azshara","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff"}},
    [2160]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Nadyia Maneweaver - Teldrassil","Peter Galen - Azshara","Randal Worth - Stormwind City","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Hahrana Ironhide - Feralas","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Narv Hidecrafter - Desolace","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff","Waldor - The Barrens"}},
    [2161]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Peter Galen - Azshara","Randal Worth - Stormwind City","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Emerii Tallgust - Zephras Isle","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff","Waldor - The Barrens"}},
    [2162]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Randal Worth - Stormwind City","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Emerii Tallgust - Zephras Isle","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Una - Thunder Bluff","Waldor - The Barrens"}},
    [2165]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [2166]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Peter Galen - Azshara","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff"}},
    [2167]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Peter Galen - Azshara","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff"}},
    [2168]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [2329]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Doctor Martin Felben - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [2331]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Nyassa Swiftdraught - Zephras Isle","Odd Child - Westfall","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Valiena Swiftgale - Zephras Isle","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Doctor Martin Felben - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Nyassa Swiftdraught - Zephras Isle","Odd Child - Westfall","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Valiena Swiftgale - Zephras Isle","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [2332]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Nyassa Swiftdraught - Zephras Isle","Odd Child - Westfall","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Valiena Swiftgale - Zephras Isle","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Doctor Martin Felben - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Nyassa Swiftdraught - Zephras Isle","Odd Child - Westfall","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Valiena Swiftgale - Zephras Isle","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [2334]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Nyassa Swiftdraught - Zephras Isle","Odd Child - Westfall","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Valiena Swiftgale - Zephras Isle","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Doctor Martin Felben - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Nyassa Swiftdraught - Zephras Isle","Odd Child - Westfall","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Valiena Swiftgale - Zephras Isle","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [2385]={A={"Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Sellandus - Stormwind City","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Rhiannon Davis - Undercity","Snang - Orgrimmar","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [2386]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [2392]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [2393]={A={"Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Sellandus - Stormwind City","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Rhiannon Davis - Undercity","Snang - Orgrimmar","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [2394]={A={"Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Sellandus - Stormwind City","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Rhiannon Davis - Undercity","Snang - Orgrimmar","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [2395]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [2396]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [2397]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [2399]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [2401]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [2402]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [2406]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [2539]={A={"Alegorn - Darnassus","Cook Ghilm - Dun Morogh","Crystal Boughman - Redridge Mountains","Daryl Riknussun - Ironforge","Gremlock Pilsnor - Dun Morogh","Katherine Lee - Alterac Mountains","Nyalah Brightfire - Zephras Isle","Stephen Ryback - Stormwind City","Tomas - Elwynn Forest","Zarrin - Teldrassil","Zerril Softbreeze - Zephras Isle"},H={"Aska Mistrunner - Thunder Bluff","Cook Torka - Durotar","Duhng - The Barrens","Eunice Burch - Undercity","Gorg - Riverglades","Mudduk - Stranglethorn Vale","Nyalah Brightfire - Zephras Isle","Ortak Lomgok - Mount Hyjal","Pyall Silentstride - Mulgore","William Pickman - Tirisfal Glades","Zamja - Orgrimmar","Zerril Softbreeze - Zephras Isle"}},
    [2541]={A={"Alegorn - Darnassus","Cook Ghilm - Dun Morogh","Crystal Boughman - Redridge Mountains","Daryl Riknussun - Ironforge","Gremlock Pilsnor - Dun Morogh","Katherine Lee - Alterac Mountains","Nyalah Brightfire - Zephras Isle","Stephen Ryback - Stormwind City","Tomas - Elwynn Forest","Zarrin - Teldrassil","Zerril Softbreeze - Zephras Isle"},H={"Aska Mistrunner - Thunder Bluff","Cook Torka - Durotar","Duhng - The Barrens","Eunice Burch - Undercity","Gorg - Riverglades","Mudduk - Stranglethorn Vale","Nyalah Brightfire - Zephras Isle","Ortak Lomgok - Mount Hyjal","Pyall Silentstride - Mulgore","William Pickman - Tirisfal Glades","Zamja - Orgrimmar","Zerril Softbreeze - Zephras Isle"}},
    [2544]={A={"Alegorn - Darnassus","Cook Ghilm - Dun Morogh","Crystal Boughman - Redridge Mountains","Daryl Riknussun - Ironforge","Gremlock Pilsnor - Dun Morogh","Katherine Lee - Alterac Mountains","Nyalah Brightfire - Zephras Isle","Stephen Ryback - Stormwind City","Tomas - Elwynn Forest","Zarrin - Teldrassil","Zerril Softbreeze - Zephras Isle"},H={"Aska Mistrunner - Thunder Bluff","Cook Torka - Durotar","Duhng - The Barrens","Eunice Burch - Undercity","Gorg - Riverglades","Mudduk - Stranglethorn Vale","Nyalah Brightfire - Zephras Isle","Ortak Lomgok - Mount Hyjal","Pyall Silentstride - Mulgore","William Pickman - Tirisfal Glades","Zamja - Orgrimmar","Zerril Softbreeze - Zephras Isle"}},
    [2546]={A={"Alegorn - Darnassus","Cook Ghilm - Dun Morogh","Crystal Boughman - Redridge Mountains","Daryl Riknussun - Ironforge","Gremlock Pilsnor - Dun Morogh","Katherine Lee - Alterac Mountains","Nyalah Brightfire - Zephras Isle","Stephen Ryback - Stormwind City","Tomas - Elwynn Forest","Zarrin - Teldrassil","Zerril Softbreeze - Zephras Isle"},H={"Aska Mistrunner - Thunder Bluff","Cook Torka - Durotar","Duhng - The Barrens","Eunice Burch - Undercity","Gorg - Riverglades","Mudduk - Stranglethorn Vale","Nyalah Brightfire - Zephras Isle","Ortak Lomgok - Mount Hyjal","Pyall Silentstride - Mulgore","William Pickman - Tirisfal Glades","Zamja - Orgrimmar","Zerril Softbreeze - Zephras Isle"}},
    [2658]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Messana Crestwind - Zephras Isle","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Messana Crestwind - Zephras Isle","Pikkle - Tanaris"}},
    [2659]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Pikkle - Tanaris"}},
    [2661]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [2662]={A={"Aedi Thriceforged - Zephras Isle","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Ug'thok - Orgrimmar"}},
    [2664]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [2665]={A={"Aedi Thriceforged - Zephras Isle","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [2666]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [2668]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [2670]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [2672]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [2674]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [2675]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [2737]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [2738]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [2739]={A={"Aedi Thriceforged - Zephras Isle","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [2740]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [2741]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [2742]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [2964]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [3116]={A={"Aedi Thriceforged - Zephras Isle","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [3117]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [3170]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Nyassa Swiftdraught - Zephras Isle","Odd Child - Westfall","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Valiena Swiftgale - Zephras Isle","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Doctor Martin Felben - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Nyassa Swiftdraught - Zephras Isle","Odd Child - Westfall","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Valiena Swiftgale - Zephras Isle","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [3171]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [3173]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [3176]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [3177]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [3276]={A={"Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [3277]={A={"Angelique Butler - Alterac Mountains","Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [3278]={A={"Angelique Butler - Alterac Mountains","Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [3292]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [3293]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [3294]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [3296]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [3304]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Pikkle - Tanaris"}},
    [3307]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Messana Crestwind - Zephras Isle","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Messana Crestwind - Zephras Isle","Pikkle - Tanaris"}},
    [3308]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Messana Crestwind - Zephras Isle","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Messana Crestwind - Zephras Isle","Pikkle - Tanaris"}},
    [3319]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [3320]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [3323]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [3324]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [3326]={A={"Aedi Thriceforged - Zephras Isle","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [3328]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [3331]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [3333]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [3337]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [3448]={A={"Ainethil - Darnassus","Kylanna Windwhisper - Feralas","Linzy Blackbolt - Alterac Mountains","Patricia Egan - Alterac Mountains"},H={"Doctor Herbert Halsey - Undercity","Rogvar - Swamp of Sorrows"}},
    [3450]={A={"Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Patricia Egan - Alterac Mountains"},H={"Master Mycologist Shurome - Felwood"}},
    [3451]={H={"Yelmak - Orgrimmar"}},
    [3452]={A={"Ainethil - Darnassus","Kylanna Windwhisper - Feralas","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Patricia Egan - Alterac Mountains"},H={"Doctor Herbert Halsey - Undercity","Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [3491]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [3501]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [3502]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [3506]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [3508]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [3569]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Messana Crestwind - Zephras Isle","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Messana Crestwind - Zephras Isle","Pikkle - Tanaris"}},
    [3753]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Nadyia Maneweaver - Teldrassil","Peter Galen - Azshara","Randal Worth - Stormwind City","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Hahrana Ironhide - Feralas","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Narv Hidecrafter - Desolace","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff","Waldor - The Barrens"}},
    [3755]={A={"Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Sellandus - Stormwind City","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Rhiannon Davis - Undercity","Snang - Orgrimmar","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [3756]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Nadyia Maneweaver - Teldrassil","Randal Worth - Stormwind City","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Brawn - Stranglethorn Vale","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Emerii Tallgust - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Una - Thunder Bluff","Waldor - The Barrens"}},
    [3757]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3759]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Randal Worth - Stormwind City","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Emerii Tallgust - Zephras Isle","Hahrana Ironhide - Feralas","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Narv Hidecrafter - Desolace","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Una - Thunder Bluff","Waldor - The Barrens"}},
    [3760]={A={"Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3761]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3763]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3764]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3766]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3768]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3770]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3774]={A={"Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [3776]={A={"Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [3780]={A={"Aayndia Floralwind - Ashenvale","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3813]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3816]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Peter Galen - Azshara","Randal Worth - Stormwind City","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Emerii Tallgust - Zephras Isle","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff","Waldor - The Barrens"}},
    [3817]={A={"Aayndia Floralwind - Ashenvale","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3818]={A={"Aayndia Floralwind - Ashenvale","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [3839]={A={"Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Melanori - Shen'dralas","Sellandus - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Melanori - Shen'dralas","Rhiannon Davis - Undercity","Tepa - Thunder Bluff"}},
    [3840]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [3841]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [3842]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [3843]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3845]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Melanori - Shen'dralas","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Melanori - Shen'dralas","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3848]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3850]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3852]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3855]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3859]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3861]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [3865]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [3866]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Melanori - Shen'dralas","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Melanori - Shen'dralas","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [3871]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [3914]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [3922]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Kaylaena Springwhisper - Mount Hyjal","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [3923]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [3924]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Kaylaena Springwhisper - Mount Hyjal","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [3925]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [3926]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [3929]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Finbus Geargrind - Duskwood","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Strange Hermit - Zephras Isle","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Kaylaena Springwhisper - Mount Hyjal","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Strange Hermit - Zephras Isle","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [3930]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Finbus Geargrind - Duskwood","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Strange Hermit - Zephras Isle","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Kaylaena Springwhisper - Mount Hyjal","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Strange Hermit - Zephras Isle","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [3931]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Finbus Geargrind - Duskwood","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Strange Hermit - Zephras Isle","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Kaylaena Springwhisper - Mount Hyjal","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Strange Hermit - Zephras Isle","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [3932]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3934]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3936]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3937]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3938]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3941]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3942]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3945]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3946]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3947]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3949]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3950]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3953]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3955]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3956]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3958]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [3961]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [3962]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [3963]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [3965]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [3967]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [3973]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [3977]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [3978]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [4094]={H={"Slagg - Arathi Highlands"}},
    [4508]={A={"Odd Child - Westfall"},H={"Apothecary Renferrel - Silverpine Forest","Odd Child - Westfall"}},
    [6458]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [6499]={A={"Alegorn - Darnassus","Cook Ghilm - Dun Morogh","Crystal Boughman - Redridge Mountains","Daryl Riknussun - Ironforge","Gremlock Pilsnor - Dun Morogh","Katherine Lee - Alterac Mountains","Nyalah Brightfire - Zephras Isle","Stephen Ryback - Stormwind City","Tomas - Elwynn Forest","Zarrin - Teldrassil","Zerril Softbreeze - Zephras Isle"},H={"Aska Mistrunner - Thunder Bluff","Cook Torka - Durotar","Duhng - The Barrens","Eunice Burch - Undercity","Gorg - Riverglades","Mudduk - Stranglethorn Vale","Nyalah Brightfire - Zephras Isle","Ortak Lomgok - Mount Hyjal","Pyall Silentstride - Mulgore","William Pickman - Tirisfal Glades","Zamja - Orgrimmar","Zerril Softbreeze - Zephras Isle"}},
    [6500]={A={"Alegorn - Darnassus","Cook Ghilm - Dun Morogh","Crystal Boughman - Redridge Mountains","Daryl Riknussun - Ironforge","Gremlock Pilsnor - Dun Morogh","Katherine Lee - Alterac Mountains","Nyalah Brightfire - Zephras Isle","Stephen Ryback - Stormwind City","Tomas - Elwynn Forest","Zarrin - Teldrassil","Zerril Softbreeze - Zephras Isle"},H={"Aska Mistrunner - Thunder Bluff","Cook Torka - Durotar","Duhng - The Barrens","Eunice Burch - Undercity","Gorg - Riverglades","Mudduk - Stranglethorn Vale","Nyalah Brightfire - Zephras Isle","Ortak Lomgok - Mount Hyjal","Pyall Silentstride - Mulgore","William Pickman - Tirisfal Glades","Zamja - Orgrimmar","Zerril Softbreeze - Zephras Isle"}},
    [6517]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [6521]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [6661]={A={"Drakk Stonehand - The Hinterlands","Jarael - Shen'dralas","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Jarael - Shen'dralas","Una - Thunder Bluff"}},
    [6690]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [7135]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [7147]={A={"Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [7151]={A={"Drakk Stonehand - The Hinterlands","Jarael - Shen'dralas","Telonis - Darnassus"},H={"Jarael - Shen'dralas","Una - Thunder Bluff"}},
    [7156]={A={"Drakk Stonehand - The Hinterlands","Jarael - Shen'dralas","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Jarael - Shen'dralas","Una - Thunder Bluff"}},
    [7179]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [7223]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [7408]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [7420]={A={"Alanna Raveneye - Teldrassil","Annora - Uldaman","Betty Quin - Stormwind City","Eaysaa Brightgust - Zephras Isle","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lalina Summermoon - Darnassus","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Nasalanna Windsinger - Zephras Isle","Taladan - Darnassus","Thonys Pillarstone - Ironforge","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Eaysaa Brightgust - Zephras Isle","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Jhag - Orgrimmar","Lavinia Crowe - Undercity","Malcomb Wynn - Undercity","Melanie Sable - Riverglades","Mot Dawnstrider - Thunder Bluff","Nasalanna Windsinger - Zephras Isle","Pa'zula - Durotar","Teg Dawnstrider - Thunder Bluff","Vance Undergloom - Tirisfal Glades"}},
    [7426]={A={"Alanna Raveneye - Teldrassil","Annora - Uldaman","Betty Quin - Stormwind City","Eaysaa Brightgust - Zephras Isle","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lalina Summermoon - Darnassus","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Nasalanna Windsinger - Zephras Isle","Taladan - Darnassus","Thonys Pillarstone - Ironforge","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Eaysaa Brightgust - Zephras Isle","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Jhag - Orgrimmar","Lavinia Crowe - Undercity","Malcomb Wynn - Undercity","Melanie Sable - Riverglades","Mot Dawnstrider - Thunder Bluff","Nasalanna Windsinger - Zephras Isle","Pa'zula - Durotar","Teg Dawnstrider - Thunder Bluff","Vance Undergloom - Tirisfal Glades"}},
    [7430]={A={"Bronk Guzzlegear - Dun Morogh","Buzzek Bracketswing - Tanaris","Deek Fizzlebizz - Loch Modan","Jemma Quikswitch - Ironforge","Jenna Lemkenilli - Darkshore","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Sprite Jumpsprocket - Stormwind City","Tinkerwiz - The Barrens","Trixie Quikswitch - Ironforge","Twizwick Sprocketgrind - Mulgore"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Graham Van Talen - Undercity","Mukdrak - Durotar","Nogg - Orgrimmar","Roxxik - Orgrimmar","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [7454]={A={"Alanna Raveneye - Teldrassil","Annora - Uldaman","Betty Quin - Stormwind City","Eaysaa Brightgust - Zephras Isle","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lalina Summermoon - Darnassus","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Nasalanna Windsinger - Zephras Isle","Taladan - Darnassus","Thonys Pillarstone - Ironforge","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Eaysaa Brightgust - Zephras Isle","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Jhag - Orgrimmar","Lavinia Crowe - Undercity","Malcomb Wynn - Undercity","Melanie Sable - Riverglades","Mot Dawnstrider - Thunder Bluff","Nasalanna Windsinger - Zephras Isle","Pa'zula - Durotar","Teg Dawnstrider - Thunder Bluff","Vance Undergloom - Tirisfal Glades"}},
    [7457]={A={"Alanna Raveneye - Teldrassil","Annora - Uldaman","Betty Quin - Stormwind City","Eaysaa Brightgust - Zephras Isle","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lalina Summermoon - Darnassus","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Nasalanna Windsinger - Zephras Isle","Taladan - Darnassus","Thonys Pillarstone - Ironforge","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Eaysaa Brightgust - Zephras Isle","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Jhag - Orgrimmar","Lavinia Crowe - Undercity","Malcomb Wynn - Undercity","Melanie Sable - Riverglades","Mot Dawnstrider - Thunder Bluff","Nasalanna Windsinger - Zephras Isle","Pa'zula - Durotar","Teg Dawnstrider - Thunder Bluff","Vance Undergloom - Tirisfal Glades"}},
    [7623]={A={"Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Sellandus - Stormwind City","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Rhiannon Davis - Undercity","Snang - Orgrimmar","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [7624]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [7745]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [7748]={A={"Alanna Raveneye - Teldrassil","Annora - Uldaman","Betty Quin - Stormwind City","Eaysaa Brightgust - Zephras Isle","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lalina Summermoon - Darnassus","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Nasalanna Windsinger - Zephras Isle","Taladan - Darnassus","Thonys Pillarstone - Ironforge","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Eaysaa Brightgust - Zephras Isle","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Jhag - Orgrimmar","Lavinia Crowe - Undercity","Malcomb Wynn - Undercity","Melanie Sable - Riverglades","Mot Dawnstrider - Thunder Bluff","Nasalanna Windsinger - Zephras Isle","Pa'zula - Durotar","Teg Dawnstrider - Thunder Bluff","Vance Undergloom - Tirisfal Glades"}},
    [7771]={A={"Alanna Raveneye - Teldrassil","Annora - Uldaman","Betty Quin - Stormwind City","Eaysaa Brightgust - Zephras Isle","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lalina Summermoon - Darnassus","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Nasalanna Windsinger - Zephras Isle","Taladan - Darnassus","Thonys Pillarstone - Ironforge","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Eaysaa Brightgust - Zephras Isle","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Jhag - Orgrimmar","Lavinia Crowe - Undercity","Malcomb Wynn - Undercity","Melanie Sable - Riverglades","Mot Dawnstrider - Thunder Bluff","Nasalanna Windsinger - Zephras Isle","Pa'zula - Durotar","Teg Dawnstrider - Thunder Bluff","Vance Undergloom - Tirisfal Glades"}},
    [7779]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [7788]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [7795]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [7817]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [7818]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [7836]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [7837]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [7841]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [7845]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [7857]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [7861]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Taladan - Darnassus","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Melanie Sable - Riverglades","Teg Dawnstrider - Thunder Bluff"}},
    [7863]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Taladan - Darnassus","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Melanie Sable - Riverglades","Teg Dawnstrider - Thunder Bluff"}},
    [7928]={A={"Angelique Butler - Alterac Mountains","Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [7934]={A={"Angelique Butler - Alterac Mountains","Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [8334]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [8465]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [8467]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [8483]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [8489]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [8758]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [8760]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Melanori - Shen'dralas","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Melanori - Shen'dralas","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [8762]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [8764]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [8766]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [8768]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [8770]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [8772]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [8774]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [8776]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [8791]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [8799]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [8804]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [8880]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [8895]={A={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [9060]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Nadyia Maneweaver - Teldrassil","Peter Galen - Azshara","Randal Worth - Stormwind City","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Hahrana Ironhide - Feralas","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Narv Hidecrafter - Desolace","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff","Waldor - The Barrens"}},
    [9062]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Randal Worth - Stormwind City","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Emerii Tallgust - Zephras Isle","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Una - Thunder Bluff","Waldor - The Barrens"}},
    [9065]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Peter Galen - Azshara","Randal Worth - Stormwind City","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Emerii Tallgust - Zephras Isle","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Narv Hidecrafter - Desolace","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff","Waldor - The Barrens"}},
    [9068]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Peter Galen - Azshara","Sarah Tanner - Searing Gorge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Brumn Winterhoof - Arathi Highlands","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Thorkaf Dragoneye - Badlands","Una - Thunder Bluff"}},
    [9074]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [9145]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [9193]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [9194]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [9196]={A={"Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [9198]={A={"Drakk Stonehand - The Hinterlands","Jarael - Shen'dralas","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Jarael - Shen'dralas","Una - Thunder Bluff"}},
    [9201]={A={"Drakk Stonehand - The Hinterlands","Jarael - Shen'dralas","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Jarael - Shen'dralas","Una - Thunder Bluff"}},
    [9206]={A={"Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [9271]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [9916]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [9918]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [9920]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [9921]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [9926]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [9928]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [9931]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [9935]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [9954]={A={"Grumnus Steelshaper - Ironforge"},H={"Okothos Ironrager - Orgrimmar","Shayis Steelfury - Orgrimmar"}},
    [9959]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [9961]={A={"Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale"}},
    [9968]={A={"Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale"}},
    [9974]={A={"Grumnus Steelshaper - Ironforge"},H={"Okothos Ironrager - Orgrimmar","Shayis Steelfury - Orgrimmar"}},
    [9983]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [9985]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [9986]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [9987]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [9993]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [10001]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [10003]={A={"Borgus Steelhand - Stormwind City","Ironus Coldsteel - Ironforge"},H={"Borgosh Corebender - Orgrimmar","Kelgruk Bloodaxe - Orgrimmar"}},
    [10007]={A={"Borgus Steelhand - Stormwind City","Ironus Coldsteel - Ironforge"},H={"Borgosh Corebender - Orgrimmar","Kelgruk Bloodaxe - Orgrimmar"}},
    [10011]={A={"Borgus Steelhand - Stormwind City","Ironus Coldsteel - Ironforge"},H={"Borgosh Corebender - Orgrimmar","Kelgruk Bloodaxe - Orgrimmar"}},
    [10015]={A={"Borgus Steelhand - Stormwind City","Ironus Coldsteel - Ironforge"},H={"Borgosh Corebender - Orgrimmar","Kelgruk Bloodaxe - Orgrimmar"}},
    [10097]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Messana Crestwind - Zephras Isle","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Messana Crestwind - Zephras Isle","Pikkle - Tanaris"}},
    [10098]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Messana Crestwind - Zephras Isle","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Messana Crestwind - Zephras Isle","Pikkle - Tanaris"}},
    [10482]={A={"Telonis - Darnassus"},H={"Una - Thunder Bluff"}},
    [10487]={A={"Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Una - Thunder Bluff"}},
    [10499]={A={"Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [10507]={A={"Drakk Stonehand - The Hinterlands","Jarael - Shen'dralas","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Jarael - Shen'dralas","Una - Thunder Bluff"}},
    [10511]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [10518]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [10548]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands"},H={"Hahrana Ironhide - Feralas"}},
    [10552]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands"},H={"Hahrana Ironhide - Feralas"}},
    [10556]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands"},H={"Hahrana Ironhide - Feralas"}},
    [10558]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands"},H={"Hahrana Ironhide - Feralas"}},
    [10619]={A={"Peter Galen - Azshara"},H={"Thorkaf Dragoneye - Badlands"}},
    [10621]={A={"Caryssia Moonhunter - Feralas"},H={"Se'Jib - Stranglethorn Vale"}},
    [10630]={A={"Sarah Tanner - Searing Gorge"},H={"Brumn Winterhoof - Arathi Highlands"}},
    [10632]={A={"Sarah Tanner - Searing Gorge"},H={"Brumn Winterhoof - Arathi Highlands"}},
    [10647]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands"},H={"Hahrana Ironhide - Feralas","Se'Jib - Stranglethorn Vale"}},
    [10650]={A={"Peter Galen - Azshara"},H={"Thorkaf Dragoneye - Badlands"}},
    [10841]={A={"Doctor Gustaf VanHowzen - Dustwallow Marsh"},H={"Doctor Gregory Victor - Arathi Highlands"}},
    [11448]={A={"Kylanna Windwhisper - Feralas","Linzy Blackbolt - Alterac Mountains","Patricia Egan - Alterac Mountains"},H={"Doctor Herbert Halsey - Undercity","Rogvar - Swamp of Sorrows"}},
    [11449]={A={"Ainethil - Darnassus","Kylanna Windwhisper - Feralas","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Patricia Egan - Alterac Mountains"},H={"Doctor Herbert Halsey - Undercity","Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [11450]={A={"Ainethil - Darnassus","Kylanna Windwhisper - Feralas","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Patricia Egan - Alterac Mountains"},H={"Doctor Herbert Halsey - Undercity","Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [11451]={A={"Kylanna Windwhisper - Feralas","Linzy Blackbolt - Alterac Mountains","Patricia Egan - Alterac Mountains"},H={"Doctor Herbert Halsey - Undercity","Rogvar - Swamp of Sorrows"}},
    [11452]={A={"Ghak Healtouch - Loch Modan"},H={"Jarkal Mossmeld - Badlands"}},
    [11460]={A={"Kylanna Windwhisper - Feralas","Master Mycologist Shurome - Felwood"},H={"Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [11461]={A={"Kylanna Windwhisper - Feralas","Master Mycologist Shurome - Felwood"},H={"Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [11465]={A={"Kylanna Windwhisper - Feralas","Master Mycologist Shurome - Felwood"},H={"Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [11467]={A={"Kylanna Windwhisper - Feralas","Master Mycologist Shurome - Felwood"},H={"Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [11478]={A={"Kylanna Windwhisper - Feralas","Master Mycologist Shurome - Felwood"},H={"Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [12045]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [12046]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Timothy Worthington - Dustwallow Marsh","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Daryl Stack - Hillsbrad Foothills","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [12048]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [12049]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [12050]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Lawrence Schneider - Stormwind City","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity"}},
    [12052]={A={"Jalane Ayrole - Stormwind City"},H={"Josephine Lister - Undercity"}},
    [12053]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [12055]={A={"Jalane Ayrole - Stormwind City"},H={"Josephine Lister - Undercity"}},
    [12061]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [12065]={A={"Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [12067]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [12069]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [12070]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Melanori - Shen'dralas","Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills","Josef Gregorian - Undercity","Melanori - Shen'dralas"}},
    [12071]={A={"Jalane Ayrole - Stormwind City"},H={"Josephine Lister - Undercity"}},
    [12072]={A={"Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills"}},
    [12073]={A={"Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills"}},
    [12074]={A={"Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills"}},
    [12076]={A={"Jalane Ayrole - Stormwind City"},H={"Josephine Lister - Undercity"}},
    [12077]={A={"Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills"}},
    [12079]={A={"Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills"}},
    [12082]={A={"Jalane Ayrole - Stormwind City"},H={"Josephine Lister - Undercity"}},
    [12088]={A={"Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills"}},
    [12092]={A={"Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills"}},
    [12584]={A={"Buzzek Bracketswing - Tanaris","Finbus Geargrind - Duskwood","Kaylaena Springwhisper - Mount Hyjal","Lilliam Sparkspindle - Stormwind City","Springspindle Fizzlegear - Ironforge","Trixie Quikswitch - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Franklin Lloyd - Undercity","Kaylaena Springwhisper - Mount Hyjal","Nogg - Orgrimmar","Roxxik - Orgrimmar"}},
    [12585]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12586]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12589]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12590]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12591]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12594]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12595]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12596]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12599]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12603]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [12609]={A={"Ainethil - Darnassus","Kylanna Windwhisper - Feralas","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Patricia Egan - Alterac Mountains"},H={"Doctor Herbert Halsey - Undercity","Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [12618]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"}},
    [12619]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"}},
    [12621]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"}},
    [12622]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"}},
    [12715]={A={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [12716]={A={"Melbin Powderfuse - Riverglades"},H={"Melbin Powderfuse - Riverglades"}},
    [12717]={A={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [12718]={A={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [12754]={A={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [12755]={A={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [12758]={A={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [12759]={A={"Oglethorpe Obnoticus - Stranglethorn Vale","Tinkmaster Overspark - Ironforge"},H={"Oglethorpe Obnoticus - Stranglethorn Vale"}},
    [12760]={A={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [12895]={A={"Oglethorpe Obnoticus - Stranglethorn Vale","Tinkmaster Overspark - Ironforge","Vazario Linkgrease - The Barrens"},H={"Oglethorpe Obnoticus - Stranglethorn Vale","Vazario Linkgrease - The Barrens"}},
    [12897]={A={"Oglethorpe Obnoticus - Stranglethorn Vale","Tinkmaster Overspark - Ironforge"},H={"Oglethorpe Obnoticus - Stranglethorn Vale"}},
    [12899]={A={"Oglethorpe Obnoticus - Stranglethorn Vale","Tinkmaster Overspark - Ironforge"},H={"Oglethorpe Obnoticus - Stranglethorn Vale"}},
    [12902]={A={"Oglethorpe Obnoticus - Stranglethorn Vale","Tinkmaster Overspark - Ironforge"},H={"Oglethorpe Obnoticus - Stranglethorn Vale"}},
    [12903]={A={"Oglethorpe Obnoticus - Stranglethorn Vale","Tinkmaster Overspark - Ironforge"},H={"Oglethorpe Obnoticus - Stranglethorn Vale"}},
    [12905]={A={"Oglethorpe Obnoticus - Stranglethorn Vale","Tinkmaster Overspark - Ironforge"},H={"Oglethorpe Obnoticus - Stranglethorn Vale"}},
    [12906]={A={"Oglethorpe Obnoticus - Stranglethorn Vale","Tinkmaster Overspark - Ironforge"},H={"Oglethorpe Obnoticus - Stranglethorn Vale"}},
    [12907]={A={"Oglethorpe Obnoticus - Stranglethorn Vale","Tinkmaster Overspark - Ironforge"},H={"Oglethorpe Obnoticus - Stranglethorn Vale"}},
    [12908]={A={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Melbin Powderfuse - Riverglades","Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [13028]={A={"Henry Stern - Razorfen Downs"},H={"Henry Stern - Razorfen Downs"}},
    [13240]={A={"Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"},H={"Nixx Sprocketspring - Tanaris","Vazario Linkgrease - The Barrens"}},
    [13378]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [13421]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [13485]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Taladan - Darnassus","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Melanie Sable - Riverglades","Teg Dawnstrider - Thunder Bluff"}},
    [13501]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [13503]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Taladan - Darnassus","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Melanie Sable - Riverglades","Teg Dawnstrider - Thunder Bluff"}},
    [13529]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Taladan - Darnassus","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Melanie Sable - Riverglades","Teg Dawnstrider - Thunder Bluff"}},
    [13538]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Taladan - Darnassus","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Melanie Sable - Riverglades","Teg Dawnstrider - Thunder Bluff"}},
    [13607]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [13622]={A={"Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Taladan - Darnassus","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Melanie Sable - Riverglades","Teg Dawnstrider - Thunder Bluff"}},
    [13626]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Taladan - Darnassus","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Melanie Sable - Riverglades","Teg Dawnstrider - Thunder Bluff"}},
    [13628]={A={"Annora - Uldaman","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lucan Cordell - Stormwind City","Taladan - Darnassus","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Lavinia Crowe - Undercity","Teg Dawnstrider - Thunder Bluff"}},
    [13631]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13635]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13637]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13640]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13642]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13644]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13648]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13657]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13659]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13661]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13663]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13693]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13695]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13700]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13702]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13746]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13794]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13815]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13822]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13836]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13858]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13887]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13890]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [13905]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [13917]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [13935]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [13937]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [13939]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [13941]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [13943]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [13948]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [14293]={A={"Alanna Raveneye - Teldrassil","Annora - Uldaman","Betty Quin - Stormwind City","Eaysaa Brightgust - Zephras Isle","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lalina Summermoon - Darnassus","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Nasalanna Windsinger - Zephras Isle","Taladan - Darnassus","Thonys Pillarstone - Ironforge","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Eaysaa Brightgust - Zephras Isle","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Jhag - Orgrimmar","Lavinia Crowe - Undercity","Malcomb Wynn - Undercity","Melanie Sable - Riverglades","Mot Dawnstrider - Thunder Bluff","Nasalanna Windsinger - Zephras Isle","Pa'zula - Durotar","Teg Dawnstrider - Thunder Bluff","Vance Undergloom - Tirisfal Glades"}},
    [14379]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [14380]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [14807]={A={"Alanna Raveneye - Teldrassil","Annora - Uldaman","Betty Quin - Stormwind City","Eaysaa Brightgust - Zephras Isle","Gimble Thistlefuzz - Ironforge","Kitta Firewind - Elwynn Forest","Lalina Summermoon - Darnassus","Lucan Cordell - Stormwind City","Melanie Sable - Riverglades","Nasalanna Windsinger - Zephras Isle","Taladan - Darnassus","Thonys Pillarstone - Ironforge","Vanessa Sellers - Alterac Mountains","Xylinnia Starshine - Feralas"},H={"Annora - Uldaman","Eaysaa Brightgust - Zephras Isle","Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Jhag - Orgrimmar","Lavinia Crowe - Undercity","Malcomb Wynn - Undercity","Melanie Sable - Riverglades","Mot Dawnstrider - Thunder Bluff","Nasalanna Windsinger - Zephras Isle","Pa'zula - Durotar","Teg Dawnstrider - Thunder Bluff","Vance Undergloom - Tirisfal Glades"}},
    [14809]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [14810]={A={"Annora - Uldaman","Kitta Firewind - Elwynn Forest","Melanie Sable - Riverglades","Vanessa Sellers - Alterac Mountains"},H={"Annora - Uldaman","Hgarth - Stonetalon Mountains","Melanie Sable - Riverglades"}},
    [14891]={A={"Gloom'rel - Blackrock Depths"},H={"Gloom'rel - Blackrock Depths"}},
    [14930]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [14932]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands","Telonis - Darnassus"},H={"Hahrana Ironhide - Feralas","Una - Thunder Bluff"}},
    [15255]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [15833]={A={"Kylanna Windwhisper - Feralas","Master Mycologist Shurome - Felwood"},H={"Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [15972]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [16153]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Messana Crestwind - Zephras Isle","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Messana Crestwind - Zephras Isle","Pikkle - Tanaris"}},
    [16639]={A={"Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale"}},
    [16640]={A={"Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale"}},
    [16641]={A={"Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale"}},
    [17180]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [17181]={A={"Annora - Uldaman"},H={"Annora - Uldaman"}},
    [17551]={A={"Kylanna Windwhisper - Feralas","Master Mycologist Shurome - Felwood"},H={"Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [18401]={A={"Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills"}},
    [18402]={A={"Timothy Worthington - Dustwallow Marsh"},H={"Daryl Stack - Hillsbrad Foothills"}},
    [18629]={A={"Doctor Gustaf VanHowzen - Dustwallow Marsh"},H={"Doctor Gregory Victor - Arathi Highlands"}},
    [18630]={A={"Doctor Gustaf VanHowzen - Dustwallow Marsh"},H={"Doctor Gregory Victor - Arathi Highlands"}},
    [19047]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands"},H={"Hahrana Ironhide - Feralas"}},
    [19058]={A={"Caryssia Moonhunter - Feralas","Drakk Stonehand - The Hinterlands"},H={"Hahrana Ironhide - Feralas"}},
    [19435]={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}},
    [19567]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"}},
    [19666]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [19667]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [19668]={A={"Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale","Saru Steelfury - Orgrimmar"}},
    [19669]={A={"Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale"}},
    [19788]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"}},
    [19790]={A={"Buzzek Bracketswing - Tanaris"},H={"Buzzek Bracketswing - Tanaris"}},
    [19791]={A={"Buzzek Bracketswing - Tanaris"},H={"Buzzek Bracketswing - Tanaris"}},
    [20201]={A={"Brikk Keencraft - Stranglethorn Vale"},H={"Brikk Keencraft - Stranglethorn Vale"}},
    [20648]={A={"Aayndia Floralwind - Ashenvale","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [20649]={A={"Emerii Tallgust - Zephras Isle","Fimble Finespindle - Ironforge","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [20650]={A={"Telonis - Darnassus"},H={"Una - Thunder Bluff"}},
    [21175]={A={"Alegorn - Darnassus","Cook Ghilm - Dun Morogh","Crystal Boughman - Redridge Mountains","Daryl Riknussun - Ironforge","Gremlock Pilsnor - Dun Morogh","Katherine Lee - Alterac Mountains","Nyalah Brightfire - Zephras Isle","Stephen Ryback - Stormwind City","Tomas - Elwynn Forest","Zarrin - Teldrassil","Zerril Softbreeze - Zephras Isle"},H={"Aska Mistrunner - Thunder Bluff","Cook Torka - Durotar","Duhng - The Barrens","Eunice Burch - Undercity","Gorg - Riverglades","Mudduk - Stranglethorn Vale","Nyalah Brightfire - Zephras Isle","Ortak Lomgok - Mount Hyjal","Pyall Silentstride - Mulgore","William Pickman - Tirisfal Glades","Zamja - Orgrimmar","Zerril Softbreeze - Zephras Isle"}},
    [22331]={A={"Drakk Stonehand - The Hinterlands"},H={"Hahrana Ironhide - Feralas"}},
    [22808]={A={"Ainethil - Darnassus","Kylanna Windwhisper - Feralas","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Patricia Egan - Alterac Mountains"},H={"Doctor Herbert Halsey - Undercity","Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [22813]={A={"Knot Thimblejack - Dire Maul"},H={"Knot Thimblejack - Dire Maul"}},
    [22815]={A={"Knot Thimblejack - Dire Maul"},H={"Knot Thimblejack - Dire Maul"}},
    [22967]={A={"Master Elemental Shaper Krixix - Blackwing Lair"},H={"Master Elemental Shaper Krixix - Blackwing Lair"}},
    [23070]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal"}},
    [23486]={A={"Zap Farflinger - Winterspring"},H={"Zap Farflinger - Winterspring"}},
    [23489]={A={"Jhordy Lapforge - Tanaris"},H={"Jhordy Lapforge - Tanaris"}},
    [24266]={A={"Tablet of Madness - Zul'Gurub"},H={"Tablet of Madness - Zul'Gurub"}},
    [24654]={A={"Peter Galen - Azshara"},H={"Thorkaf Dragoneye - Badlands"}},
    [24655]={A={"Peter Galen - Azshara"},H={"Thorkaf Dragoneye - Badlands"}},
    [24801]={A={"Calandrath - Silithus"},H={"Calandrath - Silithus"}},
    [26011]={A={"Umi Rumplesnicker - Winterspring"},H={"Umi Rumplesnicker - Winterspring"}},
    [1229432]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Randal Worth - Stormwind City","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Brawn - Stranglethorn Vale","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Una - Thunder Bluff","Waldor - The Barrens"}},
    [1229504]={H={"Bowen Brisboise - Tirisfal Glades","Josef Gregorian - Undercity","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [1229517]={A={"Balthus Stoneflayer - Ironforge","Eladriel - Darnassus","Helene Peltskinner - Elwynn Forest","Ishlee Breezewhisper - Zephras Isle","Jayla - Ashenvale","Maris Granger - Stormwind City","Mendalass Tattermend - Zephras Isle","Radnaal Maneweaver - Teldrassil","Wilma Ranthal - Redridge Mountains"},H={"Dranh - The Barrens","Ishlee Breezewhisper - Zephras Isle","Killian Hagey - Undercity","Kulleg Stonehorn - Feralas","Malux - Desolace","Mendalass Tattermend - Zephras Isle","Mooranta - Thunder Bluff","Rand Rhobart - Tirisfal Glades","Thuwd - Orgrimmar","Yonn Deepcut - Mulgore"}},
    [1229705]={A={"Herbalist Pomeroy - Elwynn Forest","Malorne Bladeleaf - Teldrassil","Reyna Stonebranch - Ironforge","Syriel Nightrain - Zephras Isle"},H={"Angrun - Stranglethorn Vale","Aranae Venomblood - Hillsbrad Foothills","Faruza - Tirisfal Glades","Jandi - Orgrimmar","Komin Winterhoof - Thunder Bluff","Martha Alliestar - Undercity","Mishiki - Durotar","Ruw - Feralas","Syriel Nightrain - Zephras Isle"}},
    [1229737]={A={"Tomas - Elwynn Forest"},H={"Aska Mistrunner - Thunder Bluff","Cook Torka - Durotar","Duhng - The Barrens","Eunice Burch - Undercity","Gorg - Riverglades","Mudduk - Stranglethorn Vale","Pyall Silentstride - Mulgore","William Pickman - Tirisfal Glades","Zamja - Orgrimmar"}},
    [1229745]={A={"Astaia - Darnassus","Baelann Swiftcurrent - Zephras Isle","Fenn Fairweather - Zephras Isle","Lee Brown - Elwynn Forest","Myizz Luckycatch - Stranglethorn Vale","Paxton Ganter - Dun Morogh"},H={"Armand Cromwell - Undercity","Baelann Swiftcurrent - Zephras Isle","Clyde Kellen - Tirisfal Glades","Fenn Fairweather - Zephras Isle","Kah Mistrunner - Thunder Bluff","Katoom the Angler - The Hinterlands","Kil'Hiwana - Ashenvale","Lau'Tiki - Durotar","Lui'Mala - Desolace","Lumak - Orgrimmar","Myizz Luckycatch - Stranglethorn Vale","Uthan Stillwater - Mulgore"}},
    [1230117]={A={"Byancie - Teldrassil","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [1230161]={A={"Gelman Stonehand - Stormwind City","Grungle - Riverglades","Kurdram Stonehammer - Darkshore","Messana Crestwind - Zephras Isle","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Johan Focht - Silverpine Forest","Krunn - Durotar","Messana Crestwind - Zephras Isle"}},
    [1230171]={A={"Aedi Thriceforged - Zephras Isle","Delfrum Flintbeard - Darkshore","Elisa Steelhand - Darkshore","Gur'dok - Riverglades","Smith Argus - Elwynn Forest","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Basil Frye - Undercity","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","Thrag Stonehoof - Thunder Bluff","Ug'thok - Orgrimmar"}},
    [1230564]={A={"Alchemist Mallory - Elwynn Forest","Cyndra Kindwhisper - Teldrassil","Master Mycologist Shurome - Felwood","Nyassa Swiftdraught - Zephras Isle","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Doctor Martin Felben - Undercity","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Nyassa Swiftdraught - Zephras Isle","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [1230643]={A={"Alanna Raveneye - Teldrassil","Betty Quin - Stormwind City","Nasalanna Windsinger - Zephras Isle","Thonys Pillarstone - Ironforge"},H={"Godan - Orgrimmar","Hgarth - Stonetalon Mountains","Jhag - Orgrimmar","Lavinia Crowe - Undercity","Malcomb Wynn - Undercity","Mot Dawnstrider - Thunder Bluff","Nasalanna Windsinger - Zephras Isle","Pa'zula - Durotar","Teg Dawnstrider - Thunder Bluff","Vance Undergloom - Tirisfal Glades"}},
    [1230656]={A={"Bronk Guzzlegear - Dun Morogh","Jenna Lemkenilli - Darkshore","Sprite Jumpsprocket - Stormwind City","Strange Hermit - Zephras Isle","Tinkerwiz - The Barrens"},H={"Graham Van Talen - Undercity","Mukdrak - Durotar","Strange Hermit - Zephras Isle","Thund - Orgrimmar","Tinkerwiz - The Barrens","Twizwick Sprocketgrind - Mulgore"}},
    [1244431]={A={"Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [1244432]={A={"Angelique Butler - Alterac Mountains","Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [1244433]={A={"Angelique Butler - Alterac Mountains","Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [1244645]={A={"Odd Child - Westfall"},H={"Apothecary Renferrel - Silverpine Forest","Odd Child - Westfall"}},
    [1244646]={A={"Odd Child - Westfall"},H={"Apothecary Renferrel - Silverpine Forest","Odd Child - Westfall"}},
    [1244647]={A={"Odd Child - Westfall"},H={"Apothecary Renferrel - Silverpine Forest","Odd Child - Westfall"}},
    [1244648]={A={"Odd Child - Westfall"},H={"Apothecary Renferrel - Silverpine Forest","Odd Child - Westfall"}},
    [1249630]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Doctor Martin Felben - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [1249631]={A={"Ainethil - Darnassus","Alchemist Narett - Dustwallow Marsh","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Patricia Egan - Alterac Mountains","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Jaxin Chong - Stranglethorn Vale","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Yelmak - Orgrimmar"}},
    [1249632]={A={"Ainethil - Darnassus","Kylanna Windwhisper - Feralas","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Patricia Egan - Alterac Mountains"},H={"Doctor Herbert Halsey - Undercity","Master Mycologist Shurome - Felwood","Rogvar - Swamp of Sorrows"}},
    [1249633]={A={"Ainethil - Darnassus","Alchemist Mallory - Elwynn Forest","Alchemist Narett - Dustwallow Marsh","Cyndra Kindwhisper - Teldrassil","Ghak Healtouch - Loch Modan","Jaxin Chong - Stranglethorn Vale","Kylanna - Ashenvale","Kylanna Windwhisper - Feralas","Lilyssia Nightbreeze - Stormwind City","Linzy Blackbolt - Alterac Mountains","Master Mycologist Shurome - Felwood","Milla Fairancora - Darnassus","Sylvanna Forestmoon - Darnassus","Tally Berryfizz - Ironforge","Tel'Athir - Stormwind City","Vosur Brakthel - Ironforge"},H={"Bena Winterhoof - Thunder Bluff","Carolai Anise - Tirisfal Glades","Doctor Herbert Halsey - Undercity","Doctor Marsh - Undercity","Doctor Martin Felben - Undercity","Jaxin Chong - Stranglethorn Vale","Kray - Thunder Bluff","Master Mycologist Shurome - Felwood","Miao'zan - Durotar","Rogvar - Swamp of Sorrows","Serge Hinott - Hillsbrad Foothills","Whuut - Orgrimmar","Yelmak - Orgrimmar"}},
    [1249634]={A={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Springspindle Fizzlegear - Ironforge"},H={"Buzzek Bracketswing - Tanaris","Kaylaena Springwhisper - Mount Hyjal","Roxxik - Orgrimmar"}},
    [1249637]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Messana Crestwind - Zephras Isle","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Messana Crestwind - Zephras Isle","Pikkle - Tanaris"}},
    [1252229]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [1252230]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [1252231]={A={"Aedi Thriceforged - Zephras Isle","Alard Schmied - Alterac Mountains","Alphonse Dumas - Riverglades","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Dane Lindgren - Stormwind City","Delfrum Flintbeard - Darkshore","Groum Stonebeard - Ironforge","Gur'dok - Riverglades","Rotgath Stonebeard - Ironforge","Smith Argus - Elwynn Forest","Therum Deepforge - Stormwind City","Tognus Flintfire - Dun Morogh"},H={"Aedi Thriceforged - Zephras Isle","Angus Hammerhand - Tirisfal Glades","Basil Frye - Undercity","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","Dwukk - Durotar","Guillaume Sorouy - Silverpine Forest","Gur'dok - Riverglades","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Thrag Stonehoof - Thunder Bluff","Traugh - The Barrens","Ug'thok - Orgrimmar"}},
    [1252305]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [1252306]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [1252307]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [1252308]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [1252309]={A={"Alard Schmied - Alterac Mountains","Bengus Deepforge - Ironforge","Brikk Keencraft - Stranglethorn Vale","Clarise Gnarltree - Duskwood","Daeann Steelwind - Zephras Isle","Rotgath Stonebeard - Ironforge","Therum Deepforge - Stormwind City"},H={"Angus Hammerhand - Tirisfal Glades","Brikk Keencraft - Stranglethorn Vale","Daeann Steelwind - Zephras Isle","James Van Brunt - Undercity","Karn Stonehoof - Thunder Bluff","Saru Steelfury - Orgrimmar","Snarl - Orgrimmar","Traugh - The Barrens"}},
    [1255075]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Hahrana Ironhide - Feralas","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [1255076]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Hahrana Ironhide - Feralas","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [1255077]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Hahrana Ironhide - Feralas","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [1255078]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Hahrana Ironhide - Feralas","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [1255079]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Emerii Tallgust - Zephras Isle","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Emerii Tallgust - Zephras Isle","Hahrana Ironhide - Feralas","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Narv Hidecrafter - Desolace","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [1255080]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [1255081]={A={"Aayndia Floralwind - Ashenvale","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Simon Tanner - Stormwind City","Telonis - Darnassus"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Tarn - Thunder Bluff","Una - Thunder Bluff"}},
    [1255143]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Randal Worth - Stormwind City","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Una - Thunder Bluff","Waldor - The Barrens"}},
    [1255144]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Randal Worth - Stormwind City","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Una - Thunder Bluff","Waldor - The Barrens"}},
    [1255145]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Randal Worth - Stormwind City","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Una - Thunder Bluff","Waldor - The Barrens"}},
    [1255146]={A={"Aayndia Floralwind - Ashenvale","Adele Fielder - Elwynn Forest","Darianna - Darnassus","Drakk Stonehand - The Hinterlands","Faldron - Darnassus","Fimble Finespindle - Ironforge","Gretta Finespindle - Ironforge","Indari Sunseam - Zephras Isle","Nadyia Maneweaver - Teldrassil","Randal Worth - Stormwind City","Simon Tanner - Stormwind City","Telonis - Darnassus","Waldor - The Barrens"},H={"Arthur Moore - Undercity","Brawn - Stranglethorn Vale","Chaw Stronghide - Mulgore","Dan Golthas - Undercity","Indari Sunseam - Zephras Isle","Kamari - Orgrimmar","Karolek - Orgrimmar","Krulmoo Fullmoon - The Barrens","Mak - Thunder Bluff","Shelene Rhobart - Tirisfal Glades","Tarn - Thunder Bluff","Una - Thunder Bluff","Waldor - The Barrens"}},
    [1257368]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [1257369]={A={"Charles Worth - Alterac Mountains","Eldrin - Elwynn Forest","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Grondal Moonbreeze - Darkshore","Jormund Stonebrow - Ironforge","Lawrence Schneider - Stormwind City","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle","Trianna - Darnassus","Uthrar Threx - Ironforge"},H={"Bowen Brisboise - Tirisfal Glades","Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Kil'hala - The Barrens","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Snang - Orgrimmar","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff","Vhan - Thunder Bluff","Victor Ward - Undercity"}},
    [1257426]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle"},H={"Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [1257427]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle"},H={"Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [1257428]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle"},H={"Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [1257429]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle"},H={"Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [1257430]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle"},H={"Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [1257431]={A={"Charles Worth - Alterac Mountains","Georgio Bolero - Stormwind City","Grarnik Goodstitch - Stranglethorn Vale","Jormund Stonebrow - Ironforge","Me'lynn - Darnassus","Othesia Evengale - Zephras Isle","Sellandus - Stormwind City","Taleen Shimmerthread - Zephras Isle"},H={"Grarnik Goodstitch - Stranglethorn Vale","Josef Gregorian - Undercity","Magar - Orgrimmar","Mahani - The Barrens","Othesia Evengale - Zephras Isle","Rhiannon Davis - Undercity","Taleen Shimmerthread - Zephras Isle","Tepa - Thunder Bluff"}},
    [1259342]={A={"Angelique Butler - Alterac Mountains","Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [1259347]={A={"Angelique Butler - Alterac Mountains","Byancie - Teldrassil","Dannelor - Darnassus","Fremal Doohickey - Wetlands","Melasa Fairmend - Zephras Isle","Michelle Belle - Elwynn Forest","Naleeia Tattermend - Zephras Isle","Nissa Firestone - Ironforge","Shaina Fuller - Stormwind City","Thamner Pol - Dun Morogh"},H={"Arnok - Orgrimmar","Mary Edras - Undercity","Melasa Fairmend - Zephras Isle","Naleeia Tattermend - Zephras Isle","Nurse Neela - Tirisfal Glades","Pand Stonebinder - Thunder Bluff","Rawrk - Durotar","Vira Younghoof - Mulgore"}},
    [1263425]={A={"Eldrin - Elwynn Forest","Grondal Moonbreeze - Darkshore","Taleen Shimmerthread - Zephras Isle","Trianna - Darnassus","Uthrar Threx - Ironforge"}},
    [1306126]={A={"Brock Stoneseeker - Loch Modan","Dank Drizzlecut - Dun Morogh","Gelman Stonehand - Stormwind City","Geofram Bouldertoe - Ironforge","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Kurdram Stonehammer - Darkshore","Matt Johnson - Duskwood","Messana Crestwind - Zephras Isle","Pikkle - Tanaris","Yarr Hammerstone - Dun Morogh"},H={"Brek Stonehoof - Thunder Bluff","Brom Killian - Undercity","Grungle - Riverglades","Halavuul Cragwind - Zephras Isle","Johan Focht - Silverpine Forest","Krunn - Durotar","Makaru - Orgrimmar","Messana Crestwind - Zephras Isle","Pikkle - Tanaris"}},
}

-- [recipe spell] = origin of a recipe without a teaching item that no profession trainer teaches (QUEST, UNAVAILABLE, TRAINER = special NPC).
TB.RECIPE_ORIGINS = {
    [818]="UNAVAILABLE",
    [11452]="QUEST",
    [12719]="UNAVAILABLE",
    [12720]="UNAVAILABLE",
    [12722]="UNAVAILABLE",
    [12900]="UNAVAILABLE",
    [12904]="UNAVAILABLE",
    [13240]="TRAINER",
    [14891]="QUEST",
    [19435]="QUEST",
    [22430]="UNAVAILABLE",
    [22813]="QUEST",
    [22815]="QUEST",
    [22967]="TRAINER",
    [23486]="TRAINER",
    [23489]="TRAINER",
    [24266]="TRAINER",
    [24801]="QUEST",
    [26011]="QUEST",
    [1244645]="QUEST",
    [1244646]="QUEST",
    [1244647]="QUEST",
    [1244648]="QUEST",
}

-- [recipe spell] = ForeverDB trainer cost (copper) including audited list prices and provisional costs for missing fees.
TB.RECIPE_TRAINER_FEES = {
    [2329]=50,
    [3276]=100,
    [3451]=2880,
    [3861]=1000,
    [3871]=500,
    [8483]=500,
    [8764]=900,
    [8766]=1000,
    [8770]=1000,
    [8772]=1000,
    [8774]=1000,
    [8791]=2500,
    [8804]=5000,
    [10003]=15000,
    [10007]=15000,
    [10098]=10000,
    [10841]=100000,
    [12048]=4000,
    [12050]=4000,
    [12061]=2500,
    [12067]=5000,
    [12069]=5000,
    [12070]=5000,
    [12716]=1500,
    [18629]=125000,
    [18630]=150000,
    [19790]=9000,
    [19791]=4500,
    [24654]=50000,
    [24655]=30000,
    [1229517]=100,
    [1229705]=100,
    [1229737]=100,
    [1229745]=100,
    [1230117]=100,
    [1230161]=100,
    [1230171]=100,
    [1230564]=100,
    [1230643]=100,
    [1230656]=100,
    [1244431]=100,
    [1244432]=150,
    [1244433]=800,
    [1249630]=150,
    [1249633]=150,
    [1249637]=50000,
    [1252229]=100,
    [1252230]=100,
    [1252231]=100,
    [1257368]=500,
    [1257369]=500,
    [1259342]=250,
    [1259347]=1200,
    [1306126]=50000,
}

-- [recipe spell] = learn rank (OneForAll req, ForeverDB camp kit skill) of a recipe without TRAINER_LEARN, teaching item, estimate or level.
TB.RECIPE_RANKS = {
    [13028]=175,
    [14891]=230,
    [24801]=285,
    [1229517]=20,
    [1229705]=20,
    [1229745]=20,
    [1247741]=210,
}

TB.RECIPE_TRAINER_TARGETS = {}
TB.RECIPE_TRAINER_TARGETS[2153]={}
TB.RECIPE_TRAINER_TARGETS[2153]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[2153]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[2153]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2153]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2153]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[2153]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[2153]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[2153]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[2153]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[2153]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2153]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[2153]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[2153]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[2153]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[2153]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2153]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[2153]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[2153]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[2153]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[2153]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[2153]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[2153]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[2153]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[2153]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2153]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[2153]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[2153]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[2153]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[2159]={}
TB.RECIPE_TRAINER_TARGETS[2159]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[2159]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[2159]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2159]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2159]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[2159]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[2159]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[2159]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2159]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[2159]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2159]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[2159]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[2159]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[2159]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[2159]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2159]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[2159]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[2159]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[2160]={}
TB.RECIPE_TRAINER_TARGETS[2160]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[2160]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[2160]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2160]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2160]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[2160]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[2160]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[2160]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[2160]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[2160]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2160]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[2160]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[2160]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[2160]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[2160]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2160]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[2160]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[2160]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[2160]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[2160]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[2160]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[2160]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[2160]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[2160]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2160]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[2160]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[2160]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[2160]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[2161]={}
TB.RECIPE_TRAINER_TARGETS[2161]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[2161]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[2161]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[2161]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2161]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2161]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[2161]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[2161]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[2161]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[2161]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[2161]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[2161]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2161]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[2161]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[2161]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[2161]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[2161]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2161]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[2161]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[2161]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[2161]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[2161]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[2161]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[2161]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[2161]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2161]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[2161]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[2161]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[2161]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[2162]={}
TB.RECIPE_TRAINER_TARGETS[2162]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[2162]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[2162]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[2162]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2162]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[2162]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[2162]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[2162]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[2162]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[2162]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[2162]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2162]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[2162]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[2162]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[2162]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[2162]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2162]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[2162]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[2162]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[2162]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[2162]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[2162]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2162]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[2162]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[2162]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[2165]={}
TB.RECIPE_TRAINER_TARGETS[2165]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[2165]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[2165]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2165]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[2165]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[2165]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[2165]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2165]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[2165]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2165]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[2165]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[2165]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2165]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[2165]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[2166]={}
TB.RECIPE_TRAINER_TARGETS[2166]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[2166]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[2166]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2166]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2166]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[2166]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[2166]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[2166]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2166]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[2166]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2166]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[2166]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[2166]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[2166]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[2166]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2166]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[2166]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[2166]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[2167]={}
TB.RECIPE_TRAINER_TARGETS[2167]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[2167]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[2167]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2167]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2167]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[2167]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[2167]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[2167]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2167]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[2167]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2167]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[2167]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[2167]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[2167]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[2167]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2167]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[2167]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[2167]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[2168]={}
TB.RECIPE_TRAINER_TARGETS[2168]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[2168]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[2168]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2168]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[2168]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[2168]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[2168]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2168]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[2168]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2168]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[2168]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[2168]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2168]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[2168]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[2329]={}
TB.RECIPE_TRAINER_TARGETS[2329]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[2329]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[2329]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[2329]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[2329]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[2329]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[2329]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[2329]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[2329]["Doctor Martin Felben - Undercity"]={{m=1458,x=46.70,y=74.50}}
TB.RECIPE_TRAINER_TARGETS[2329]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[2329]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[2329]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[2329]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[2329]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[2329]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[2329]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[2329]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[2329]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[2329]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2329]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[2329]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[2329]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[2329]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[2329]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[2329]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[2329]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[2329]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2331]={}
TB.RECIPE_TRAINER_TARGETS[2331]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[2331]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[2331]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[2331]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[2331]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[2331]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[2331]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[2331]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[2331]["Doctor Martin Felben - Undercity"]={{m=1458,x=46.70,y=74.50}}
TB.RECIPE_TRAINER_TARGETS[2331]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[2331]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[2331]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[2331]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[2331]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[2331]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[2331]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[2331]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[2331]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[2331]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2331]["Nyassa Swiftdraught - Zephras Isle"]={{m=2521,x=43.69,y=43.42}}
TB.RECIPE_TRAINER_TARGETS[2331]["Odd Child - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_TRAINER_TARGETS[2331]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[2331]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[2331]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[2331]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[2331]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[2331]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[2331]["Valiena Swiftgale - Zephras Isle"]={{m=2521,x=59.25,y=76.32}}
TB.RECIPE_TRAINER_TARGETS[2331]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[2331]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[2331]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2332]={}
TB.RECIPE_TRAINER_TARGETS[2332]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[2332]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[2332]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[2332]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[2332]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[2332]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[2332]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[2332]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[2332]["Doctor Martin Felben - Undercity"]={{m=1458,x=46.70,y=74.50}}
TB.RECIPE_TRAINER_TARGETS[2332]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[2332]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[2332]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[2332]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[2332]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[2332]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[2332]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[2332]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[2332]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[2332]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2332]["Nyassa Swiftdraught - Zephras Isle"]={{m=2521,x=43.69,y=43.42}}
TB.RECIPE_TRAINER_TARGETS[2332]["Odd Child - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_TRAINER_TARGETS[2332]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[2332]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[2332]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[2332]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[2332]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[2332]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[2332]["Valiena Swiftgale - Zephras Isle"]={{m=2521,x=59.25,y=76.32}}
TB.RECIPE_TRAINER_TARGETS[2332]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[2332]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[2332]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2334]={}
TB.RECIPE_TRAINER_TARGETS[2334]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[2334]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[2334]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[2334]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[2334]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[2334]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[2334]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[2334]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[2334]["Doctor Martin Felben - Undercity"]={{m=1458,x=46.70,y=74.50}}
TB.RECIPE_TRAINER_TARGETS[2334]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[2334]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[2334]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[2334]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[2334]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[2334]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[2334]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[2334]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[2334]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[2334]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2334]["Nyassa Swiftdraught - Zephras Isle"]={{m=2521,x=43.69,y=43.42}}
TB.RECIPE_TRAINER_TARGETS[2334]["Odd Child - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_TRAINER_TARGETS[2334]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[2334]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[2334]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[2334]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[2334]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[2334]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[2334]["Valiena Swiftgale - Zephras Isle"]={{m=2521,x=59.25,y=76.32}}
TB.RECIPE_TRAINER_TARGETS[2334]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[2334]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[2334]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[2385]={}
TB.RECIPE_TRAINER_TARGETS[2385]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2385]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2385]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2385]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2385]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2385]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2385]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2385]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2385]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2385]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2385]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2385]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2385]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2385]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2385]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2385]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2385]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2385]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2385]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2385]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2385]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2385]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[2386]={}
TB.RECIPE_TRAINER_TARGETS[2386]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2386]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2386]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2386]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2386]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2386]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2386]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2386]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2386]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2386]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2386]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2386]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2386]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2386]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2386]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2386]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2386]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2386]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2386]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2386]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2386]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2386]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2386]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2386]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2386]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[2392]={}
TB.RECIPE_TRAINER_TARGETS[2392]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2392]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2392]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2392]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2392]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2392]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2392]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2392]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2392]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2392]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2392]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2392]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2392]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2392]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2392]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2392]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2392]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2392]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2392]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2392]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2392]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2392]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2392]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2392]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2392]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[2393]={}
TB.RECIPE_TRAINER_TARGETS[2393]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2393]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2393]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2393]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2393]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2393]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2393]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2393]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2393]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2393]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2393]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2393]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2393]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2393]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2393]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2393]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2393]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2393]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2393]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2393]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2393]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2393]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[2394]={}
TB.RECIPE_TRAINER_TARGETS[2394]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2394]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2394]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2394]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2394]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2394]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2394]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2394]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2394]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2394]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2394]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2394]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2394]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2394]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2394]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2394]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2394]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2394]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2394]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2394]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2394]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2394]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[2395]={}
TB.RECIPE_TRAINER_TARGETS[2395]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2395]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2395]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2395]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2395]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2395]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2395]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2395]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2395]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2395]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2395]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2395]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2395]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2395]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2395]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2395]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2395]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2395]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2395]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2395]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2395]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2395]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2395]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2395]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2395]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[2396]={}
TB.RECIPE_TRAINER_TARGETS[2396]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2396]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2396]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2396]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2396]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2396]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2396]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2396]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2396]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2396]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2396]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2396]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2396]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2396]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2396]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2396]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2396]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2396]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2396]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2396]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2396]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2396]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2396]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2396]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2396]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[2397]={}
TB.RECIPE_TRAINER_TARGETS[2397]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2397]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2397]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2397]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2397]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2397]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2397]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2397]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2397]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2397]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2397]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2397]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2397]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2397]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2397]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2397]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2397]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2397]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2397]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2397]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2397]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2397]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2397]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2397]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2397]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[2399]={}
TB.RECIPE_TRAINER_TARGETS[2399]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2399]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2399]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2399]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2399]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2399]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2399]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2399]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2399]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2399]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2399]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2399]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2399]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2399]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2399]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2401]={}
TB.RECIPE_TRAINER_TARGETS[2401]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2401]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2401]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2401]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2401]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2401]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2401]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2401]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2401]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2401]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2401]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2401]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2401]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2401]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2401]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2401]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2402]={}
TB.RECIPE_TRAINER_TARGETS[2402]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2402]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2402]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2402]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2402]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2402]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2402]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2402]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2402]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2402]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2402]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2402]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2402]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2402]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2402]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2402]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2402]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2402]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2402]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2402]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2402]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2402]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2402]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2402]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2402]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[2406]={}
TB.RECIPE_TRAINER_TARGETS[2406]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2406]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2406]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2406]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2406]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2406]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2406]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2406]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2406]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2406]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2406]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2406]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2406]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2406]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2406]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2539]={}
TB.RECIPE_TRAINER_TARGETS[2539]["Alegorn - Darnassus"]={{m=1457,x=48.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2539]["Aska Mistrunner - Thunder Bluff"]={{m=1456,x=50.80,y=52.20}}
TB.RECIPE_TRAINER_TARGETS[2539]["Cook Ghilm - Dun Morogh"]={{m=1426,x=68.30,y=54.40}}
TB.RECIPE_TRAINER_TARGETS[2539]["Cook Torka - Durotar"]={{m=1411,x=51.20,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2539]["Crystal Boughman - Redridge Mountains"]={{m=1433,x=17.70,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[2539]["Daryl Riknussun - Ironforge"]={{m=1455,x=60.00,y=36.60}}
TB.RECIPE_TRAINER_TARGETS[2539]["Duhng - The Barrens"]={{m=1413,x=55.30,y=31.80}}
TB.RECIPE_TRAINER_TARGETS[2539]["Eunice Burch - Undercity"]={{m=1458,x=62.20,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[2539]["Gorg - Riverglades"]={{m=2548,x=58.70,y=44.70}}
TB.RECIPE_TRAINER_TARGETS[2539]["Gremlock Pilsnor - Dun Morogh"]={{m=1426,x=47.60,y=52.40}}
TB.RECIPE_TRAINER_TARGETS[2539]["Katherine Lee - Alterac Mountains"]={{m=1416,x=12.62,y=65.80}}
TB.RECIPE_TRAINER_TARGETS[2539]["Mudduk - Stranglethorn Vale"]={{m=1434,x=31.30,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[2539]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.70,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[2539]["Ortak Lomgok - Mount Hyjal"]={{m=2482,x=13.00,y=52.80}}
TB.RECIPE_TRAINER_TARGETS[2539]["Pyall Silentstride - Mulgore"]={{m=1412,x=44.90,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[2539]["Stephen Ryback - Stormwind City"]={{m=1453,x=78.00,y=53.20}}
TB.RECIPE_TRAINER_TARGETS[2539]["Tomas - Elwynn Forest"]={{m=1429,x=44.30,y=66.00}}
TB.RECIPE_TRAINER_TARGETS[2539]["William Pickman - Tirisfal Glades"]={{m=1420,x=61.75,y=51.44}}
TB.RECIPE_TRAINER_TARGETS[2539]["Zamja - Orgrimmar"]={{m=1454,x=57.40,y=53.90}}
TB.RECIPE_TRAINER_TARGETS[2539]["Zarrin - Teldrassil"]={{m=1438,x=57.10,y=61.20}}
TB.RECIPE_TRAINER_TARGETS[2539]["Zerril Softbreeze - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_TRAINER_TARGETS[2541]={}
TB.RECIPE_TRAINER_TARGETS[2541]["Alegorn - Darnassus"]={{m=1457,x=48.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2541]["Aska Mistrunner - Thunder Bluff"]={{m=1456,x=50.80,y=52.20}}
TB.RECIPE_TRAINER_TARGETS[2541]["Cook Ghilm - Dun Morogh"]={{m=1426,x=68.30,y=54.40}}
TB.RECIPE_TRAINER_TARGETS[2541]["Cook Torka - Durotar"]={{m=1411,x=51.20,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2541]["Crystal Boughman - Redridge Mountains"]={{m=1433,x=17.70,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[2541]["Daryl Riknussun - Ironforge"]={{m=1455,x=60.00,y=36.60}}
TB.RECIPE_TRAINER_TARGETS[2541]["Duhng - The Barrens"]={{m=1413,x=55.30,y=31.80}}
TB.RECIPE_TRAINER_TARGETS[2541]["Eunice Burch - Undercity"]={{m=1458,x=62.20,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[2541]["Gorg - Riverglades"]={{m=2548,x=58.70,y=44.70}}
TB.RECIPE_TRAINER_TARGETS[2541]["Gremlock Pilsnor - Dun Morogh"]={{m=1426,x=47.60,y=52.40}}
TB.RECIPE_TRAINER_TARGETS[2541]["Katherine Lee - Alterac Mountains"]={{m=1416,x=12.62,y=65.80}}
TB.RECIPE_TRAINER_TARGETS[2541]["Mudduk - Stranglethorn Vale"]={{m=1434,x=31.30,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[2541]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.70,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[2541]["Ortak Lomgok - Mount Hyjal"]={{m=2482,x=13.00,y=52.80}}
TB.RECIPE_TRAINER_TARGETS[2541]["Pyall Silentstride - Mulgore"]={{m=1412,x=44.90,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[2541]["Stephen Ryback - Stormwind City"]={{m=1453,x=78.00,y=53.20}}
TB.RECIPE_TRAINER_TARGETS[2541]["Tomas - Elwynn Forest"]={{m=1429,x=44.30,y=66.00}}
TB.RECIPE_TRAINER_TARGETS[2541]["William Pickman - Tirisfal Glades"]={{m=1420,x=61.75,y=51.44}}
TB.RECIPE_TRAINER_TARGETS[2541]["Zamja - Orgrimmar"]={{m=1454,x=57.40,y=53.90}}
TB.RECIPE_TRAINER_TARGETS[2541]["Zarrin - Teldrassil"]={{m=1438,x=57.10,y=61.20}}
TB.RECIPE_TRAINER_TARGETS[2541]["Zerril Softbreeze - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_TRAINER_TARGETS[2544]={}
TB.RECIPE_TRAINER_TARGETS[2544]["Alegorn - Darnassus"]={{m=1457,x=48.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2544]["Aska Mistrunner - Thunder Bluff"]={{m=1456,x=50.80,y=52.20}}
TB.RECIPE_TRAINER_TARGETS[2544]["Cook Ghilm - Dun Morogh"]={{m=1426,x=68.30,y=54.40}}
TB.RECIPE_TRAINER_TARGETS[2544]["Cook Torka - Durotar"]={{m=1411,x=51.20,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2544]["Crystal Boughman - Redridge Mountains"]={{m=1433,x=17.70,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[2544]["Daryl Riknussun - Ironforge"]={{m=1455,x=60.00,y=36.60}}
TB.RECIPE_TRAINER_TARGETS[2544]["Duhng - The Barrens"]={{m=1413,x=55.30,y=31.80}}
TB.RECIPE_TRAINER_TARGETS[2544]["Eunice Burch - Undercity"]={{m=1458,x=62.20,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[2544]["Gorg - Riverglades"]={{m=2548,x=58.70,y=44.70}}
TB.RECIPE_TRAINER_TARGETS[2544]["Gremlock Pilsnor - Dun Morogh"]={{m=1426,x=47.60,y=52.40}}
TB.RECIPE_TRAINER_TARGETS[2544]["Katherine Lee - Alterac Mountains"]={{m=1416,x=12.62,y=65.80}}
TB.RECIPE_TRAINER_TARGETS[2544]["Mudduk - Stranglethorn Vale"]={{m=1434,x=31.30,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[2544]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.70,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[2544]["Ortak Lomgok - Mount Hyjal"]={{m=2482,x=13.00,y=52.80}}
TB.RECIPE_TRAINER_TARGETS[2544]["Pyall Silentstride - Mulgore"]={{m=1412,x=44.90,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[2544]["Stephen Ryback - Stormwind City"]={{m=1453,x=78.00,y=53.20}}
TB.RECIPE_TRAINER_TARGETS[2544]["Tomas - Elwynn Forest"]={{m=1429,x=44.30,y=66.00}}
TB.RECIPE_TRAINER_TARGETS[2544]["William Pickman - Tirisfal Glades"]={{m=1420,x=61.75,y=51.44}}
TB.RECIPE_TRAINER_TARGETS[2544]["Zamja - Orgrimmar"]={{m=1454,x=57.40,y=53.90}}
TB.RECIPE_TRAINER_TARGETS[2544]["Zarrin - Teldrassil"]={{m=1438,x=57.10,y=61.20}}
TB.RECIPE_TRAINER_TARGETS[2544]["Zerril Softbreeze - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_TRAINER_TARGETS[2546]={}
TB.RECIPE_TRAINER_TARGETS[2546]["Alegorn - Darnassus"]={{m=1457,x=48.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2546]["Aska Mistrunner - Thunder Bluff"]={{m=1456,x=50.80,y=52.20}}
TB.RECIPE_TRAINER_TARGETS[2546]["Cook Ghilm - Dun Morogh"]={{m=1426,x=68.30,y=54.40}}
TB.RECIPE_TRAINER_TARGETS[2546]["Cook Torka - Durotar"]={{m=1411,x=51.20,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[2546]["Crystal Boughman - Redridge Mountains"]={{m=1433,x=17.70,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[2546]["Daryl Riknussun - Ironforge"]={{m=1455,x=60.00,y=36.60}}
TB.RECIPE_TRAINER_TARGETS[2546]["Duhng - The Barrens"]={{m=1413,x=55.30,y=31.80}}
TB.RECIPE_TRAINER_TARGETS[2546]["Eunice Burch - Undercity"]={{m=1458,x=62.20,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[2546]["Gorg - Riverglades"]={{m=2548,x=58.70,y=44.70}}
TB.RECIPE_TRAINER_TARGETS[2546]["Gremlock Pilsnor - Dun Morogh"]={{m=1426,x=47.60,y=52.40}}
TB.RECIPE_TRAINER_TARGETS[2546]["Katherine Lee - Alterac Mountains"]={{m=1416,x=12.62,y=65.80}}
TB.RECIPE_TRAINER_TARGETS[2546]["Mudduk - Stranglethorn Vale"]={{m=1434,x=31.30,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[2546]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.70,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[2546]["Ortak Lomgok - Mount Hyjal"]={{m=2482,x=13.00,y=52.80}}
TB.RECIPE_TRAINER_TARGETS[2546]["Pyall Silentstride - Mulgore"]={{m=1412,x=44.90,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[2546]["Stephen Ryback - Stormwind City"]={{m=1453,x=78.00,y=53.20}}
TB.RECIPE_TRAINER_TARGETS[2546]["Tomas - Elwynn Forest"]={{m=1429,x=44.30,y=66.00}}
TB.RECIPE_TRAINER_TARGETS[2546]["William Pickman - Tirisfal Glades"]={{m=1420,x=61.75,y=51.44}}
TB.RECIPE_TRAINER_TARGETS[2546]["Zamja - Orgrimmar"]={{m=1454,x=57.40,y=53.90}}
TB.RECIPE_TRAINER_TARGETS[2546]["Zarrin - Teldrassil"]={{m=1438,x=57.10,y=61.20}}
TB.RECIPE_TRAINER_TARGETS[2546]["Zerril Softbreeze - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_TRAINER_TARGETS[2658]={}
TB.RECIPE_TRAINER_TARGETS[2658]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[2658]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[2658]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[2658]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[2658]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[2658]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[2658]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[2658]["Halavuul Cragwind - Zephras Isle"]={{m=2521,x=65.44,y=80.47}}
TB.RECIPE_TRAINER_TARGETS[2658]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[2658]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[2658]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2658]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[2658]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2658]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[2658]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[2658]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2659]={}
TB.RECIPE_TRAINER_TARGETS[2659]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[2659]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[2659]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[2659]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[2659]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[2659]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[2659]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[2659]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[2659]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[2659]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2659]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[2659]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2659]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[2659]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2661]={}
TB.RECIPE_TRAINER_TARGETS[2661]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[2661]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[2661]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[2661]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2661]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[2661]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2661]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2661]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2661]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2661]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[2661]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2661]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[2661]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[2661]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2661]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[2661]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2661]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2661]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2661]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2661]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[2661]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2661]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2661]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2661]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[2661]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2661]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2662]={}
TB.RECIPE_TRAINER_TARGETS[2662]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[2662]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[2662]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2662]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[2662]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2662]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2662]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[2662]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2662]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[2662]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[2662]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2662]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[2662]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2662]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2662]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[2662]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2662]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2662]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[2662]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2664]={}
TB.RECIPE_TRAINER_TARGETS[2664]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[2664]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2664]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2664]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2664]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2664]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2664]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2664]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2664]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2664]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2664]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2664]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2664]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2665]={}
TB.RECIPE_TRAINER_TARGETS[2665]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[2665]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[2665]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2665]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[2665]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2665]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2665]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2665]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2665]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[2665]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2665]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[2665]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[2665]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2665]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[2665]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2665]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2665]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2665]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[2665]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2665]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2665]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2665]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[2665]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2665]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2666]={}
TB.RECIPE_TRAINER_TARGETS[2666]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[2666]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[2666]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[2666]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2666]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[2666]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2666]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2666]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2666]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2666]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[2666]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2666]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[2666]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[2666]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2666]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[2666]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2666]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2666]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2666]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2666]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[2666]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2666]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2666]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2666]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[2666]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2666]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2668]={}
TB.RECIPE_TRAINER_TARGETS[2668]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[2668]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2668]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2668]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2668]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2668]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2668]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2668]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2668]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2668]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2668]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2668]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2668]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2670]={}
TB.RECIPE_TRAINER_TARGETS[2670]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2670]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2670]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2670]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2670]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2670]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2670]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2670]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2670]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2670]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2670]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2670]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2672]={}
TB.RECIPE_TRAINER_TARGETS[2672]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2672]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2672]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2672]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2672]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2672]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2672]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2672]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2672]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2672]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2672]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2672]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2674]={}
TB.RECIPE_TRAINER_TARGETS[2674]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[2674]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2674]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2674]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2674]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2674]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2674]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2674]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2674]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2674]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2674]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2674]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2674]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2675]={}
TB.RECIPE_TRAINER_TARGETS[2675]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2675]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2675]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2675]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2675]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2675]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2675]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2675]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2675]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2675]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2675]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2675]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2737]={}
TB.RECIPE_TRAINER_TARGETS[2737]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[2737]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[2737]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[2737]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2737]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[2737]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2737]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2737]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2737]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2737]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[2737]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2737]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[2737]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[2737]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2737]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[2737]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2737]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2737]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2737]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2737]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[2737]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2737]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2737]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2737]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[2737]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2737]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2738]={}
TB.RECIPE_TRAINER_TARGETS[2738]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[2738]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[2738]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[2738]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2738]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[2738]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2738]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2738]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2738]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2738]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[2738]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2738]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[2738]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[2738]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2738]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[2738]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2738]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2738]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2738]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2738]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[2738]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2738]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2738]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2738]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[2738]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2738]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2739]={}
TB.RECIPE_TRAINER_TARGETS[2739]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[2739]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[2739]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2739]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[2739]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2739]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2739]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2739]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2739]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[2739]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2739]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[2739]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[2739]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[2739]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[2739]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2739]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2739]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2739]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[2739]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2739]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2739]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2739]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[2739]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2739]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2740]={}
TB.RECIPE_TRAINER_TARGETS[2740]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2740]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2740]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2740]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2740]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2740]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2740]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2740]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2740]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2740]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2740]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2740]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2741]={}
TB.RECIPE_TRAINER_TARGETS[2741]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2741]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2741]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2741]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2741]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2741]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2741]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2741]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2741]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2741]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2741]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2741]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2742]={}
TB.RECIPE_TRAINER_TARGETS[2742]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[2742]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[2742]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[2742]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[2742]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[2742]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2742]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[2742]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[2742]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[2742]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[2742]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[2742]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[2964]={}
TB.RECIPE_TRAINER_TARGETS[2964]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[2964]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[2964]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[2964]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[2964]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[2964]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[2964]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[2964]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[2964]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[2964]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[2964]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[2964]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[2964]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[2964]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[2964]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[2964]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[2964]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[2964]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[2964]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[2964]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2964]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[2964]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[2964]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[2964]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[2964]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[3116]={}
TB.RECIPE_TRAINER_TARGETS[3116]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[3116]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[3116]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3116]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[3116]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3116]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3116]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3116]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3116]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[3116]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3116]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[3116]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3116]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3116]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[3116]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3116]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3116]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3116]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[3116]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3116]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3116]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3116]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[3116]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3116]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3117]={}
TB.RECIPE_TRAINER_TARGETS[3117]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3117]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3117]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3117]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3117]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3117]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3117]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3117]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3117]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3117]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3117]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3117]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3170]={}
TB.RECIPE_TRAINER_TARGETS[3170]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[3170]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[3170]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[3170]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[3170]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[3170]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[3170]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[3170]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[3170]["Doctor Martin Felben - Undercity"]={{m=1458,x=46.70,y=74.50}}
TB.RECIPE_TRAINER_TARGETS[3170]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[3170]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[3170]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[3170]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[3170]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[3170]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[3170]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3170]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[3170]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[3170]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3170]["Nyassa Swiftdraught - Zephras Isle"]={{m=2521,x=43.69,y=43.42}}
TB.RECIPE_TRAINER_TARGETS[3170]["Odd Child - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_TRAINER_TARGETS[3170]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3170]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3170]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[3170]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3170]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[3170]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[3170]["Valiena Swiftgale - Zephras Isle"]={{m=2521,x=59.25,y=76.32}}
TB.RECIPE_TRAINER_TARGETS[3170]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[3170]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[3170]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3171]={}
TB.RECIPE_TRAINER_TARGETS[3171]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[3171]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[3171]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[3171]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[3171]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[3171]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[3171]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[3171]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[3171]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[3171]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[3171]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[3171]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[3171]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[3171]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[3171]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3171]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[3171]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[3171]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3171]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3171]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3171]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[3171]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3171]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[3171]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[3171]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[3171]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[3171]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3173]={}
TB.RECIPE_TRAINER_TARGETS[3173]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[3173]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[3173]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[3173]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[3173]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[3173]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[3173]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[3173]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[3173]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[3173]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[3173]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[3173]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[3173]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[3173]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[3173]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3173]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[3173]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[3173]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3173]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3173]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3173]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[3173]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3173]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[3173]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[3173]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[3173]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[3173]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3176]={}
TB.RECIPE_TRAINER_TARGETS[3176]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[3176]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[3176]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[3176]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[3176]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[3176]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[3176]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[3176]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[3176]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[3176]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[3176]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[3176]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[3176]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[3176]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[3176]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3176]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[3176]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[3176]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3176]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3176]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3176]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[3176]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3176]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[3176]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[3176]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[3176]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[3176]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3177]={}
TB.RECIPE_TRAINER_TARGETS[3177]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[3177]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[3177]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[3177]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[3177]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[3177]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[3177]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[3177]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[3177]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[3177]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[3177]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[3177]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[3177]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[3177]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[3177]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3177]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[3177]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[3177]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3177]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3177]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3177]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[3177]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3177]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[3177]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[3177]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[3177]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[3177]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3276]={}
TB.RECIPE_TRAINER_TARGETS[3276]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[3276]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[3276]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[3276]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[3276]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3276]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[3276]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[3276]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[3276]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[3276]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[3276]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3276]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3276]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[3276]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[3276]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[3277]={}
TB.RECIPE_TRAINER_TARGETS[3277]["Angelique Butler - Alterac Mountains"]={{m=1416,x=17.20,y=61.10}}
TB.RECIPE_TRAINER_TARGETS[3277]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[3277]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[3277]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[3277]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[3277]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3277]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[3277]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[3277]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[3277]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[3277]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[3277]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3277]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3277]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[3277]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[3277]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[3278]={}
TB.RECIPE_TRAINER_TARGETS[3278]["Angelique Butler - Alterac Mountains"]={{m=1416,x=17.20,y=61.10}}
TB.RECIPE_TRAINER_TARGETS[3278]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[3278]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[3278]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[3278]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[3278]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3278]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[3278]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[3278]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[3278]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[3278]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[3278]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3278]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3278]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[3278]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[3278]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[3292]={}
TB.RECIPE_TRAINER_TARGETS[3292]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3292]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3292]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3292]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3292]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3292]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3292]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3292]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3292]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3292]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3292]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3292]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3292]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3293]={}
TB.RECIPE_TRAINER_TARGETS[3293]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[3293]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3293]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[3293]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3293]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[3293]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3293]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3293]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3293]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3293]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[3293]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3293]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[3293]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3293]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3293]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[3293]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3293]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3293]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3293]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3293]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[3293]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3293]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3293]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3293]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[3293]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3293]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3294]={}
TB.RECIPE_TRAINER_TARGETS[3294]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[3294]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3294]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[3294]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3294]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[3294]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3294]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3294]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3294]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3294]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[3294]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3294]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[3294]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3294]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3294]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[3294]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3294]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3294]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3294]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3294]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[3294]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3294]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3294]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3294]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[3294]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3294]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3296]={}
TB.RECIPE_TRAINER_TARGETS[3296]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3296]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3296]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3296]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3296]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3296]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3296]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3296]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3296]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3296]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3296]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3296]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3296]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3304]={}
TB.RECIPE_TRAINER_TARGETS[3304]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[3304]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[3304]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[3304]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[3304]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[3304]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[3304]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[3304]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[3304]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[3304]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3304]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[3304]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[3304]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[3304]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3307]={}
TB.RECIPE_TRAINER_TARGETS[3307]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[3307]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[3307]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[3307]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[3307]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[3307]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[3307]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[3307]["Halavuul Cragwind - Zephras Isle"]={{m=2521,x=65.44,y=80.47}}
TB.RECIPE_TRAINER_TARGETS[3307]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[3307]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[3307]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3307]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[3307]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[3307]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[3307]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[3307]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3308]={}
TB.RECIPE_TRAINER_TARGETS[3308]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[3308]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[3308]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[3308]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[3308]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[3308]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[3308]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[3308]["Halavuul Cragwind - Zephras Isle"]={{m=2521,x=65.44,y=80.47}}
TB.RECIPE_TRAINER_TARGETS[3308]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[3308]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[3308]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3308]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[3308]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[3308]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[3308]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[3308]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3319]={}
TB.RECIPE_TRAINER_TARGETS[3319]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[3319]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3319]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[3319]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3319]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[3319]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3319]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3319]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3319]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3319]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[3319]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3319]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[3319]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3319]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3319]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[3319]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3319]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3319]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3319]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3319]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[3319]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3319]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3319]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3319]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[3319]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3319]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3320]={}
TB.RECIPE_TRAINER_TARGETS[3320]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[3320]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3320]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[3320]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3320]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[3320]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3320]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3320]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3320]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3320]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[3320]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3320]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[3320]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3320]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3320]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[3320]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3320]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3320]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3320]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3320]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[3320]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3320]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3320]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3320]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[3320]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3320]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3323]={}
TB.RECIPE_TRAINER_TARGETS[3323]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[3323]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3323]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[3323]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3323]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[3323]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3323]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3323]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3323]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3323]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[3323]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3323]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[3323]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3323]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3323]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[3323]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3323]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3323]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3323]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3323]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[3323]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3323]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3323]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3323]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[3323]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3323]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3324]={}
TB.RECIPE_TRAINER_TARGETS[3324]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[3324]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3324]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[3324]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3324]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[3324]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3324]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3324]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3324]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3324]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[3324]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3324]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[3324]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3324]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3324]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[3324]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3324]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3324]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3324]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3324]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[3324]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3324]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3324]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3324]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[3324]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3324]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3326]={}
TB.RECIPE_TRAINER_TARGETS[3326]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[3326]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[3326]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3326]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[3326]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3326]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3326]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3326]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3326]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[3326]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3326]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[3326]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[3326]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3326]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[3326]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3326]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3326]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3326]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[3326]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3326]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3326]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3326]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[3326]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3326]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3328]={}
TB.RECIPE_TRAINER_TARGETS[3328]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3328]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3328]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3328]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3328]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3328]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3328]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3328]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3328]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3328]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3328]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3328]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3328]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3331]={}
TB.RECIPE_TRAINER_TARGETS[3331]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3331]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3331]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3331]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3331]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3331]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3331]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3331]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3331]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3331]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3331]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3331]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3331]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3333]={}
TB.RECIPE_TRAINER_TARGETS[3333]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3333]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3333]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3333]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3333]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3333]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3333]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3333]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3333]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3333]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3333]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3333]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3333]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3337]={}
TB.RECIPE_TRAINER_TARGETS[3337]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3337]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3337]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3337]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3337]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3337]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3337]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3337]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3337]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3337]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3337]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3337]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3448]={}
TB.RECIPE_TRAINER_TARGETS[3448]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[3448]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[3448]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[3448]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3448]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3448]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3450]={}
TB.RECIPE_TRAINER_TARGETS[3450]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3450]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[3450]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3451]={}
TB.RECIPE_TRAINER_TARGETS[3451]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3452]={}
TB.RECIPE_TRAINER_TARGETS[3452]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[3452]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[3452]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[3452]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3452]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[3452]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[3452]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[3491]={}
TB.RECIPE_TRAINER_TARGETS[3491]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3491]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[3491]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3491]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3491]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[3491]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[3491]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3491]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[3491]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[3491]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3491]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[3491]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[3491]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3501]={}
TB.RECIPE_TRAINER_TARGETS[3501]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3501]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3501]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3501]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3502]={}
TB.RECIPE_TRAINER_TARGETS[3502]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3502]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3502]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3502]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3506]={}
TB.RECIPE_TRAINER_TARGETS[3506]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3506]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3506]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3506]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3508]={}
TB.RECIPE_TRAINER_TARGETS[3508]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[3508]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[3508]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[3508]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[3569]={}
TB.RECIPE_TRAINER_TARGETS[3569]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[3569]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[3569]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[3569]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[3569]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[3569]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[3569]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[3569]["Halavuul Cragwind - Zephras Isle"]={{m=2521,x=65.44,y=80.47}}
TB.RECIPE_TRAINER_TARGETS[3569]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[3569]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[3569]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[3569]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[3569]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[3569]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[3569]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[3569]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3753]={}
TB.RECIPE_TRAINER_TARGETS[3753]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3753]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[3753]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3753]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3753]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[3753]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[3753]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[3753]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3753]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3753]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3753]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[3753]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[3753]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[3753]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3753]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3753]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3753]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[3753]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[3753]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[3753]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[3753]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[3753]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[3753]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3753]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3753]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3753]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[3753]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3753]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[3755]={}
TB.RECIPE_TRAINER_TARGETS[3755]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[3755]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3755]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[3755]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3755]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3755]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[3755]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3755]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3755]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[3755]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3755]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3755]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3755]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3755]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3755]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3755]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[3755]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3755]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3755]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[3755]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[3755]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3755]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[3756]={}
TB.RECIPE_TRAINER_TARGETS[3756]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3756]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[3756]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3756]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[3756]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[3756]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[3756]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3756]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3756]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3756]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3756]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[3756]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[3756]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3756]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3756]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3756]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[3756]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[3756]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[3756]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3756]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3756]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3756]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3756]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[3757]={}
TB.RECIPE_TRAINER_TARGETS[3757]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3757]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3757]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3757]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3757]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3757]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3757]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3757]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3757]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3757]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3757]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3757]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3757]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3757]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3757]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3757]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3759]={}
TB.RECIPE_TRAINER_TARGETS[3759]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3759]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[3759]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3759]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3759]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[3759]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[3759]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[3759]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3759]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3759]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3759]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3759]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[3759]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[3759]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[3759]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[3759]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3759]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3759]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3759]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[3759]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[3759]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[3759]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[3759]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3759]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3759]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3759]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3759]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[3760]={}
TB.RECIPE_TRAINER_TARGETS[3760]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3760]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3760]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3760]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3760]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3760]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3760]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3760]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3760]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3760]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3761]={}
TB.RECIPE_TRAINER_TARGETS[3761]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3761]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3761]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3761]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3761]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3761]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3761]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3761]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3761]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3761]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[3761]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3761]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3761]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3761]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3763]={}
TB.RECIPE_TRAINER_TARGETS[3763]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3763]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3763]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3763]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3763]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3763]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3763]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3763]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3763]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3763]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[3763]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3763]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3763]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3763]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3764]={}
TB.RECIPE_TRAINER_TARGETS[3764]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3764]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3764]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3764]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3764]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3764]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3764]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3764]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3764]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3764]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3764]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3764]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3764]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3766]={}
TB.RECIPE_TRAINER_TARGETS[3766]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3766]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3766]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3766]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3766]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3766]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3766]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3766]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3766]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3766]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3766]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3766]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3766]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3768]={}
TB.RECIPE_TRAINER_TARGETS[3768]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3768]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3768]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3768]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3768]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3768]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3768]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3768]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3768]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3768]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3768]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3768]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3768]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3770]={}
TB.RECIPE_TRAINER_TARGETS[3770]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3770]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3770]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3770]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3770]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3770]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3770]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3770]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3770]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3770]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3770]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3770]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3770]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3774]={}
TB.RECIPE_TRAINER_TARGETS[3774]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3774]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[3774]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3774]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3776]={}
TB.RECIPE_TRAINER_TARGETS[3776]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3776]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[3776]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3776]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3780]={}
TB.RECIPE_TRAINER_TARGETS[3780]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3780]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3780]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3780]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3780]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3780]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3780]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3780]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3780]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3780]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3780]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3780]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3813]={}
TB.RECIPE_TRAINER_TARGETS[3813]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3813]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3813]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3813]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3813]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3813]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3813]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3813]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3813]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3813]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3813]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3813]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3813]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3813]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3813]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3813]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3816]={}
TB.RECIPE_TRAINER_TARGETS[3816]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3816]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[3816]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3816]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3816]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3816]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[3816]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[3816]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[3816]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3816]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3816]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3816]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[3816]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[3816]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[3816]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3816]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3816]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3816]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[3816]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[3816]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[3816]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[3816]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[3816]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3816]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3816]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3816]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[3816]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3816]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[3817]={}
TB.RECIPE_TRAINER_TARGETS[3817]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3817]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3817]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3817]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3817]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3817]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3817]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3817]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3817]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[3817]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3817]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3817]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3818]={}
TB.RECIPE_TRAINER_TARGETS[3818]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[3818]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[3818]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[3818]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[3818]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[3818]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[3818]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3818]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3818]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[3818]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[3818]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[3818]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[3839]={}
TB.RECIPE_TRAINER_TARGETS[3839]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3839]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3839]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3839]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3839]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3839]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3839]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3839]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3839]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3839]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[3839]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3839]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3839]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3839]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3840]={}
TB.RECIPE_TRAINER_TARGETS[3840]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[3840]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3840]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3840]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[3840]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3840]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3840]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[3840]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3840]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3840]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[3840]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3840]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3840]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3840]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3840]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3840]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3840]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3840]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[3840]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3840]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3840]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3840]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[3840]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[3840]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3840]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[3841]={}
TB.RECIPE_TRAINER_TARGETS[3841]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[3841]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3841]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3841]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[3841]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3841]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3841]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[3841]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3841]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3841]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[3841]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3841]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3841]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3841]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3841]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3841]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3841]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3841]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[3841]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3841]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3841]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3841]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[3841]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[3841]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3841]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[3842]={}
TB.RECIPE_TRAINER_TARGETS[3842]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[3842]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3842]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3842]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[3842]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3842]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3842]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[3842]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3842]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3842]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[3842]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3842]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3842]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3842]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3842]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3842]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3842]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3842]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[3842]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3842]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3842]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3842]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[3842]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[3842]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3842]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[3843]={}
TB.RECIPE_TRAINER_TARGETS[3843]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3843]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3843]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3843]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3843]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3843]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3843]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3843]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3843]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3843]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3843]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3843]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3843]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3843]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3843]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3845]={}
TB.RECIPE_TRAINER_TARGETS[3845]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3845]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3845]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3845]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3845]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3845]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3845]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3845]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3845]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3845]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[3845]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3845]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3845]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3845]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3845]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3845]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3848]={}
TB.RECIPE_TRAINER_TARGETS[3848]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3848]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3848]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3848]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3848]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3848]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3848]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3848]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3848]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3848]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3848]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3848]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3848]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3848]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3848]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3850]={}
TB.RECIPE_TRAINER_TARGETS[3850]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3850]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3850]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3850]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3850]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3850]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3850]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3850]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3850]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3850]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3850]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3850]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3850]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3850]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3850]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3852]={}
TB.RECIPE_TRAINER_TARGETS[3852]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3852]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3852]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3852]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3852]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3852]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3852]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3852]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3852]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3852]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3852]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3852]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3852]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3852]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3852]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3852]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3855]={}
TB.RECIPE_TRAINER_TARGETS[3855]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3855]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3855]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3855]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3855]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3855]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3855]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3855]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3855]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3855]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3855]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3855]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3855]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3855]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3855]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3859]={}
TB.RECIPE_TRAINER_TARGETS[3859]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3859]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3859]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3859]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3859]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3859]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3859]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3859]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3859]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3859]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3859]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3859]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3859]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3859]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3859]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3859]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3861]={}
TB.RECIPE_TRAINER_TARGETS[3861]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3861]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3861]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3861]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3861]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[3861]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3865]={}
TB.RECIPE_TRAINER_TARGETS[3865]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3865]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3865]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3865]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3865]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3865]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3866]={}
TB.RECIPE_TRAINER_TARGETS[3866]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3866]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3866]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3866]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3866]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3866]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3866]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3866]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3866]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3866]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[3866]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3866]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3866]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3866]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3866]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3866]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3871]={}
TB.RECIPE_TRAINER_TARGETS[3871]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3871]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3871]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3871]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3871]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3871]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3914]={}
TB.RECIPE_TRAINER_TARGETS[3914]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[3914]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[3914]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[3914]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[3914]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[3914]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[3914]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[3914]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[3914]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[3914]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[3914]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[3914]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[3914]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[3914]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[3914]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[3914]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[3914]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[3914]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[3914]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[3914]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3914]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[3914]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[3914]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[3914]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[3914]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[3922]={}
TB.RECIPE_TRAINER_TARGETS[3922]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[3922]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3922]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[3922]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3922]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[3922]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3922]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[3922]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3922]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3922]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[3922]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3922]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3922]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3922]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[3922]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3922]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[3922]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3922]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[3923]={}
TB.RECIPE_TRAINER_TARGETS[3923]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[3923]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3923]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[3923]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3923]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[3923]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3923]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[3923]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3923]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[3923]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3923]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3923]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3923]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[3923]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3923]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[3923]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3923]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[3924]={}
TB.RECIPE_TRAINER_TARGETS[3924]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[3924]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3924]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[3924]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3924]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[3924]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3924]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[3924]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3924]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3924]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[3924]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3924]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3924]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3924]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[3924]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3924]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[3924]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3924]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[3925]={}
TB.RECIPE_TRAINER_TARGETS[3925]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[3925]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3925]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[3925]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3925]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[3925]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3925]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[3925]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3925]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[3925]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3925]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3925]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3925]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[3925]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3925]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[3925]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3925]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[3926]={}
TB.RECIPE_TRAINER_TARGETS[3926]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[3926]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3926]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[3926]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3926]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[3926]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3926]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[3926]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3926]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[3926]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3926]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3926]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3926]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[3926]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3926]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[3926]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3926]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[3929]={}
TB.RECIPE_TRAINER_TARGETS[3929]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[3929]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3929]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[3929]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3929]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3929]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[3929]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3929]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[3929]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3929]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3929]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[3929]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3929]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3929]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3929]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[3929]["Strange Hermit - Zephras Isle"]={{m=2521,x=53.96,y=38.90}}
TB.RECIPE_TRAINER_TARGETS[3929]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3929]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[3929]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3929]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[3930]={}
TB.RECIPE_TRAINER_TARGETS[3930]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[3930]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3930]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[3930]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3930]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3930]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[3930]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3930]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[3930]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3930]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3930]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[3930]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3930]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3930]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3930]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[3930]["Strange Hermit - Zephras Isle"]={{m=2521,x=53.96,y=38.90}}
TB.RECIPE_TRAINER_TARGETS[3930]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3930]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[3930]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3930]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[3931]={}
TB.RECIPE_TRAINER_TARGETS[3931]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[3931]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3931]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[3931]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3931]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3931]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[3931]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3931]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[3931]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3931]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3931]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[3931]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3931]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3931]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3931]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[3931]["Strange Hermit - Zephras Isle"]={{m=2521,x=53.96,y=38.90}}
TB.RECIPE_TRAINER_TARGETS[3931]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3931]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[3931]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3931]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[3932]={}
TB.RECIPE_TRAINER_TARGETS[3932]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3932]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3932]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3932]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3932]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3932]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3932]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3932]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3932]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3934]={}
TB.RECIPE_TRAINER_TARGETS[3934]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3934]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3934]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3934]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3934]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3934]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3934]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3934]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3934]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3936]={}
TB.RECIPE_TRAINER_TARGETS[3936]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3936]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3936]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3936]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3936]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3936]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3936]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3936]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3936]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3937]={}
TB.RECIPE_TRAINER_TARGETS[3937]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3937]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3937]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3937]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3937]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3937]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3937]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3937]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3937]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3938]={}
TB.RECIPE_TRAINER_TARGETS[3938]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3938]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3938]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3938]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3938]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3938]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3938]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3938]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3938]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3941]={}
TB.RECIPE_TRAINER_TARGETS[3941]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3941]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3941]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3941]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3941]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3941]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3941]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3941]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3941]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3942]={}
TB.RECIPE_TRAINER_TARGETS[3942]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3942]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3942]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3942]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3942]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3942]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3942]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3942]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3942]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3945]={}
TB.RECIPE_TRAINER_TARGETS[3945]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3945]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3945]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3945]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3945]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3945]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3945]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3945]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3945]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3946]={}
TB.RECIPE_TRAINER_TARGETS[3946]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3946]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3946]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3946]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3946]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3946]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3946]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3946]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3946]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3947]={}
TB.RECIPE_TRAINER_TARGETS[3947]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3947]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3947]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3947]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3947]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3947]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3947]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3947]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3947]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3949]={}
TB.RECIPE_TRAINER_TARGETS[3949]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3949]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3949]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3949]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3949]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3949]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3949]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3949]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3949]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3950]={}
TB.RECIPE_TRAINER_TARGETS[3950]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3950]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3950]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3950]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3950]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3950]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3950]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3950]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3950]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3953]={}
TB.RECIPE_TRAINER_TARGETS[3953]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3953]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3953]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3953]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3953]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3953]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3953]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3953]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3953]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3955]={}
TB.RECIPE_TRAINER_TARGETS[3955]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3955]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3955]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3955]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3955]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3955]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3955]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3955]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3955]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3956]={}
TB.RECIPE_TRAINER_TARGETS[3956]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3956]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3956]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3956]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3956]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3956]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3956]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3956]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3956]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3958]={}
TB.RECIPE_TRAINER_TARGETS[3958]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3958]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3958]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3958]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3961]={}
TB.RECIPE_TRAINER_TARGETS[3961]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3961]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3961]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3961]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3962]={}
TB.RECIPE_TRAINER_TARGETS[3962]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3962]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3962]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3962]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3963]={}
TB.RECIPE_TRAINER_TARGETS[3963]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3963]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3963]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3963]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3965]={}
TB.RECIPE_TRAINER_TARGETS[3965]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3965]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3965]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3965]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3967]={}
TB.RECIPE_TRAINER_TARGETS[3967]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3967]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3967]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3967]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3973]={}
TB.RECIPE_TRAINER_TARGETS[3973]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3973]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3973]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3973]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3973]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3973]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3973]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3973]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3973]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3977]={}
TB.RECIPE_TRAINER_TARGETS[3977]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[3977]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3977]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[3977]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3977]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[3977]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[3977]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[3977]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3977]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[3977]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3977]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3977]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3977]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[3977]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[3977]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[3977]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[3977]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[3978]={}
TB.RECIPE_TRAINER_TARGETS[3978]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[3978]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[3978]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[3978]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[3978]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[3978]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[3978]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[3978]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[3978]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[4094]={}
TB.RECIPE_TRAINER_TARGETS[4094]["Slagg - Arathi Highlands"]={{m=1417,x=74.08,y=33.82}}
TB.RECIPE_TRAINER_TARGETS[4508]={}
TB.RECIPE_TRAINER_TARGETS[4508]["Apothecary Renferrel - Silverpine Forest"]={{m=1421,x=42.80,y=40.86}}
TB.RECIPE_TRAINER_TARGETS[4508]["Odd Child - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_TRAINER_TARGETS[6458]={}
TB.RECIPE_TRAINER_TARGETS[6458]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[6458]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[6458]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[6458]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[6458]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[6458]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[6458]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[6458]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[6458]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[6499]={}
TB.RECIPE_TRAINER_TARGETS[6499]["Alegorn - Darnassus"]={{m=1457,x=48.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[6499]["Aska Mistrunner - Thunder Bluff"]={{m=1456,x=50.80,y=52.20}}
TB.RECIPE_TRAINER_TARGETS[6499]["Cook Ghilm - Dun Morogh"]={{m=1426,x=68.30,y=54.40}}
TB.RECIPE_TRAINER_TARGETS[6499]["Cook Torka - Durotar"]={{m=1411,x=51.20,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[6499]["Crystal Boughman - Redridge Mountains"]={{m=1433,x=17.70,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[6499]["Daryl Riknussun - Ironforge"]={{m=1455,x=60.00,y=36.60}}
TB.RECIPE_TRAINER_TARGETS[6499]["Duhng - The Barrens"]={{m=1413,x=55.30,y=31.80}}
TB.RECIPE_TRAINER_TARGETS[6499]["Eunice Burch - Undercity"]={{m=1458,x=62.20,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[6499]["Gorg - Riverglades"]={{m=2548,x=58.70,y=44.70}}
TB.RECIPE_TRAINER_TARGETS[6499]["Gremlock Pilsnor - Dun Morogh"]={{m=1426,x=47.60,y=52.40}}
TB.RECIPE_TRAINER_TARGETS[6499]["Katherine Lee - Alterac Mountains"]={{m=1416,x=12.62,y=65.80}}
TB.RECIPE_TRAINER_TARGETS[6499]["Mudduk - Stranglethorn Vale"]={{m=1434,x=31.30,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[6499]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.70,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[6499]["Ortak Lomgok - Mount Hyjal"]={{m=2482,x=13.00,y=52.80}}
TB.RECIPE_TRAINER_TARGETS[6499]["Pyall Silentstride - Mulgore"]={{m=1412,x=44.90,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[6499]["Stephen Ryback - Stormwind City"]={{m=1453,x=78.00,y=53.20}}
TB.RECIPE_TRAINER_TARGETS[6499]["Tomas - Elwynn Forest"]={{m=1429,x=44.30,y=66.00}}
TB.RECIPE_TRAINER_TARGETS[6499]["William Pickman - Tirisfal Glades"]={{m=1420,x=61.75,y=51.44}}
TB.RECIPE_TRAINER_TARGETS[6499]["Zamja - Orgrimmar"]={{m=1454,x=57.40,y=53.90}}
TB.RECIPE_TRAINER_TARGETS[6499]["Zarrin - Teldrassil"]={{m=1438,x=57.10,y=61.20}}
TB.RECIPE_TRAINER_TARGETS[6499]["Zerril Softbreeze - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_TRAINER_TARGETS[6500]={}
TB.RECIPE_TRAINER_TARGETS[6500]["Alegorn - Darnassus"]={{m=1457,x=48.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[6500]["Aska Mistrunner - Thunder Bluff"]={{m=1456,x=50.80,y=52.20}}
TB.RECIPE_TRAINER_TARGETS[6500]["Cook Ghilm - Dun Morogh"]={{m=1426,x=68.30,y=54.40}}
TB.RECIPE_TRAINER_TARGETS[6500]["Cook Torka - Durotar"]={{m=1411,x=51.20,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[6500]["Crystal Boughman - Redridge Mountains"]={{m=1433,x=17.70,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[6500]["Daryl Riknussun - Ironforge"]={{m=1455,x=60.00,y=36.60}}
TB.RECIPE_TRAINER_TARGETS[6500]["Duhng - The Barrens"]={{m=1413,x=55.30,y=31.80}}
TB.RECIPE_TRAINER_TARGETS[6500]["Eunice Burch - Undercity"]={{m=1458,x=62.20,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[6500]["Gorg - Riverglades"]={{m=2548,x=58.70,y=44.70}}
TB.RECIPE_TRAINER_TARGETS[6500]["Gremlock Pilsnor - Dun Morogh"]={{m=1426,x=47.60,y=52.40}}
TB.RECIPE_TRAINER_TARGETS[6500]["Katherine Lee - Alterac Mountains"]={{m=1416,x=12.62,y=65.80}}
TB.RECIPE_TRAINER_TARGETS[6500]["Mudduk - Stranglethorn Vale"]={{m=1434,x=31.30,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[6500]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.70,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[6500]["Ortak Lomgok - Mount Hyjal"]={{m=2482,x=13.00,y=52.80}}
TB.RECIPE_TRAINER_TARGETS[6500]["Pyall Silentstride - Mulgore"]={{m=1412,x=44.90,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[6500]["Stephen Ryback - Stormwind City"]={{m=1453,x=78.00,y=53.20}}
TB.RECIPE_TRAINER_TARGETS[6500]["Tomas - Elwynn Forest"]={{m=1429,x=44.30,y=66.00}}
TB.RECIPE_TRAINER_TARGETS[6500]["William Pickman - Tirisfal Glades"]={{m=1420,x=61.75,y=51.44}}
TB.RECIPE_TRAINER_TARGETS[6500]["Zamja - Orgrimmar"]={{m=1454,x=57.40,y=53.90}}
TB.RECIPE_TRAINER_TARGETS[6500]["Zarrin - Teldrassil"]={{m=1438,x=57.10,y=61.20}}
TB.RECIPE_TRAINER_TARGETS[6500]["Zerril Softbreeze - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_TRAINER_TARGETS[6517]={}
TB.RECIPE_TRAINER_TARGETS[6517]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[6517]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[6517]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[6517]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[6517]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[6517]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[6517]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[6517]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[6517]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[6517]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[6517]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[6517]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[6517]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[6521]={}
TB.RECIPE_TRAINER_TARGETS[6521]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[6521]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[6521]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[6521]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[6521]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[6521]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[6521]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[6521]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[6521]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[6521]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[6521]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[6521]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[6521]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[6521]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[6521]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[6661]={}
TB.RECIPE_TRAINER_TARGETS[6661]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[6661]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[6661]["Jarael - Shen'dralas"]={{m=2652,x=42.60,y=77.60}}
TB.RECIPE_TRAINER_TARGETS[6661]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[6661]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[6690]={}
TB.RECIPE_TRAINER_TARGETS[6690]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[6690]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[6690]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[6690]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[6690]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[6690]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[6690]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[6690]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[6690]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[6690]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[6690]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[6690]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[6690]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[6690]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[6690]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[6690]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[7135]={}
TB.RECIPE_TRAINER_TARGETS[7135]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[7135]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[7135]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[7135]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[7135]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[7135]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[7135]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[7135]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[7135]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[7135]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[7135]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[7135]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[7135]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[7135]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[7147]={}
TB.RECIPE_TRAINER_TARGETS[7147]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[7147]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[7147]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[7147]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[7151]={}
TB.RECIPE_TRAINER_TARGETS[7151]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[7151]["Jarael - Shen'dralas"]={{m=2652,x=42.60,y=77.60}}
TB.RECIPE_TRAINER_TARGETS[7151]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[7151]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[7156]={}
TB.RECIPE_TRAINER_TARGETS[7156]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[7156]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[7156]["Jarael - Shen'dralas"]={{m=2652,x=42.60,y=77.60}}
TB.RECIPE_TRAINER_TARGETS[7156]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[7156]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[7179]={}
TB.RECIPE_TRAINER_TARGETS[7179]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[7179]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[7179]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[7179]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[7179]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[7179]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[7179]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[7179]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[7179]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[7179]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[7179]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[7179]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[7179]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[7179]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[7179]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7179]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[7179]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[7179]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[7179]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7179]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[7179]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[7179]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[7179]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[7179]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[7179]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[7179]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[7179]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[7223]={}
TB.RECIPE_TRAINER_TARGETS[7223]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[7223]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[7223]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[7223]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[7408]={}
TB.RECIPE_TRAINER_TARGETS[7408]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[7408]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[7408]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[7408]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[7408]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[7408]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[7408]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[7408]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[7408]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[7408]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[7408]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[7408]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[7408]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[7408]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[7408]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[7408]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[7408]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[7408]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[7408]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[7408]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[7408]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[7408]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[7408]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[7408]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[7408]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[7408]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[7420]={}
TB.RECIPE_TRAINER_TARGETS[7420]["Alanna Raveneye - Teldrassil"]={{m=1438,x=36.70,y=34.20}}
TB.RECIPE_TRAINER_TARGETS[7420]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7420]["Betty Quin - Stormwind City"]={{m=1453,x=53.00,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[7420]["Eaysaa Brightgust - Zephras Isle"]={{m=2521,x=59.19,y=76.40}}
TB.RECIPE_TRAINER_TARGETS[7420]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7420]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7420]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7420]["Jhag - Orgrimmar"]={{m=1454,x=53.60,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7420]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7420]["Lalina Summermoon - Darnassus"]={{m=1457,x=59.00,y=12.90}}
TB.RECIPE_TRAINER_TARGETS[7420]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7420]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7420]["Malcomb Wynn - Undercity"]={{m=1458,x=62.10,y=60.60}}
TB.RECIPE_TRAINER_TARGETS[7420]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7420]["Mot Dawnstrider - Thunder Bluff"]={{m=1456,x=45.20,y=38.70}}
TB.RECIPE_TRAINER_TARGETS[7420]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_TRAINER_TARGETS[7420]["Pa'zula - Durotar"]={{m=1411,x=56.60,y=73.70}}
TB.RECIPE_TRAINER_TARGETS[7420]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7420]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7420]["Thonys Pillarstone - Ironforge"]={{m=1455,x=60.50,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[7420]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_TRAINER_TARGETS[7420]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[7420]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7426]={}
TB.RECIPE_TRAINER_TARGETS[7426]["Alanna Raveneye - Teldrassil"]={{m=1438,x=36.70,y=34.20}}
TB.RECIPE_TRAINER_TARGETS[7426]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7426]["Betty Quin - Stormwind City"]={{m=1453,x=53.00,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[7426]["Eaysaa Brightgust - Zephras Isle"]={{m=2521,x=59.19,y=76.40}}
TB.RECIPE_TRAINER_TARGETS[7426]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7426]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7426]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7426]["Jhag - Orgrimmar"]={{m=1454,x=53.60,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7426]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7426]["Lalina Summermoon - Darnassus"]={{m=1457,x=59.00,y=12.90}}
TB.RECIPE_TRAINER_TARGETS[7426]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7426]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7426]["Malcomb Wynn - Undercity"]={{m=1458,x=62.10,y=60.60}}
TB.RECIPE_TRAINER_TARGETS[7426]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7426]["Mot Dawnstrider - Thunder Bluff"]={{m=1456,x=45.20,y=38.70}}
TB.RECIPE_TRAINER_TARGETS[7426]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_TRAINER_TARGETS[7426]["Pa'zula - Durotar"]={{m=1411,x=56.60,y=73.70}}
TB.RECIPE_TRAINER_TARGETS[7426]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7426]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7426]["Thonys Pillarstone - Ironforge"]={{m=1455,x=60.50,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[7426]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_TRAINER_TARGETS[7426]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[7426]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7430]={}
TB.RECIPE_TRAINER_TARGETS[7430]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[7430]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[7430]["Deek Fizzlebizz - Loch Modan"]={{m=1432,x=45.80,y=13.60}}
TB.RECIPE_TRAINER_TARGETS[7430]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[7430]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[7430]["Jemma Quikswitch - Ironforge"]={{m=1455,x=68.10,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[7430]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[7430]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[7430]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[7430]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[7430]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[7430]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[7430]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[7430]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[7430]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[7430]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[7430]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[7454]={}
TB.RECIPE_TRAINER_TARGETS[7454]["Alanna Raveneye - Teldrassil"]={{m=1438,x=36.70,y=34.20}}
TB.RECIPE_TRAINER_TARGETS[7454]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7454]["Betty Quin - Stormwind City"]={{m=1453,x=53.00,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[7454]["Eaysaa Brightgust - Zephras Isle"]={{m=2521,x=59.19,y=76.40}}
TB.RECIPE_TRAINER_TARGETS[7454]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7454]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7454]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7454]["Jhag - Orgrimmar"]={{m=1454,x=53.60,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7454]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7454]["Lalina Summermoon - Darnassus"]={{m=1457,x=59.00,y=12.90}}
TB.RECIPE_TRAINER_TARGETS[7454]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7454]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7454]["Malcomb Wynn - Undercity"]={{m=1458,x=62.10,y=60.60}}
TB.RECIPE_TRAINER_TARGETS[7454]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7454]["Mot Dawnstrider - Thunder Bluff"]={{m=1456,x=45.20,y=38.70}}
TB.RECIPE_TRAINER_TARGETS[7454]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_TRAINER_TARGETS[7454]["Pa'zula - Durotar"]={{m=1411,x=56.60,y=73.70}}
TB.RECIPE_TRAINER_TARGETS[7454]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7454]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7454]["Thonys Pillarstone - Ironforge"]={{m=1455,x=60.50,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[7454]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_TRAINER_TARGETS[7454]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[7454]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7457]={}
TB.RECIPE_TRAINER_TARGETS[7457]["Alanna Raveneye - Teldrassil"]={{m=1438,x=36.70,y=34.20}}
TB.RECIPE_TRAINER_TARGETS[7457]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7457]["Betty Quin - Stormwind City"]={{m=1453,x=53.00,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[7457]["Eaysaa Brightgust - Zephras Isle"]={{m=2521,x=59.19,y=76.40}}
TB.RECIPE_TRAINER_TARGETS[7457]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7457]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7457]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7457]["Jhag - Orgrimmar"]={{m=1454,x=53.60,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7457]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7457]["Lalina Summermoon - Darnassus"]={{m=1457,x=59.00,y=12.90}}
TB.RECIPE_TRAINER_TARGETS[7457]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7457]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7457]["Malcomb Wynn - Undercity"]={{m=1458,x=62.10,y=60.60}}
TB.RECIPE_TRAINER_TARGETS[7457]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7457]["Mot Dawnstrider - Thunder Bluff"]={{m=1456,x=45.20,y=38.70}}
TB.RECIPE_TRAINER_TARGETS[7457]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_TRAINER_TARGETS[7457]["Pa'zula - Durotar"]={{m=1411,x=56.60,y=73.70}}
TB.RECIPE_TRAINER_TARGETS[7457]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7457]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7457]["Thonys Pillarstone - Ironforge"]={{m=1455,x=60.50,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[7457]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_TRAINER_TARGETS[7457]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[7457]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7623]={}
TB.RECIPE_TRAINER_TARGETS[7623]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[7623]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[7623]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[7623]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[7623]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[7623]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[7623]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[7623]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[7623]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[7623]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[7623]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[7623]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[7623]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[7623]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[7623]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7623]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[7623]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[7623]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[7623]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[7623]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[7623]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[7623]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[7624]={}
TB.RECIPE_TRAINER_TARGETS[7624]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[7624]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[7624]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[7624]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[7624]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[7624]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[7624]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[7624]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[7624]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[7624]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[7624]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[7624]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[7624]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[7624]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[7624]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[7624]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[7624]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7624]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[7624]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[7624]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[7624]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[7624]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[7624]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[7624]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[7624]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[7745]={}
TB.RECIPE_TRAINER_TARGETS[7745]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7745]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7745]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7745]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7745]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7745]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7745]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7745]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7745]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7745]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7748]={}
TB.RECIPE_TRAINER_TARGETS[7748]["Alanna Raveneye - Teldrassil"]={{m=1438,x=36.70,y=34.20}}
TB.RECIPE_TRAINER_TARGETS[7748]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7748]["Betty Quin - Stormwind City"]={{m=1453,x=53.00,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[7748]["Eaysaa Brightgust - Zephras Isle"]={{m=2521,x=59.19,y=76.40}}
TB.RECIPE_TRAINER_TARGETS[7748]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7748]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7748]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7748]["Jhag - Orgrimmar"]={{m=1454,x=53.60,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7748]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7748]["Lalina Summermoon - Darnassus"]={{m=1457,x=59.00,y=12.90}}
TB.RECIPE_TRAINER_TARGETS[7748]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7748]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7748]["Malcomb Wynn - Undercity"]={{m=1458,x=62.10,y=60.60}}
TB.RECIPE_TRAINER_TARGETS[7748]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7748]["Mot Dawnstrider - Thunder Bluff"]={{m=1456,x=45.20,y=38.70}}
TB.RECIPE_TRAINER_TARGETS[7748]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_TRAINER_TARGETS[7748]["Pa'zula - Durotar"]={{m=1411,x=56.60,y=73.70}}
TB.RECIPE_TRAINER_TARGETS[7748]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7748]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7748]["Thonys Pillarstone - Ironforge"]={{m=1455,x=60.50,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[7748]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_TRAINER_TARGETS[7748]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[7748]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7771]={}
TB.RECIPE_TRAINER_TARGETS[7771]["Alanna Raveneye - Teldrassil"]={{m=1438,x=36.70,y=34.20}}
TB.RECIPE_TRAINER_TARGETS[7771]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7771]["Betty Quin - Stormwind City"]={{m=1453,x=53.00,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[7771]["Eaysaa Brightgust - Zephras Isle"]={{m=2521,x=59.19,y=76.40}}
TB.RECIPE_TRAINER_TARGETS[7771]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7771]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7771]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7771]["Jhag - Orgrimmar"]={{m=1454,x=53.60,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7771]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7771]["Lalina Summermoon - Darnassus"]={{m=1457,x=59.00,y=12.90}}
TB.RECIPE_TRAINER_TARGETS[7771]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7771]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7771]["Malcomb Wynn - Undercity"]={{m=1458,x=62.10,y=60.60}}
TB.RECIPE_TRAINER_TARGETS[7771]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7771]["Mot Dawnstrider - Thunder Bluff"]={{m=1456,x=45.20,y=38.70}}
TB.RECIPE_TRAINER_TARGETS[7771]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_TRAINER_TARGETS[7771]["Pa'zula - Durotar"]={{m=1411,x=56.60,y=73.70}}
TB.RECIPE_TRAINER_TARGETS[7771]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7771]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7771]["Thonys Pillarstone - Ironforge"]={{m=1455,x=60.50,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[7771]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_TRAINER_TARGETS[7771]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[7771]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7779]={}
TB.RECIPE_TRAINER_TARGETS[7779]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7779]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7779]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7779]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7779]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7779]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7779]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7779]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7779]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7779]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7788]={}
TB.RECIPE_TRAINER_TARGETS[7788]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7788]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7788]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7788]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7788]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7788]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7788]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7788]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7788]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7788]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7795]={}
TB.RECIPE_TRAINER_TARGETS[7795]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7795]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7795]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7795]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7795]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7795]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7795]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7795]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7795]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7795]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7817]={}
TB.RECIPE_TRAINER_TARGETS[7817]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[7817]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[7817]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[7817]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[7817]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[7817]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[7817]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[7817]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[7817]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[7817]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[7817]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[7817]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[7817]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[7818]={}
TB.RECIPE_TRAINER_TARGETS[7818]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[7818]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[7818]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[7818]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[7818]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[7818]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[7818]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[7818]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[7818]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[7818]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[7818]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[7818]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[7818]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[7836]={}
TB.RECIPE_TRAINER_TARGETS[7836]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[7836]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[7836]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[7836]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[7836]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[7836]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[7836]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[7836]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[7836]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[7836]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[7836]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[7836]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[7836]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[7836]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7836]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[7836]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[7836]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[7836]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7836]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[7836]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[7836]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[7836]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[7836]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[7836]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[7836]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[7836]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[7837]={}
TB.RECIPE_TRAINER_TARGETS[7837]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[7837]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[7837]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[7837]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[7837]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[7837]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[7837]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[7837]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[7837]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[7837]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[7837]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[7837]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[7837]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[7837]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[7837]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7837]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[7837]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[7837]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[7837]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7837]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[7837]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[7837]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[7837]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[7837]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[7837]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[7837]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[7837]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[7841]={}
TB.RECIPE_TRAINER_TARGETS[7841]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[7841]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[7841]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[7841]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[7841]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[7841]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[7841]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[7841]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[7841]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[7841]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[7841]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[7841]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[7841]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[7841]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[7841]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7841]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[7841]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[7841]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[7841]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7841]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[7841]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[7841]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[7841]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[7841]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[7841]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[7841]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[7841]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[7845]={}
TB.RECIPE_TRAINER_TARGETS[7845]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[7845]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[7845]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[7845]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[7845]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[7845]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[7845]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[7845]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[7845]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[7845]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[7845]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[7845]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[7845]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[7845]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[7845]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7845]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[7845]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[7845]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[7845]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[7845]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[7845]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[7845]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[7845]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[7845]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[7845]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[7845]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[7845]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[7857]={}
TB.RECIPE_TRAINER_TARGETS[7857]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7857]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7857]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7857]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7857]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7857]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7857]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7857]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7857]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7857]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7861]={}
TB.RECIPE_TRAINER_TARGETS[7861]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7861]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7861]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7861]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7861]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7861]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7861]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7861]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7861]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7861]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7861]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[7861]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7863]={}
TB.RECIPE_TRAINER_TARGETS[7863]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[7863]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[7863]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[7863]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[7863]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[7863]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[7863]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[7863]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[7863]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[7863]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[7863]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[7863]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[7928]={}
TB.RECIPE_TRAINER_TARGETS[7928]["Angelique Butler - Alterac Mountains"]={{m=1416,x=17.20,y=61.10}}
TB.RECIPE_TRAINER_TARGETS[7928]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[7928]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[7928]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[7928]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[7928]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[7928]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[7928]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[7928]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[7928]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[7928]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[7928]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[7928]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[7928]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[7928]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[7928]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[7934]={}
TB.RECIPE_TRAINER_TARGETS[7934]["Angelique Butler - Alterac Mountains"]={{m=1416,x=17.20,y=61.10}}
TB.RECIPE_TRAINER_TARGETS[7934]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[7934]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[7934]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[7934]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[7934]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[7934]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.17,y=72.56}}
TB.RECIPE_TRAINER_TARGETS[7934]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[7934]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[7934]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[7934]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[7934]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[7934]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[7934]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[7934]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[7934]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[8334]={}
TB.RECIPE_TRAINER_TARGETS[8334]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[8334]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[8334]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[8334]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[8334]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[8334]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[8334]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[8334]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[8334]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[8465]={}
TB.RECIPE_TRAINER_TARGETS[8465]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[8465]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8465]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8465]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[8465]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8465]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[8465]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[8465]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[8465]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8465]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[8465]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8465]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[8465]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[8465]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[8465]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[8465]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[8465]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[8465]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[8465]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[8465]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[8465]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8465]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[8465]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[8465]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[8465]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[8467]={}
TB.RECIPE_TRAINER_TARGETS[8467]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8467]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8467]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8467]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[8467]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[8467]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8467]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8467]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[8467]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[8467]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[8467]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[8467]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[8467]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[8467]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[8467]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[8467]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8483]={}
TB.RECIPE_TRAINER_TARGETS[8483]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8483]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8483]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8483]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8483]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8483]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8489]={}
TB.RECIPE_TRAINER_TARGETS[8489]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8489]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8489]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8489]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8489]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8489]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8758]={}
TB.RECIPE_TRAINER_TARGETS[8758]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8758]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8758]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8758]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[8758]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[8758]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8758]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8758]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[8758]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[8758]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[8758]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[8758]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[8758]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[8758]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[8758]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[8758]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8760]={}
TB.RECIPE_TRAINER_TARGETS[8760]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8760]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8760]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8760]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[8760]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[8760]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8760]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[8760]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[8760]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[8760]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[8760]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[8760]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[8760]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[8760]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[8760]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[8760]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8762]={}
TB.RECIPE_TRAINER_TARGETS[8762]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8762]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8762]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8762]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8762]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8762]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8764]={}
TB.RECIPE_TRAINER_TARGETS[8764]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8764]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8764]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8764]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8764]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8764]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8766]={}
TB.RECIPE_TRAINER_TARGETS[8766]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8766]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8766]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8766]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8766]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8766]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8768]={}
TB.RECIPE_TRAINER_TARGETS[8768]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[8768]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[8768]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[8768]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[8768]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[8768]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[8768]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[8768]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[8768]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[8768]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[8768]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[8768]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[8770]={}
TB.RECIPE_TRAINER_TARGETS[8770]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8770]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8770]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8770]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8770]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[8770]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8772]={}
TB.RECIPE_TRAINER_TARGETS[8772]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8772]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8772]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8772]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8772]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8772]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8774]={}
TB.RECIPE_TRAINER_TARGETS[8774]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8774]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8774]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8774]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8774]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[8774]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8776]={}
TB.RECIPE_TRAINER_TARGETS[8776]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[8776]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8776]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8776]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[8776]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8776]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[8776]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[8776]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[8776]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8776]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[8776]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8776]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[8776]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[8776]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[8776]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[8776]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[8776]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[8776]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[8776]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[8776]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[8776]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8776]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[8776]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[8776]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[8776]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[8791]={}
TB.RECIPE_TRAINER_TARGETS[8791]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8791]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8791]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8791]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8791]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[8791]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8799]={}
TB.RECIPE_TRAINER_TARGETS[8799]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8799]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8799]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8799]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8799]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[8799]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8804]={}
TB.RECIPE_TRAINER_TARGETS[8804]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[8804]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[8804]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[8804]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[8804]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[8804]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[8880]={}
TB.RECIPE_TRAINER_TARGETS[8880]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[8880]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[8880]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[8880]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[8880]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[8880]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[8880]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[8880]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[8880]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[8880]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[8880]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[8880]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[8880]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[8880]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[8880]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[8880]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[8880]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[8880]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[8880]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[8880]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[8880]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[8880]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[8880]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[8880]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[8880]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[8880]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[8895]={}
TB.RECIPE_TRAINER_TARGETS[8895]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[8895]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[8895]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[9060]={}
TB.RECIPE_TRAINER_TARGETS[9060]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[9060]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[9060]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9060]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[9060]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[9060]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[9060]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[9060]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9060]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[9060]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[9060]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[9060]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[9060]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[9060]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[9060]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[9060]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[9060]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[9060]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[9060]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[9060]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[9060]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[9060]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[9060]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[9060]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[9060]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9060]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[9060]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9060]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[9062]={}
TB.RECIPE_TRAINER_TARGETS[9062]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[9062]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[9062]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[9062]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9062]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[9062]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[9062]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[9062]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9062]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[9062]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[9062]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[9062]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[9062]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[9062]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[9062]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[9062]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[9062]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[9062]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[9062]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[9062]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[9062]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[9062]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[9062]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9062]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9062]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[9065]={}
TB.RECIPE_TRAINER_TARGETS[9065]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[9065]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[9065]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[9065]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9065]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[9065]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[9065]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[9065]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[9065]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9065]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[9065]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[9065]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[9065]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[9065]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[9065]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[9065]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[9065]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[9065]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[9065]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[9065]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[9065]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[9065]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[9065]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[9065]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[9065]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[9065]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[9065]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9065]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[9065]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9065]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[9068]={}
TB.RECIPE_TRAINER_TARGETS[9068]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[9068]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[9068]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9068]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[9068]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9068]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[9068]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[9068]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[9068]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[9068]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[9068]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[9068]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[9068]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[9068]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[9068]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[9068]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9068]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[9068]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9074]={}
TB.RECIPE_TRAINER_TARGETS[9074]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[9074]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[9074]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9074]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9074]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[9074]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[9074]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[9074]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[9074]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[9074]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[9074]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[9074]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[9074]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9074]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9145]={}
TB.RECIPE_TRAINER_TARGETS[9145]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[9145]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[9145]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9145]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9145]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[9145]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[9145]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[9145]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[9145]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[9145]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[9145]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[9145]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9145]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9193]={}
TB.RECIPE_TRAINER_TARGETS[9193]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[9193]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[9193]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9193]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9193]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[9193]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[9193]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[9193]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[9193]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[9193]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[9193]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[9193]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9193]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9194]={}
TB.RECIPE_TRAINER_TARGETS[9194]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[9194]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[9194]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9194]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9194]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[9194]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[9194]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[9194]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[9194]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[9194]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[9194]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[9194]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9194]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9196]={}
TB.RECIPE_TRAINER_TARGETS[9196]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9196]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[9196]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9196]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9198]={}
TB.RECIPE_TRAINER_TARGETS[9198]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9198]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[9198]["Jarael - Shen'dralas"]={{m=2652,x=42.60,y=77.60}}
TB.RECIPE_TRAINER_TARGETS[9198]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9198]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9201]={}
TB.RECIPE_TRAINER_TARGETS[9201]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9201]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[9201]["Jarael - Shen'dralas"]={{m=2652,x=42.60,y=77.60}}
TB.RECIPE_TRAINER_TARGETS[9201]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9201]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9206]={}
TB.RECIPE_TRAINER_TARGETS[9206]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9206]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[9206]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[9206]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[9271]={}
TB.RECIPE_TRAINER_TARGETS[9271]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[9271]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[9271]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[9271]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[9271]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[9271]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[9271]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[9271]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[9271]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[9916]={}
TB.RECIPE_TRAINER_TARGETS[9916]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9916]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9916]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9916]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9918]={}
TB.RECIPE_TRAINER_TARGETS[9918]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9918]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9918]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9918]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9920]={}
TB.RECIPE_TRAINER_TARGETS[9920]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9920]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9920]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9921]={}
TB.RECIPE_TRAINER_TARGETS[9921]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9921]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9921]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9926]={}
TB.RECIPE_TRAINER_TARGETS[9926]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9926]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9926]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9926]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9928]={}
TB.RECIPE_TRAINER_TARGETS[9928]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9928]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9928]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9928]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9931]={}
TB.RECIPE_TRAINER_TARGETS[9931]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9931]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9931]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9931]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9935]={}
TB.RECIPE_TRAINER_TARGETS[9935]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9935]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9935]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9935]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9954]={}
TB.RECIPE_TRAINER_TARGETS[9954]["Grumnus Steelshaper - Ironforge"]={{m=1455,x=49.96,y=42.81}}
TB.RECIPE_TRAINER_TARGETS[9954]["Okothos Ironrager - Orgrimmar"]={{m=1454,x=79.80,y=24.06}}
TB.RECIPE_TRAINER_TARGETS[9954]["Shayis Steelfury - Orgrimmar"]={{m=1454,x=80.24,y=23.44}}
TB.RECIPE_TRAINER_TARGETS[9959]={}
TB.RECIPE_TRAINER_TARGETS[9959]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9959]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9959]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9961]={}
TB.RECIPE_TRAINER_TARGETS[9961]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9968]={}
TB.RECIPE_TRAINER_TARGETS[9968]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9974]={}
TB.RECIPE_TRAINER_TARGETS[9974]["Grumnus Steelshaper - Ironforge"]={{m=1455,x=49.96,y=42.81}}
TB.RECIPE_TRAINER_TARGETS[9974]["Okothos Ironrager - Orgrimmar"]={{m=1454,x=79.80,y=24.06}}
TB.RECIPE_TRAINER_TARGETS[9974]["Shayis Steelfury - Orgrimmar"]={{m=1454,x=80.24,y=23.44}}
TB.RECIPE_TRAINER_TARGETS[9983]={}
TB.RECIPE_TRAINER_TARGETS[9983]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[9983]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9983]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[9983]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[9983]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[9983]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9983]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9983]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[9983]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[9983]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[9983]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[9983]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[9983]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[9983]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[9983]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[9983]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[9983]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[9983]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[9983]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9983]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[9983]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[9983]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[9983]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[9983]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[9983]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9983]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[9985]={}
TB.RECIPE_TRAINER_TARGETS[9985]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9985]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[9985]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9985]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9985]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[9985]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[9985]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[9985]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[9985]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[9985]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9985]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[9985]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[9985]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9986]={}
TB.RECIPE_TRAINER_TARGETS[9986]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9986]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[9986]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9986]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9986]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[9986]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[9986]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[9986]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[9986]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[9986]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9986]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[9986]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[9986]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9987]={}
TB.RECIPE_TRAINER_TARGETS[9987]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9987]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[9987]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9987]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9987]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[9987]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[9987]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[9987]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[9987]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[9987]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[9987]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[9987]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[9987]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[9993]={}
TB.RECIPE_TRAINER_TARGETS[9993]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[9993]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[9993]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[9993]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[10001]={}
TB.RECIPE_TRAINER_TARGETS[10001]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[10001]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[10001]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[10003]={}
TB.RECIPE_TRAINER_TARGETS[10003]["Borgosh Corebender - Orgrimmar"]={{m=1454,x=79.41,y=23.74}}
TB.RECIPE_TRAINER_TARGETS[10003]["Borgus Steelhand - Stormwind City"]={{m=1453,x=59.40,y=34.26}}
TB.RECIPE_TRAINER_TARGETS[10003]["Ironus Coldsteel - Ironforge"]={{m=1455,x=50.33,y=43.56}}
TB.RECIPE_TRAINER_TARGETS[10003]["Kelgruk Bloodaxe - Orgrimmar"]={{m=1454,x=81.95,y=18.02}}
TB.RECIPE_TRAINER_TARGETS[10007]={}
TB.RECIPE_TRAINER_TARGETS[10007]["Borgosh Corebender - Orgrimmar"]={{m=1454,x=79.41,y=23.74}}
TB.RECIPE_TRAINER_TARGETS[10007]["Borgus Steelhand - Stormwind City"]={{m=1453,x=59.40,y=34.26}}
TB.RECIPE_TRAINER_TARGETS[10007]["Ironus Coldsteel - Ironforge"]={{m=1455,x=50.33,y=43.56}}
TB.RECIPE_TRAINER_TARGETS[10007]["Kelgruk Bloodaxe - Orgrimmar"]={{m=1454,x=81.95,y=18.02}}
TB.RECIPE_TRAINER_TARGETS[10011]={}
TB.RECIPE_TRAINER_TARGETS[10011]["Borgosh Corebender - Orgrimmar"]={{m=1454,x=79.41,y=23.74}}
TB.RECIPE_TRAINER_TARGETS[10011]["Borgus Steelhand - Stormwind City"]={{m=1453,x=59.40,y=34.26}}
TB.RECIPE_TRAINER_TARGETS[10011]["Ironus Coldsteel - Ironforge"]={{m=1455,x=50.33,y=43.56}}
TB.RECIPE_TRAINER_TARGETS[10011]["Kelgruk Bloodaxe - Orgrimmar"]={{m=1454,x=81.95,y=18.02}}
TB.RECIPE_TRAINER_TARGETS[10015]={}
TB.RECIPE_TRAINER_TARGETS[10015]["Borgosh Corebender - Orgrimmar"]={{m=1454,x=79.41,y=23.74}}
TB.RECIPE_TRAINER_TARGETS[10015]["Borgus Steelhand - Stormwind City"]={{m=1453,x=59.40,y=34.26}}
TB.RECIPE_TRAINER_TARGETS[10015]["Ironus Coldsteel - Ironforge"]={{m=1455,x=50.33,y=43.56}}
TB.RECIPE_TRAINER_TARGETS[10015]["Kelgruk Bloodaxe - Orgrimmar"]={{m=1454,x=81.95,y=18.02}}
TB.RECIPE_TRAINER_TARGETS[10097]={}
TB.RECIPE_TRAINER_TARGETS[10097]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[10097]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[10097]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[10097]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[10097]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[10097]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[10097]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[10097]["Halavuul Cragwind - Zephras Isle"]={{m=2521,x=65.44,y=80.47}}
TB.RECIPE_TRAINER_TARGETS[10097]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[10097]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[10097]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[10097]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[10097]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[10097]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[10097]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[10097]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[10098]={}
TB.RECIPE_TRAINER_TARGETS[10098]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[10098]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[10098]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[10098]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[10098]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[10098]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[10098]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[10098]["Halavuul Cragwind - Zephras Isle"]={{m=2521,x=65.44,y=80.47}}
TB.RECIPE_TRAINER_TARGETS[10098]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[10098]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[10098]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[10098]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[10098]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[10098]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[10098]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[10098]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[10482]={}
TB.RECIPE_TRAINER_TARGETS[10482]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[10482]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[10487]={}
TB.RECIPE_TRAINER_TARGETS[10487]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10487]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[10487]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[10499]={}
TB.RECIPE_TRAINER_TARGETS[10499]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10499]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[10499]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[10499]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[10507]={}
TB.RECIPE_TRAINER_TARGETS[10507]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10507]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[10507]["Jarael - Shen'dralas"]={{m=2652,x=42.60,y=77.60}}
TB.RECIPE_TRAINER_TARGETS[10507]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[10507]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[10511]={}
TB.RECIPE_TRAINER_TARGETS[10511]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[10511]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10511]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[10511]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[10511]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[10518]={}
TB.RECIPE_TRAINER_TARGETS[10518]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[10518]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10518]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[10518]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[10518]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[10548]={}
TB.RECIPE_TRAINER_TARGETS[10548]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[10548]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10548]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[10552]={}
TB.RECIPE_TRAINER_TARGETS[10552]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[10552]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10552]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[10556]={}
TB.RECIPE_TRAINER_TARGETS[10556]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[10556]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10556]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[10558]={}
TB.RECIPE_TRAINER_TARGETS[10558]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[10558]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10558]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[10619]={}
TB.RECIPE_TRAINER_TARGETS[10619]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[10619]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[10621]={}
TB.RECIPE_TRAINER_TARGETS[10621]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[10621]["Se'Jib - Stranglethorn Vale"]={{m=1434,x=36.50,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[10630]={}
TB.RECIPE_TRAINER_TARGETS[10630]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[10630]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[10632]={}
TB.RECIPE_TRAINER_TARGETS[10632]["Brumn Winterhoof - Arathi Highlands"]={{m=1417,x=28.30,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[10632]["Sarah Tanner - Searing Gorge"]={{m=1427,x=63.60,y=76.00}}
TB.RECIPE_TRAINER_TARGETS[10647]={}
TB.RECIPE_TRAINER_TARGETS[10647]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[10647]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[10647]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[10647]["Se'Jib - Stranglethorn Vale"]={{m=1434,x=36.50,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[10650]={}
TB.RECIPE_TRAINER_TARGETS[10650]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[10650]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[10841]={}
TB.RECIPE_TRAINER_TARGETS[10841]["Doctor Gregory Victor - Arathi Highlands"]={{m=1417,x=73.40,y=36.70}}
TB.RECIPE_TRAINER_TARGETS[10841]["Doctor Gustaf VanHowzen - Dustwallow Marsh"]={{m=1445,x=67.80,y=49.00}}
TB.RECIPE_TRAINER_TARGETS[11448]={}
TB.RECIPE_TRAINER_TARGETS[11448]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[11448]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[11448]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[11448]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[11448]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[11449]={}
TB.RECIPE_TRAINER_TARGETS[11449]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[11449]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[11449]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[11449]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[11449]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[11449]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[11449]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[11450]={}
TB.RECIPE_TRAINER_TARGETS[11450]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[11450]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[11450]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[11450]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[11450]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[11450]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[11450]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[11451]={}
TB.RECIPE_TRAINER_TARGETS[11451]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[11451]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[11451]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[11451]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[11451]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[11452]={}
TB.RECIPE_TRAINER_TARGETS[11452]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[11452]["Jarkal Mossmeld - Badlands"]={{m=1418,x=2.42,y=46.06}}
TB.RECIPE_TRAINER_TARGETS[11460]={}
TB.RECIPE_TRAINER_TARGETS[11460]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[11460]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[11460]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[11461]={}
TB.RECIPE_TRAINER_TARGETS[11461]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[11461]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[11461]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[11465]={}
TB.RECIPE_TRAINER_TARGETS[11465]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[11465]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[11465]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[11467]={}
TB.RECIPE_TRAINER_TARGETS[11467]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[11467]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[11467]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[11478]={}
TB.RECIPE_TRAINER_TARGETS[11478]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[11478]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[11478]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[12045]={}
TB.RECIPE_TRAINER_TARGETS[12045]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[12045]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12045]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12045]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[12045]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12045]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[12045]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[12045]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[12045]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12045]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[12045]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[12045]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[12045]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[12045]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[12045]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[12045]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[12045]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[12045]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[12045]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[12045]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[12045]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12045]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[12045]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[12045]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[12045]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[12046]={}
TB.RECIPE_TRAINER_TARGETS[12046]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[12046]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12046]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12046]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[12046]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12046]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[12046]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[12046]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[12046]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12046]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[12046]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[12046]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[12046]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[12046]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[12046]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[12046]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[12046]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[12046]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[12046]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[12046]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[12046]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12046]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[12046]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[12046]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[12046]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[12048]={}
TB.RECIPE_TRAINER_TARGETS[12048]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12048]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12048]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12048]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12048]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[12048]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12049]={}
TB.RECIPE_TRAINER_TARGETS[12049]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12049]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12049]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12049]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12049]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[12049]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12050]={}
TB.RECIPE_TRAINER_TARGETS[12050]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12050]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12050]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12050]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12050]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[12050]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12052]={}
TB.RECIPE_TRAINER_TARGETS[12052]["Jalane Ayrole - Stormwind City"]={{m=1453,x=40.40,y=84.60}}
TB.RECIPE_TRAINER_TARGETS[12052]["Josephine Lister - Undercity"]={{m=1458,x=86.70,y=22.10}}
TB.RECIPE_TRAINER_TARGETS[12053]={}
TB.RECIPE_TRAINER_TARGETS[12053]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12053]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12053]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12053]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12053]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[12053]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12055]={}
TB.RECIPE_TRAINER_TARGETS[12055]["Jalane Ayrole - Stormwind City"]={{m=1453,x=40.40,y=84.60}}
TB.RECIPE_TRAINER_TARGETS[12055]["Josephine Lister - Undercity"]={{m=1458,x=86.70,y=22.10}}
TB.RECIPE_TRAINER_TARGETS[12061]={}
TB.RECIPE_TRAINER_TARGETS[12061]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12061]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12061]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12061]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12061]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[12061]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12065]={}
TB.RECIPE_TRAINER_TARGETS[12065]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12065]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12065]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12065]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[12065]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12067]={}
TB.RECIPE_TRAINER_TARGETS[12067]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12067]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12067]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12067]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12067]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[12067]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12069]={}
TB.RECIPE_TRAINER_TARGETS[12069]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12069]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12069]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12069]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12069]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[12069]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12070]={}
TB.RECIPE_TRAINER_TARGETS[12070]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[12070]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12070]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[12070]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[12070]["Melanori - Shen'dralas"]={{m=2652,x=43.50,y=77.90}}
TB.RECIPE_TRAINER_TARGETS[12070]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12071]={}
TB.RECIPE_TRAINER_TARGETS[12071]["Jalane Ayrole - Stormwind City"]={{m=1453,x=40.40,y=84.60}}
TB.RECIPE_TRAINER_TARGETS[12071]["Josephine Lister - Undercity"]={{m=1458,x=86.70,y=22.10}}
TB.RECIPE_TRAINER_TARGETS[12072]={}
TB.RECIPE_TRAINER_TARGETS[12072]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12072]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12073]={}
TB.RECIPE_TRAINER_TARGETS[12073]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12073]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12074]={}
TB.RECIPE_TRAINER_TARGETS[12074]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12074]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12076]={}
TB.RECIPE_TRAINER_TARGETS[12076]["Jalane Ayrole - Stormwind City"]={{m=1453,x=40.40,y=84.60}}
TB.RECIPE_TRAINER_TARGETS[12076]["Josephine Lister - Undercity"]={{m=1458,x=86.70,y=22.10}}
TB.RECIPE_TRAINER_TARGETS[12077]={}
TB.RECIPE_TRAINER_TARGETS[12077]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12077]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12079]={}
TB.RECIPE_TRAINER_TARGETS[12079]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12079]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12082]={}
TB.RECIPE_TRAINER_TARGETS[12082]["Jalane Ayrole - Stormwind City"]={{m=1453,x=40.40,y=84.60}}
TB.RECIPE_TRAINER_TARGETS[12082]["Josephine Lister - Undercity"]={{m=1458,x=86.70,y=22.10}}
TB.RECIPE_TRAINER_TARGETS[12088]={}
TB.RECIPE_TRAINER_TARGETS[12088]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12088]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12092]={}
TB.RECIPE_TRAINER_TARGETS[12092]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[12092]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[12584]={}
TB.RECIPE_TRAINER_TARGETS[12584]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12584]["Finbus Geargrind - Duskwood"]={{m=1431,x=77.40,y=48.80}}
TB.RECIPE_TRAINER_TARGETS[12584]["Franklin Lloyd - Undercity"]={{m=1458,x=75.70,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[12584]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12584]["Lilliam Sparkspindle - Stormwind City"]={{m=1453,x=62.10,y=30.60}}
TB.RECIPE_TRAINER_TARGETS[12584]["Nogg - Orgrimmar"]={{m=1454,x=75.90,y=25.20}}
TB.RECIPE_TRAINER_TARGETS[12584]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12584]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12584]["Trixie Quikswitch - Ironforge"]={{m=1455,x=67.80,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[12585]={}
TB.RECIPE_TRAINER_TARGETS[12585]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12585]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12585]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12585]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12586]={}
TB.RECIPE_TRAINER_TARGETS[12586]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12586]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12586]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12586]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12589]={}
TB.RECIPE_TRAINER_TARGETS[12589]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12589]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12589]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12589]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12590]={}
TB.RECIPE_TRAINER_TARGETS[12590]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12590]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12590]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12590]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12591]={}
TB.RECIPE_TRAINER_TARGETS[12591]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12591]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12591]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12591]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12594]={}
TB.RECIPE_TRAINER_TARGETS[12594]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12594]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12594]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12594]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12595]={}
TB.RECIPE_TRAINER_TARGETS[12595]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12595]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12595]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12595]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12596]={}
TB.RECIPE_TRAINER_TARGETS[12596]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12596]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12596]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12596]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12599]={}
TB.RECIPE_TRAINER_TARGETS[12599]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12599]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12599]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12599]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12603]={}
TB.RECIPE_TRAINER_TARGETS[12603]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12603]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12603]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[12603]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[12609]={}
TB.RECIPE_TRAINER_TARGETS[12609]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[12609]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[12609]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[12609]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[12609]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[12609]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[12609]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[12618]={}
TB.RECIPE_TRAINER_TARGETS[12618]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12618]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12619]={}
TB.RECIPE_TRAINER_TARGETS[12619]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12619]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12621]={}
TB.RECIPE_TRAINER_TARGETS[12621]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12621]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12622]={}
TB.RECIPE_TRAINER_TARGETS[12622]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[12622]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[12715]={}
TB.RECIPE_TRAINER_TARGETS[12715]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[12715]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[12715]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[12716]={}
TB.RECIPE_TRAINER_TARGETS[12716]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[12717]={}
TB.RECIPE_TRAINER_TARGETS[12717]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[12717]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[12717]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[12718]={}
TB.RECIPE_TRAINER_TARGETS[12718]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[12718]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[12718]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[12754]={}
TB.RECIPE_TRAINER_TARGETS[12754]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[12754]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[12754]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[12755]={}
TB.RECIPE_TRAINER_TARGETS[12755]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[12755]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[12755]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[12758]={}
TB.RECIPE_TRAINER_TARGETS[12758]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[12758]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[12758]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[12759]={}
TB.RECIPE_TRAINER_TARGETS[12759]["Oglethorpe Obnoticus - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.35}}
TB.RECIPE_TRAINER_TARGETS[12759]["Tinkmaster Overspark - Ironforge"]={{m=1455,x=69.55,y=50.33}}
TB.RECIPE_TRAINER_TARGETS[12760]={}
TB.RECIPE_TRAINER_TARGETS[12760]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[12760]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[12760]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[12895]={}
TB.RECIPE_TRAINER_TARGETS[12895]["Oglethorpe Obnoticus - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.35}}
TB.RECIPE_TRAINER_TARGETS[12895]["Tinkmaster Overspark - Ironforge"]={{m=1455,x=69.55,y=50.33}}
TB.RECIPE_TRAINER_TARGETS[12895]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[12897]={}
TB.RECIPE_TRAINER_TARGETS[12897]["Oglethorpe Obnoticus - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.35}}
TB.RECIPE_TRAINER_TARGETS[12897]["Tinkmaster Overspark - Ironforge"]={{m=1455,x=69.55,y=50.33}}
TB.RECIPE_TRAINER_TARGETS[12899]={}
TB.RECIPE_TRAINER_TARGETS[12899]["Oglethorpe Obnoticus - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.35}}
TB.RECIPE_TRAINER_TARGETS[12899]["Tinkmaster Overspark - Ironforge"]={{m=1455,x=69.55,y=50.33}}
TB.RECIPE_TRAINER_TARGETS[12902]={}
TB.RECIPE_TRAINER_TARGETS[12902]["Oglethorpe Obnoticus - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.35}}
TB.RECIPE_TRAINER_TARGETS[12902]["Tinkmaster Overspark - Ironforge"]={{m=1455,x=69.55,y=50.33}}
TB.RECIPE_TRAINER_TARGETS[12903]={}
TB.RECIPE_TRAINER_TARGETS[12903]["Oglethorpe Obnoticus - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.35}}
TB.RECIPE_TRAINER_TARGETS[12903]["Tinkmaster Overspark - Ironforge"]={{m=1455,x=69.55,y=50.33}}
TB.RECIPE_TRAINER_TARGETS[12905]={}
TB.RECIPE_TRAINER_TARGETS[12905]["Oglethorpe Obnoticus - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.35}}
TB.RECIPE_TRAINER_TARGETS[12905]["Tinkmaster Overspark - Ironforge"]={{m=1455,x=69.55,y=50.33}}
TB.RECIPE_TRAINER_TARGETS[12906]={}
TB.RECIPE_TRAINER_TARGETS[12906]["Oglethorpe Obnoticus - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.35}}
TB.RECIPE_TRAINER_TARGETS[12906]["Tinkmaster Overspark - Ironforge"]={{m=1455,x=69.55,y=50.33}}
TB.RECIPE_TRAINER_TARGETS[12907]={}
TB.RECIPE_TRAINER_TARGETS[12907]["Oglethorpe Obnoticus - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.35}}
TB.RECIPE_TRAINER_TARGETS[12907]["Tinkmaster Overspark - Ironforge"]={{m=1455,x=69.55,y=50.33}}
TB.RECIPE_TRAINER_TARGETS[12908]={}
TB.RECIPE_TRAINER_TARGETS[12908]["Melbin Powderfuse - Riverglades"]={{m=2548,x=77.75,y=50.87}}
TB.RECIPE_TRAINER_TARGETS[12908]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[12908]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[13028]={}
TB.RECIPE_TRAINER_TARGETS[13028]["Henry Stern - Razorfen Downs"]={{m=1413,x=50.91,y=92.88}}
TB.RECIPE_TRAINER_TARGETS[13240]={}
TB.RECIPE_TRAINER_TARGETS[13240]["Nixx Sprocketspring - Tanaris"]={{m=1446,x=52.48,y=27.33}}
TB.RECIPE_TRAINER_TARGETS[13240]["Vazario Linkgrease - The Barrens"]={{m=1413,x=62.69,y=36.25}}
TB.RECIPE_TRAINER_TARGETS[13378]={}
TB.RECIPE_TRAINER_TARGETS[13378]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13378]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13378]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13378]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13378]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13378]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13378]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13378]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13378]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13378]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13421]={}
TB.RECIPE_TRAINER_TARGETS[13421]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13421]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13421]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13421]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13421]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13421]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13421]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13421]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13421]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13421]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13485]={}
TB.RECIPE_TRAINER_TARGETS[13485]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13485]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13485]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13485]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13485]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13485]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13485]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13485]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13485]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13485]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13485]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13485]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13501]={}
TB.RECIPE_TRAINER_TARGETS[13501]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13501]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13501]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13501]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13501]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13501]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13501]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13501]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13501]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13501]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13501]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13503]={}
TB.RECIPE_TRAINER_TARGETS[13503]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13503]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13503]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13503]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13503]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13503]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13503]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13503]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13503]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13503]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13503]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13503]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13529]={}
TB.RECIPE_TRAINER_TARGETS[13529]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13529]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13529]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13529]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13529]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13529]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13529]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13529]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13529]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13529]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13529]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13529]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13538]={}
TB.RECIPE_TRAINER_TARGETS[13538]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13538]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13538]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13538]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13538]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13538]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13538]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13538]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13538]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13538]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13538]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13538]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13607]={}
TB.RECIPE_TRAINER_TARGETS[13607]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13607]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13607]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13607]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13607]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13607]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13607]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13607]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13607]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13607]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13622]={}
TB.RECIPE_TRAINER_TARGETS[13622]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13622]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13622]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13622]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13622]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13622]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13622]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13622]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13622]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13622]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13622]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13626]={}
TB.RECIPE_TRAINER_TARGETS[13626]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13626]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13626]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13626]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13626]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13626]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13626]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13626]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13626]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13626]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13626]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13626]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13628]={}
TB.RECIPE_TRAINER_TARGETS[13628]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13628]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[13628]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[13628]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13628]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13628]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[13628]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[13628]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[13628]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[13628]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[13631]={}
TB.RECIPE_TRAINER_TARGETS[13631]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13631]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13631]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13631]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13631]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13635]={}
TB.RECIPE_TRAINER_TARGETS[13635]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13635]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13635]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13635]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13635]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13637]={}
TB.RECIPE_TRAINER_TARGETS[13637]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13637]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13637]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13637]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13637]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13640]={}
TB.RECIPE_TRAINER_TARGETS[13640]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13640]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13640]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13640]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13640]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13642]={}
TB.RECIPE_TRAINER_TARGETS[13642]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13642]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13642]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13642]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13642]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13644]={}
TB.RECIPE_TRAINER_TARGETS[13644]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13644]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13644]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13644]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13644]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13648]={}
TB.RECIPE_TRAINER_TARGETS[13648]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13648]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13648]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13648]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13648]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13657]={}
TB.RECIPE_TRAINER_TARGETS[13657]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13657]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13657]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13657]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13657]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13659]={}
TB.RECIPE_TRAINER_TARGETS[13659]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13659]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13659]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13659]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13659]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13661]={}
TB.RECIPE_TRAINER_TARGETS[13661]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13661]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13661]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13661]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13661]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13663]={}
TB.RECIPE_TRAINER_TARGETS[13663]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13663]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13663]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13663]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13663]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13693]={}
TB.RECIPE_TRAINER_TARGETS[13693]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13693]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13693]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13693]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13693]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13695]={}
TB.RECIPE_TRAINER_TARGETS[13695]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13695]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13695]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13695]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13695]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13700]={}
TB.RECIPE_TRAINER_TARGETS[13700]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13700]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13700]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13700]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13700]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13702]={}
TB.RECIPE_TRAINER_TARGETS[13702]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13702]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13702]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13702]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13702]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13746]={}
TB.RECIPE_TRAINER_TARGETS[13746]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13746]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13746]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13746]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13746]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13794]={}
TB.RECIPE_TRAINER_TARGETS[13794]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13794]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13794]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13794]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13794]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13815]={}
TB.RECIPE_TRAINER_TARGETS[13815]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13815]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13815]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13815]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13815]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13822]={}
TB.RECIPE_TRAINER_TARGETS[13822]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13822]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13822]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13822]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13822]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13836]={}
TB.RECIPE_TRAINER_TARGETS[13836]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13836]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13836]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13836]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13836]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13858]={}
TB.RECIPE_TRAINER_TARGETS[13858]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13858]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13858]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13858]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13858]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13887]={}
TB.RECIPE_TRAINER_TARGETS[13887]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13887]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13887]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13887]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13887]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13890]={}
TB.RECIPE_TRAINER_TARGETS[13890]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13890]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[13890]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[13890]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[13890]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[13905]={}
TB.RECIPE_TRAINER_TARGETS[13905]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13917]={}
TB.RECIPE_TRAINER_TARGETS[13917]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13935]={}
TB.RECIPE_TRAINER_TARGETS[13935]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13937]={}
TB.RECIPE_TRAINER_TARGETS[13937]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13939]={}
TB.RECIPE_TRAINER_TARGETS[13939]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13941]={}
TB.RECIPE_TRAINER_TARGETS[13941]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13943]={}
TB.RECIPE_TRAINER_TARGETS[13943]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[13948]={}
TB.RECIPE_TRAINER_TARGETS[13948]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[14293]={}
TB.RECIPE_TRAINER_TARGETS[14293]["Alanna Raveneye - Teldrassil"]={{m=1438,x=36.70,y=34.20}}
TB.RECIPE_TRAINER_TARGETS[14293]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[14293]["Betty Quin - Stormwind City"]={{m=1453,x=53.00,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[14293]["Eaysaa Brightgust - Zephras Isle"]={{m=2521,x=59.19,y=76.40}}
TB.RECIPE_TRAINER_TARGETS[14293]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[14293]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[14293]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[14293]["Jhag - Orgrimmar"]={{m=1454,x=53.60,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[14293]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[14293]["Lalina Summermoon - Darnassus"]={{m=1457,x=59.00,y=12.90}}
TB.RECIPE_TRAINER_TARGETS[14293]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[14293]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[14293]["Malcomb Wynn - Undercity"]={{m=1458,x=62.10,y=60.60}}
TB.RECIPE_TRAINER_TARGETS[14293]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[14293]["Mot Dawnstrider - Thunder Bluff"]={{m=1456,x=45.20,y=38.70}}
TB.RECIPE_TRAINER_TARGETS[14293]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_TRAINER_TARGETS[14293]["Pa'zula - Durotar"]={{m=1411,x=56.60,y=73.70}}
TB.RECIPE_TRAINER_TARGETS[14293]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[14293]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[14293]["Thonys Pillarstone - Ironforge"]={{m=1455,x=60.50,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[14293]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_TRAINER_TARGETS[14293]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[14293]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[14379]={}
TB.RECIPE_TRAINER_TARGETS[14379]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[14379]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[14379]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[14379]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[14379]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[14379]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[14379]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[14379]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[14379]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[14379]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[14379]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[14379]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[14379]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[14380]={}
TB.RECIPE_TRAINER_TARGETS[14380]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[14380]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[14380]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[14380]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[14807]={}
TB.RECIPE_TRAINER_TARGETS[14807]["Alanna Raveneye - Teldrassil"]={{m=1438,x=36.70,y=34.20}}
TB.RECIPE_TRAINER_TARGETS[14807]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[14807]["Betty Quin - Stormwind City"]={{m=1453,x=53.00,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[14807]["Eaysaa Brightgust - Zephras Isle"]={{m=2521,x=59.19,y=76.40}}
TB.RECIPE_TRAINER_TARGETS[14807]["Gimble Thistlefuzz - Ironforge"]={{m=1455,x=60.10,y=45.30}}
TB.RECIPE_TRAINER_TARGETS[14807]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[14807]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[14807]["Jhag - Orgrimmar"]={{m=1454,x=53.60,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[14807]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[14807]["Lalina Summermoon - Darnassus"]={{m=1457,x=59.00,y=12.90}}
TB.RECIPE_TRAINER_TARGETS[14807]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[14807]["Lucan Cordell - Stormwind City"]={{m=1453,x=53.10,y=74.30}}
TB.RECIPE_TRAINER_TARGETS[14807]["Malcomb Wynn - Undercity"]={{m=1458,x=62.10,y=60.60}}
TB.RECIPE_TRAINER_TARGETS[14807]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[14807]["Mot Dawnstrider - Thunder Bluff"]={{m=1456,x=45.20,y=38.70}}
TB.RECIPE_TRAINER_TARGETS[14807]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_TRAINER_TARGETS[14807]["Pa'zula - Durotar"]={{m=1411,x=56.60,y=73.70}}
TB.RECIPE_TRAINER_TARGETS[14807]["Taladan - Darnassus"]={{m=1457,x=58.50,y=13.40}}
TB.RECIPE_TRAINER_TARGETS[14807]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[14807]["Thonys Pillarstone - Ironforge"]={{m=1455,x=60.50,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[14807]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_TRAINER_TARGETS[14807]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[14807]["Xylinnia Starshine - Feralas"]={{m=1444,x=31.60,y=44.30}}
TB.RECIPE_TRAINER_TARGETS[14809]={}
TB.RECIPE_TRAINER_TARGETS[14809]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[14809]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[14809]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[14809]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[14809]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[14810]={}
TB.RECIPE_TRAINER_TARGETS[14810]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[14810]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[14810]["Kitta Firewind - Elwynn Forest"]={{m=1429,x=65.00,y=70.70}}
TB.RECIPE_TRAINER_TARGETS[14810]["Melanie Sable - Riverglades"]={{m=2548,x=66.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[14810]["Vanessa Sellers - Alterac Mountains"]={{m=1416,x=16.80,y=62.20}}
TB.RECIPE_TRAINER_TARGETS[14891]={}
TB.RECIPE_TRAINER_TARGETS[14891]["Gloom'rel - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_TRAINER_TARGETS[14930]={}
TB.RECIPE_TRAINER_TARGETS[14930]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[14930]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[14930]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[14930]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[14930]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[14932]={}
TB.RECIPE_TRAINER_TARGETS[14932]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[14932]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[14932]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[14932]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[14932]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[15255]={}
TB.RECIPE_TRAINER_TARGETS[15255]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[15255]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[15255]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[15255]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[15833]={}
TB.RECIPE_TRAINER_TARGETS[15833]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[15833]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[15833]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[15972]={}
TB.RECIPE_TRAINER_TARGETS[15972]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[15972]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[15972]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[15972]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[16153]={}
TB.RECIPE_TRAINER_TARGETS[16153]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[16153]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[16153]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[16153]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[16153]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[16153]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[16153]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[16153]["Halavuul Cragwind - Zephras Isle"]={{m=2521,x=65.44,y=80.47}}
TB.RECIPE_TRAINER_TARGETS[16153]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[16153]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[16153]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[16153]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[16153]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[16153]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[16153]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[16153]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[16639]={}
TB.RECIPE_TRAINER_TARGETS[16639]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[16640]={}
TB.RECIPE_TRAINER_TARGETS[16640]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[16641]={}
TB.RECIPE_TRAINER_TARGETS[16641]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[17180]={}
TB.RECIPE_TRAINER_TARGETS[17180]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[17181]={}
TB.RECIPE_TRAINER_TARGETS[17181]["Annora - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_TRAINER_TARGETS[17551]={}
TB.RECIPE_TRAINER_TARGETS[17551]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[17551]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[17551]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[18401]={}
TB.RECIPE_TRAINER_TARGETS[18401]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[18401]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[18402]={}
TB.RECIPE_TRAINER_TARGETS[18402]["Daryl Stack - Hillsbrad Foothills"]={{m=1424,x=63.60,y=20.90}}
TB.RECIPE_TRAINER_TARGETS[18402]["Timothy Worthington - Dustwallow Marsh"]={{m=1445,x=66.20,y=51.70}}
TB.RECIPE_TRAINER_TARGETS[18629]={}
TB.RECIPE_TRAINER_TARGETS[18629]["Doctor Gregory Victor - Arathi Highlands"]={{m=1417,x=73.40,y=36.70}}
TB.RECIPE_TRAINER_TARGETS[18629]["Doctor Gustaf VanHowzen - Dustwallow Marsh"]={{m=1445,x=67.80,y=49.00}}
TB.RECIPE_TRAINER_TARGETS[18630]={}
TB.RECIPE_TRAINER_TARGETS[18630]["Doctor Gregory Victor - Arathi Highlands"]={{m=1417,x=73.40,y=36.70}}
TB.RECIPE_TRAINER_TARGETS[18630]["Doctor Gustaf VanHowzen - Dustwallow Marsh"]={{m=1445,x=67.80,y=49.00}}
TB.RECIPE_TRAINER_TARGETS[19047]={}
TB.RECIPE_TRAINER_TARGETS[19047]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[19047]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[19047]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[19058]={}
TB.RECIPE_TRAINER_TARGETS[19058]["Caryssia Moonhunter - Feralas"]={{m=1444,x=89.40,y=46.60}}
TB.RECIPE_TRAINER_TARGETS[19058]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[19058]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[19435]={}
TB.RECIPE_TRAINER_TARGETS[19435]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_TRAINER_TARGETS[19567]={}
TB.RECIPE_TRAINER_TARGETS[19567]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[19567]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[19666]={}
TB.RECIPE_TRAINER_TARGETS[19666]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[19666]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[19666]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[19666]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[19666]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[19666]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[19666]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[19666]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[19666]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[19666]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[19666]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[19666]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[19667]={}
TB.RECIPE_TRAINER_TARGETS[19667]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[19667]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[19667]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[19667]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[19667]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[19667]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[19667]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[19667]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[19667]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[19667]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[19667]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[19667]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[19668]={}
TB.RECIPE_TRAINER_TARGETS[19668]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[19668]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[19668]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[19669]={}
TB.RECIPE_TRAINER_TARGETS[19669]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[19788]={}
TB.RECIPE_TRAINER_TARGETS[19788]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[19788]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[19790]={}
TB.RECIPE_TRAINER_TARGETS[19790]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[19791]={}
TB.RECIPE_TRAINER_TARGETS[19791]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[20201]={}
TB.RECIPE_TRAINER_TARGETS[20201]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[20648]={}
TB.RECIPE_TRAINER_TARGETS[20648]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[20648]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[20648]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[20648]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[20648]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[20648]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[20648]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[20648]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[20648]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[20648]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[20648]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[20648]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[20649]={}
TB.RECIPE_TRAINER_TARGETS[20649]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[20649]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[20649]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[20649]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[20649]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[20649]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[20649]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[20649]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[20649]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[20650]={}
TB.RECIPE_TRAINER_TARGETS[20650]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[20650]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[21175]={}
TB.RECIPE_TRAINER_TARGETS[21175]["Alegorn - Darnassus"]={{m=1457,x=48.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[21175]["Aska Mistrunner - Thunder Bluff"]={{m=1456,x=50.80,y=52.20}}
TB.RECIPE_TRAINER_TARGETS[21175]["Cook Ghilm - Dun Morogh"]={{m=1426,x=68.30,y=54.40}}
TB.RECIPE_TRAINER_TARGETS[21175]["Cook Torka - Durotar"]={{m=1411,x=51.20,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[21175]["Crystal Boughman - Redridge Mountains"]={{m=1433,x=17.70,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[21175]["Daryl Riknussun - Ironforge"]={{m=1455,x=60.00,y=36.60}}
TB.RECIPE_TRAINER_TARGETS[21175]["Duhng - The Barrens"]={{m=1413,x=55.30,y=31.80}}
TB.RECIPE_TRAINER_TARGETS[21175]["Eunice Burch - Undercity"]={{m=1458,x=62.20,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[21175]["Gorg - Riverglades"]={{m=2548,x=58.70,y=44.70}}
TB.RECIPE_TRAINER_TARGETS[21175]["Gremlock Pilsnor - Dun Morogh"]={{m=1426,x=47.60,y=52.40}}
TB.RECIPE_TRAINER_TARGETS[21175]["Katherine Lee - Alterac Mountains"]={{m=1416,x=12.62,y=65.80}}
TB.RECIPE_TRAINER_TARGETS[21175]["Mudduk - Stranglethorn Vale"]={{m=1434,x=31.30,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[21175]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.70,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[21175]["Ortak Lomgok - Mount Hyjal"]={{m=2482,x=13.00,y=52.80}}
TB.RECIPE_TRAINER_TARGETS[21175]["Pyall Silentstride - Mulgore"]={{m=1412,x=44.90,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[21175]["Stephen Ryback - Stormwind City"]={{m=1453,x=78.00,y=53.20}}
TB.RECIPE_TRAINER_TARGETS[21175]["Tomas - Elwynn Forest"]={{m=1429,x=44.30,y=66.00}}
TB.RECIPE_TRAINER_TARGETS[21175]["William Pickman - Tirisfal Glades"]={{m=1420,x=61.75,y=51.44}}
TB.RECIPE_TRAINER_TARGETS[21175]["Zamja - Orgrimmar"]={{m=1454,x=57.40,y=53.90}}
TB.RECIPE_TRAINER_TARGETS[21175]["Zarrin - Teldrassil"]={{m=1438,x=57.10,y=61.20}}
TB.RECIPE_TRAINER_TARGETS[21175]["Zerril Softbreeze - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_TRAINER_TARGETS[22331]={}
TB.RECIPE_TRAINER_TARGETS[22331]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[22331]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[22808]={}
TB.RECIPE_TRAINER_TARGETS[22808]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[22808]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[22808]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[22808]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[22808]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[22808]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[22808]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[22813]={}
TB.RECIPE_TRAINER_TARGETS[22813]["Knot Thimblejack - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_TRAINER_TARGETS[22815]={}
TB.RECIPE_TRAINER_TARGETS[22815]["Knot Thimblejack - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_TRAINER_TARGETS[22967]={}
TB.RECIPE_TRAINER_TARGETS[22967]["Master Elemental Shaper Krixix - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_TRAINER_TARGETS[23070]={}
TB.RECIPE_TRAINER_TARGETS[23070]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[23070]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[23486]={}
TB.RECIPE_TRAINER_TARGETS[23486]["Zap Farflinger - Winterspring"]={{m=1452,x=61.18,y=37.60}}
TB.RECIPE_TRAINER_TARGETS[23489]={}
TB.RECIPE_TRAINER_TARGETS[23489]["Jhordy Lapforge - Tanaris"]={{m=1446,x=52.30,y=26.89}}
TB.RECIPE_TRAINER_TARGETS[24266]={}
TB.RECIPE_TRAINER_TARGETS[24266]["Tablet of Madness - Zul'Gurub"]={{m=1434,x=53.99,y=17.57}}
TB.RECIPE_TRAINER_TARGETS[24654]={}
TB.RECIPE_TRAINER_TARGETS[24654]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[24654]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[24655]={}
TB.RECIPE_TRAINER_TARGETS[24655]["Peter Galen - Azshara"]={{m=1447,x=37.60,y=65.40}}
TB.RECIPE_TRAINER_TARGETS[24655]["Thorkaf Dragoneye - Badlands"]={{m=1418,x=62.70,y=57.40}}
TB.RECIPE_TRAINER_TARGETS[24801]={}
TB.RECIPE_TRAINER_TARGETS[24801]["Calandrath - Silithus"]={{m=1451,x=51.89,y=39.16}}
TB.RECIPE_TRAINER_TARGETS[26011]={}
TB.RECIPE_TRAINER_TARGETS[26011]["Umi Rumplesnicker - Winterspring"]={{m=1452,x=60.88,y=37.62}}
TB.RECIPE_TRAINER_TARGETS[1229432]={}
TB.RECIPE_TRAINER_TARGETS[1229432]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1229432]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[1229504]={}
TB.RECIPE_TRAINER_TARGETS[1229504]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[1229504]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[1229504]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1229504]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[1229504]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1229504]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1229504]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1229504]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[1229517]={}
TB.RECIPE_TRAINER_TARGETS[1229517]["Balthus Stoneflayer - Ironforge"]={{m=1455,x=39.50,y=32.60}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Dranh - The Barrens"]={{m=1413,x=45.00,y=59.00}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Eladriel - Darnassus"]={{m=1457,x=64.00,y=21.90}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Helene Peltskinner - Elwynn Forest"]={{m=1429,x=46.30,y=62.30}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Ishlee Breezewhisper - Zephras Isle"]={{m=2521,x=59.63,y=76.06}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Jayla - Ashenvale"]={{m=1440,x=49.90,y=67.20}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Killian Hagey - Undercity"]={{m=1458,x=70.40,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Kulleg Stonehorn - Feralas"]={{m=1444,x=74.50,y=43.00}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Malux - Desolace"]={{m=1443,x=23.30,y=69.80}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Maris Granger - Stormwind City"]={{m=1453,x=72.30,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Mendalass Tattermend - Zephras Isle"]={{m=2521,x=43.29,y=43.37}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Mooranta - Thunder Bluff"]={{m=1456,x=45.00,y=43.00}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Radnaal Maneweaver - Teldrassil"]={{m=1438,x=42.00,y=50.00}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Rand Rhobart - Tirisfal Glades"]={{m=1420,x=65.50,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Thuwd - Orgrimmar"]={{m=1454,x=63.20,y=45.20}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Wilma Ranthal - Redridge Mountains"]={{m=1433,x=83.60,y=71.20}}
TB.RECIPE_TRAINER_TARGETS[1229517]["Yonn Deepcut - Mulgore"]={{m=1412,x=45.00,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[1229705]={}
TB.RECIPE_TRAINER_TARGETS[1229705]["Angrun - Stranglethorn Vale"]={{m=1434,x=32.20,y=27.50}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Aranae Venomblood - Hillsbrad Foothills"]={{m=1424,x=61.60,y=19.70}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Faruza - Tirisfal Glades"]={{m=1420,x=59.79,y=52.12}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Herbalist Pomeroy - Elwynn Forest"]={{m=1429,x=39.90,y=48.40}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Jandi - Orgrimmar"]={{m=1454,x=55.40,y=39.70}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Komin Winterhoof - Thunder Bluff"]={{m=1456,x=49.90,y=39.90}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Malorne Bladeleaf - Teldrassil"]={{m=1438,x=57.72,y=60.64}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Martha Alliestar - Undercity"]={{m=1458,x=54.30,y=49.60}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Mishiki - Durotar"]={{m=1411,x=55.50,y=75.10}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Reyna Stonebranch - Ironforge"]={{m=1455,x=55.60,y=59.10}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Ruw - Feralas"]={{m=1444,x=76.00,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1229705]["Syriel Nightrain - Zephras Isle"]={{m=2521,x=57.91,y=75.47}}
TB.RECIPE_TRAINER_TARGETS[1229737]={}
TB.RECIPE_TRAINER_TARGETS[1229737]["Aska Mistrunner - Thunder Bluff"]={{m=1456,x=50.80,y=52.20}}
TB.RECIPE_TRAINER_TARGETS[1229737]["Cook Torka - Durotar"]={{m=1411,x=51.20,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1229737]["Duhng - The Barrens"]={{m=1413,x=55.30,y=31.80}}
TB.RECIPE_TRAINER_TARGETS[1229737]["Eunice Burch - Undercity"]={{m=1458,x=62.20,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[1229737]["Gorg - Riverglades"]={{m=2548,x=58.70,y=44.70}}
TB.RECIPE_TRAINER_TARGETS[1229737]["Mudduk - Stranglethorn Vale"]={{m=1434,x=31.30,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[1229737]["Pyall Silentstride - Mulgore"]={{m=1412,x=44.90,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[1229737]["Tomas - Elwynn Forest"]={{m=1429,x=44.30,y=66.00}}
TB.RECIPE_TRAINER_TARGETS[1229737]["William Pickman - Tirisfal Glades"]={{m=1420,x=61.75,y=51.44}}
TB.RECIPE_TRAINER_TARGETS[1229737]["Zamja - Orgrimmar"]={{m=1454,x=57.40,y=53.90}}
TB.RECIPE_TRAINER_TARGETS[1229745]={}
TB.RECIPE_TRAINER_TARGETS[1229745]["Armand Cromwell - Undercity"]={{m=1458,x=80.60,y=31.00}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Astaia - Darnassus"]={{m=1457,x=47.70,y=56.60}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Baelann Swiftcurrent - Zephras Isle"]={{m=2521,x=63.27,y=75.72}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Clyde Kellen - Tirisfal Glades"]={{m=1420,x=67.17,y=50.99}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Fenn Fairweather - Zephras Isle"]={{m=2521,x=45.02,y=48.44}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Kah Mistrunner - Thunder Bluff"]={{m=1456,x=56.10,y=47.00}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Katoom the Angler - The Hinterlands"]={{m=1425,x=80.40,y=81.50}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Kil'Hiwana - Ashenvale"]={{m=1440,x=10.90,y=33.70}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Lau'Tiki - Durotar"]={{m=1411,x=53.30,y=81.50}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Lee Brown - Elwynn Forest"]={{m=1429,x=47.50,y=62.30}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Lui'Mala - Desolace"]={{m=1443,x=22.80,y=72.40}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Lumak - Orgrimmar"]={{m=1454,x=69.80,y=29.30}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Myizz Luckycatch - Stranglethorn Vale"]={{m=1434,x=27.50,y=77.10}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Paxton Ganter - Dun Morogh"]={{m=1426,x=35.50,y=40.30}}
TB.RECIPE_TRAINER_TARGETS[1229745]["Uthan Stillwater - Mulgore"]={{m=1412,x=44.20,y=63.80}}
TB.RECIPE_TRAINER_TARGETS[1230117]={}
TB.RECIPE_TRAINER_TARGETS[1230117]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[1230117]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[1230161]={}
TB.RECIPE_TRAINER_TARGETS[1230161]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[1230161]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[1230161]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[1230161]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[1230161]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[1230161]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[1230161]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1230161]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[1230161]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1230171]={}
TB.RECIPE_TRAINER_TARGETS[1230171]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Elisa Steelhand - Darkshore"]={{m=1439,x=38.14,y=41.11}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[1230171]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1230564]={}
TB.RECIPE_TRAINER_TARGETS[1230564]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Doctor Martin Felben - Undercity"]={{m=1458,x=46.70,y=74.50}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Nyassa Swiftdraught - Zephras Isle"]={{m=2521,x=43.69,y=43.42}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[1230564]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1230643]={}
TB.RECIPE_TRAINER_TARGETS[1230643]["Alanna Raveneye - Teldrassil"]={{m=1438,x=36.70,y=34.20}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Betty Quin - Stormwind City"]={{m=1453,x=53.00,y=73.80}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Godan - Orgrimmar"]={{m=1454,x=53.70,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Hgarth - Stonetalon Mountains"]={{m=1442,x=49.20,y=57.10}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Jhag - Orgrimmar"]={{m=1454,x=53.60,y=38.30}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Lavinia Crowe - Undercity"]={{m=1458,x=62.50,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Malcomb Wynn - Undercity"]={{m=1458,x=62.10,y=60.60}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Mot Dawnstrider - Thunder Bluff"]={{m=1456,x=45.20,y=38.70}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Pa'zula - Durotar"]={{m=1411,x=56.60,y=73.70}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Teg Dawnstrider - Thunder Bluff"]={{m=1456,x=45.00,y=38.00}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Thonys Pillarstone - Ironforge"]={{m=1455,x=60.50,y=44.80}}
TB.RECIPE_TRAINER_TARGETS[1230643]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_TRAINER_TARGETS[1230656]={}
TB.RECIPE_TRAINER_TARGETS[1230656]["Bronk Guzzlegear - Dun Morogh"]={{m=1426,x=50.10,y=50.40}}
TB.RECIPE_TRAINER_TARGETS[1230656]["Graham Van Talen - Undercity"]={{m=1458,x=75.40,y=73.00}}
TB.RECIPE_TRAINER_TARGETS[1230656]["Jenna Lemkenilli - Darkshore"]={{m=1439,x=38.20,y=41.10}}
TB.RECIPE_TRAINER_TARGETS[1230656]["Mukdrak - Durotar"]={{m=1411,x=52.20,y=40.80}}
TB.RECIPE_TRAINER_TARGETS[1230656]["Sprite Jumpsprocket - Stormwind City"]={{m=1453,x=61.90,y=30.80}}
TB.RECIPE_TRAINER_TARGETS[1230656]["Strange Hermit - Zephras Isle"]={{m=2521,x=53.96,y=38.90}}
TB.RECIPE_TRAINER_TARGETS[1230656]["Thund - Orgrimmar"]={{m=1454,x=75.90,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[1230656]["Tinkerwiz - The Barrens"]={{m=1413,x=62.67,y=36.31}}
TB.RECIPE_TRAINER_TARGETS[1230656]["Twizwick Sprocketgrind - Mulgore"]={{m=1412,x=58.70,y=39.40}}
TB.RECIPE_TRAINER_TARGETS[1244431]={}
TB.RECIPE_TRAINER_TARGETS[1244431]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[1244431]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[1244432]={}
TB.RECIPE_TRAINER_TARGETS[1244432]["Angelique Butler - Alterac Mountains"]={{m=1416,x=17.20,y=61.10}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[1244432]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[1244433]={}
TB.RECIPE_TRAINER_TARGETS[1244433]["Angelique Butler - Alterac Mountains"]={{m=1416,x=17.20,y=61.10}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[1244433]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[1244645]={}
TB.RECIPE_TRAINER_TARGETS[1244645]["Apothecary Renferrel - Silverpine Forest"]={{m=1421,x=42.80,y=40.86}}
TB.RECIPE_TRAINER_TARGETS[1244645]["Odd Child - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_TRAINER_TARGETS[1244646]={}
TB.RECIPE_TRAINER_TARGETS[1244646]["Apothecary Renferrel - Silverpine Forest"]={{m=1421,x=42.80,y=40.86}}
TB.RECIPE_TRAINER_TARGETS[1244646]["Odd Child - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_TRAINER_TARGETS[1244647]={}
TB.RECIPE_TRAINER_TARGETS[1244647]["Apothecary Renferrel - Silverpine Forest"]={{m=1421,x=42.80,y=40.86}}
TB.RECIPE_TRAINER_TARGETS[1244647]["Odd Child - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_TRAINER_TARGETS[1244648]={}
TB.RECIPE_TRAINER_TARGETS[1244648]["Apothecary Renferrel - Silverpine Forest"]={{m=1421,x=42.80,y=40.86}}
TB.RECIPE_TRAINER_TARGETS[1244648]["Odd Child - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_TRAINER_TARGETS[1249630]={}
TB.RECIPE_TRAINER_TARGETS[1249630]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Doctor Martin Felben - Undercity"]={{m=1458,x=46.70,y=74.50}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[1249630]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1249631]={}
TB.RECIPE_TRAINER_TARGETS[1249631]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[1249631]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1249632]={}
TB.RECIPE_TRAINER_TARGETS[1249632]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[1249632]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[1249632]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[1249632]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[1249632]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[1249632]["Patricia Egan - Alterac Mountains"]={{m=1416,x=18.54,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[1249632]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1249633]={}
TB.RECIPE_TRAINER_TARGETS[1249633]["Ainethil - Darnassus"]={{m=1457,x=55.10,y=23.90}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Alchemist Mallory - Elwynn Forest"]={{m=1429,x=39.84,y=48.23}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Alchemist Narett - Dustwallow Marsh"]={{m=1445,x=64.00,y=47.70}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Bena Winterhoof - Thunder Bluff"]={{m=1456,x=46.70,y=33.60}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Carolai Anise - Tirisfal Glades"]={{m=1420,x=59.43,y=52.19}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Cyndra Kindwhisper - Teldrassil"]={{m=1438,x=57.64,y=60.80}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Doctor Herbert Halsey - Undercity"]={{m=1458,x=47.80,y=72.80}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Doctor Marsh - Undercity"]={{m=1458,x=51.50,y=74.40}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Doctor Martin Felben - Undercity"]={{m=1458,x=46.70,y=74.50}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Ghak Healtouch - Loch Modan"]={{m=1432,x=37.07,y=49.38}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Jaxin Chong - Stranglethorn Vale"]={{m=1434,x=28.04,y=77.99}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Kray - Thunder Bluff"]={{m=1456,x=46.90,y=34.10}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Kylanna - Ashenvale"]={{m=1440,x=50.90,y=67.10}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Kylanna Windwhisper - Feralas"]={{m=1444,x=32.60,y=43.80}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Lilyssia Nightbreeze - Stormwind City"]={{m=1453,x=55.70,y=86.00}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Linzy Blackbolt - Alterac Mountains"]={{m=1416,x=18.50,y=62.40}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Master Mycologist Shurome - Felwood"]={{m=1448,x=51.40,y=82.00}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Miao'zan - Durotar"]={{m=1411,x=55.50,y=74.00}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Milla Fairancora - Darnassus"]={{m=1457,x=55.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Rogvar - Swamp of Sorrows"]={{m=1435,x=48.40,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Serge Hinott - Hillsbrad Foothills"]={{m=1424,x=61.50,y=19.20}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Sylvanna Forestmoon - Darnassus"]={{m=1457,x=56.20,y=24.50}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Tally Berryfizz - Ironforge"]={{m=1455,x=66.60,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Tel'Athir - Stormwind City"]={{m=1453,x=55.60,y=85.70}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Vosur Brakthel - Ironforge"]={{m=1455,x=66.30,y=55.50}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Whuut - Orgrimmar"]={{m=1454,x=56.10,y=33.00}}
TB.RECIPE_TRAINER_TARGETS[1249633]["Yelmak - Orgrimmar"]={{m=1454,x=56.70,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1249634]={}
TB.RECIPE_TRAINER_TARGETS[1249634]["Buzzek Bracketswing - Tanaris"]={{m=1446,x=52.30,y=27.80}}
TB.RECIPE_TRAINER_TARGETS[1249634]["Kaylaena Springwhisper - Mount Hyjal"]={{m=2482,x=60.20,y=61.40}}
TB.RECIPE_TRAINER_TARGETS[1249634]["Roxxik - Orgrimmar"]={{m=1454,x=76.10,y=25.10}}
TB.RECIPE_TRAINER_TARGETS[1249634]["Springspindle Fizzlegear - Ironforge"]={{m=1455,x=68.20,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1249637]={}
TB.RECIPE_TRAINER_TARGETS[1249637]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Halavuul Cragwind - Zephras Isle"]={{m=2521,x=65.44,y=80.47}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[1249637]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1252229]={}
TB.RECIPE_TRAINER_TARGETS[1252229]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[1252229]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1252229]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252230]={}
TB.RECIPE_TRAINER_TARGETS[1252230]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[1252230]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1252230]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252231]={}
TB.RECIPE_TRAINER_TARGETS[1252231]["Aedi Thriceforged - Zephras Isle"]={{m=2521,x=44.88,y=44.37}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Alphonse Dumas - Riverglades"]={{m=2548,x=64.46,y=82.03}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Basil Frye - Undercity"]={{m=1458,x=60.10,y=29.00}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Dane Lindgren - Stormwind City"]={{m=1453,x=64.00,y=37.20}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Delfrum Flintbeard - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Dwukk - Durotar"]={{m=1411,x=52.10,y=40.70}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Groum Stonebeard - Ironforge"]={{m=1455,x=52.00,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Guillaume Sorouy - Silverpine Forest"]={{m=1421,x=43.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Gur'dok - Riverglades"]={{m=2548,x=60.00,y=46.20}}
TB.RECIPE_TRAINER_TARGETS[1252231]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Smith Argus - Elwynn Forest"]={{m=1429,x=41.70,y=65.60}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Thrag Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Tognus Flintfire - Dun Morogh"]={{m=1426,x=45.30,y=52.00}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1252231]["Ug'thok - Orgrimmar"]={{m=1454,x=80.60,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252305]={}
TB.RECIPE_TRAINER_TARGETS[1252305]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[1252305]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[1252305]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1252306]={}
TB.RECIPE_TRAINER_TARGETS[1252306]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[1252306]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[1252306]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1252307]={}
TB.RECIPE_TRAINER_TARGETS[1252307]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[1252307]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[1252307]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1252308]={}
TB.RECIPE_TRAINER_TARGETS[1252308]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[1252308]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[1252308]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1252309]={}
TB.RECIPE_TRAINER_TARGETS[1252309]["Alard Schmied - Alterac Mountains"]={{m=1416,x=19.80,y=63.40}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Angus Hammerhand - Tirisfal Glades"]={{m=1420,x=21.20,y=45.80}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Bengus Deepforge - Ironforge"]={{m=1455,x=52.30,y=41.50}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Brikk Keencraft - Stranglethorn Vale"]={{m=1434,x=29.00,y=75.50}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Clarise Gnarltree - Duskwood"]={{m=1431,x=74.00,y=48.50}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Daeann Steelwind - Zephras Isle"]={{m=2521,x=65.40,y=80.10}}
TB.RECIPE_TRAINER_TARGETS[1252309]["James Van Brunt - Undercity"]={{m=1458,x=61.10,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Karn Stonehoof - Thunder Bluff"]={{m=1456,x=39.50,y=55.80}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Rotgath Stonebeard - Ironforge"]={{m=1455,x=52.00,y=42.30}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Saru Steelfury - Orgrimmar"]={{m=1454,x=82.20,y=23.00}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Snarl - Orgrimmar"]={{m=1454,x=79.40,y=23.30}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Therum Deepforge - Stormwind City"]={{m=1453,x=63.70,y=37.30}}
TB.RECIPE_TRAINER_TARGETS[1252309]["Traugh - The Barrens"]={{m=1413,x=51.30,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255075]={}
TB.RECIPE_TRAINER_TARGETS[1255075]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255075]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255076]={}
TB.RECIPE_TRAINER_TARGETS[1255076]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255076]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255077]={}
TB.RECIPE_TRAINER_TARGETS[1255077]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255077]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255078]={}
TB.RECIPE_TRAINER_TARGETS[1255078]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255078]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255079]={}
TB.RECIPE_TRAINER_TARGETS[1255079]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Emerii Tallgust - Zephras Isle"]={{m=2521,x=63.80,y=80.70}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Hahrana Ironhide - Feralas"]={{m=1444,x=74.40,y=43.10}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Narv Hidecrafter - Desolace"]={{m=1443,x=55.30,y=56.20}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255079]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255080]={}
TB.RECIPE_TRAINER_TARGETS[1255080]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255080]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255081]={}
TB.RECIPE_TRAINER_TARGETS[1255081]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255081]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255143]={}
TB.RECIPE_TRAINER_TARGETS[1255143]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255143]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[1255144]={}
TB.RECIPE_TRAINER_TARGETS[1255144]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255144]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[1255145]={}
TB.RECIPE_TRAINER_TARGETS[1255145]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255145]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[1255146]={}
TB.RECIPE_TRAINER_TARGETS[1255146]["Aayndia Floralwind - Ashenvale"]={{m=1440,x=35.90,y=52.10}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Adele Fielder - Elwynn Forest"]={{m=1429,x=46.30,y=62.10}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Arthur Moore - Undercity"]={{m=1458,x=70.30,y=57.80}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Brawn - Stranglethorn Vale"]={{m=1434,x=31.70,y=28.90}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Chaw Stronghide - Mulgore"]={{m=1412,x=45.00,y=61.50}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Dan Golthas - Undercity"]={{m=1458,x=70.50,y=58.70}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Darianna - Darnassus"]={{m=1457,x=64.50,y=21.00}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Drakk Stonehand - The Hinterlands"]={{m=1425,x=13.40,y=43.40}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Faldron - Darnassus"]={{m=1457,x=64.40,y=21.80}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Fimble Finespindle - Ironforge"]={{m=1455,x=39.80,y=33.50}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Gretta Finespindle - Ironforge"]={{m=1455,x=39.20,y=33.40}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Indari Sunseam - Zephras Isle"]={{m=2521,x=44.68,y=44.52}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Kamari - Orgrimmar"]={{m=1454,x=63.30,y=44.60}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Karolek - Orgrimmar"]={{m=1454,x=62.80,y=44.40}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Krulmoo Fullmoon - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Mak - Thunder Bluff"]={{m=1456,x=42.30,y=43.20}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Nadyia Maneweaver - Teldrassil"]={{m=1438,x=41.88,y=49.44}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Randal Worth - Stormwind City"]={{m=1453,x=72.20,y=62.70}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Shelene Rhobart - Tirisfal Glades"]={{m=1420,x=65.40,y=60.10}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Simon Tanner - Stormwind City"]={{m=1453,x=71.90,y=62.80}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Tarn - Thunder Bluff"]={{m=1456,x=42.10,y=42.60}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Telonis - Darnassus"]={{m=1457,x=64.20,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Una - Thunder Bluff"]={{m=1456,x=41.80,y=42.80}}
TB.RECIPE_TRAINER_TARGETS[1255146]["Waldor - The Barrens"]={{m=1413,x=45.97,y=35.85}}
TB.RECIPE_TRAINER_TARGETS[1257368]={}
TB.RECIPE_TRAINER_TARGETS[1257368]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1257368]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[1257369]={}
TB.RECIPE_TRAINER_TARGETS[1257369]["Bowen Brisboise - Tirisfal Glades"]={{m=1420,x=52.59,y=55.52}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Kil'hala - The Barrens"]={{m=1413,x=52.20,y=31.70}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Lawrence Schneider - Stormwind City"]={{m=1453,x=53.50,y=81.60}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Snang - Orgrimmar"]={{m=1454,x=63.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Vhan - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1257369]["Victor Ward - Undercity"]={{m=1458,x=70.40,y=29.70}}
TB.RECIPE_TRAINER_TARGETS[1257426]={}
TB.RECIPE_TRAINER_TARGETS[1257426]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1257426]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1257427]={}
TB.RECIPE_TRAINER_TARGETS[1257427]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1257427]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1257428]={}
TB.RECIPE_TRAINER_TARGETS[1257428]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1257428]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1257429]={}
TB.RECIPE_TRAINER_TARGETS[1257429]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1257429]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1257430]={}
TB.RECIPE_TRAINER_TARGETS[1257430]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1257430]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1257431]={}
TB.RECIPE_TRAINER_TARGETS[1257431]["Charles Worth - Alterac Mountains"]={{m=1416,x=17.70,y=60.30}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Georgio Bolero - Stormwind City"]={{m=1453,x=53.30,y=81.40}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Grarnik Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.70,y=76.80}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Jormund Stonebrow - Ironforge"]={{m=1455,x=43.40,y=28.70}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Josef Gregorian - Undercity"]={{m=1458,x=70.40,y=30.30}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Magar - Orgrimmar"]={{m=1454,x=63.40,y=50.30}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Mahani - The Barrens"]={{m=1413,x=44.90,y=59.40}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Me'lynn - Darnassus"]={{m=1457,x=63.60,y=22.40}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Rhiannon Davis - Undercity"]={{m=1458,x=70.20,y=30.20}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Sellandus - Stormwind City"]={{m=1453,x=52.20,y=83.30}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1257431]["Tepa - Thunder Bluff"]={{m=1456,x=44.10,y=45.10}}
TB.RECIPE_TRAINER_TARGETS[1259342]={}
TB.RECIPE_TRAINER_TARGETS[1259342]["Angelique Butler - Alterac Mountains"]={{m=1416,x=17.20,y=61.10}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[1259342]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[1259347]={}
TB.RECIPE_TRAINER_TARGETS[1259347]["Angelique Butler - Alterac Mountains"]={{m=1416,x=17.20,y=61.10}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Arnok - Orgrimmar"]={{m=1454,x=34.30,y=84.50}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Byancie - Teldrassil"]={{m=1438,x=55.30,y=56.80}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Dannelor - Darnassus"]={{m=1457,x=51.60,y=12.30}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Fremal Doohickey - Wetlands"]={{m=1437,x=10.80,y=61.30}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Mary Edras - Undercity"]={{m=1458,x=73.50,y=55.70}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Melasa Fairmend - Zephras Isle"]={{m=2521,x=63.20,y=72.60}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Michelle Belle - Elwynn Forest"]={{m=1429,x=43.40,y=65.70}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Naleeia Tattermend - Zephras Isle"]={{m=2521,x=43.10,y=46.30}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Nissa Firestone - Ironforge"]={{m=1455,x=54.80,y=58.50}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Nurse Neela - Tirisfal Glades"]={{m=1420,x=61.80,y=52.70}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Pand Stonebinder - Thunder Bluff"]={{m=1456,x=29.50,y=21.60}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Rawrk - Durotar"]={{m=1411,x=54.10,y=41.90}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Shaina Fuller - Stormwind City"]={{m=1453,x=52.90,y=44.90}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Thamner Pol - Dun Morogh"]={{m=1426,x=47.20,y=52.50}}
TB.RECIPE_TRAINER_TARGETS[1259347]["Vira Younghoof - Mulgore"]={{m=1412,x=46.00,y=63.90}}
TB.RECIPE_TRAINER_TARGETS[1263425]={}
TB.RECIPE_TRAINER_TARGETS[1263425]["Eldrin - Elwynn Forest"]={{m=1429,x=79.22,y=69.03}}
TB.RECIPE_TRAINER_TARGETS[1263425]["Grondal Moonbreeze - Darkshore"]={{m=1439,x=38.20,y=40.50}}
TB.RECIPE_TRAINER_TARGETS[1263425]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_TRAINER_TARGETS[1263425]["Trianna - Darnassus"]={{m=1457,x=63.80,y=21.50}}
TB.RECIPE_TRAINER_TARGETS[1263425]["Uthrar Threx - Ironforge"]={{m=1455,x=43.60,y=27.90}}
TB.RECIPE_TRAINER_TARGETS[1306126]={}
TB.RECIPE_TRAINER_TARGETS[1306126]["Brek Stonehoof - Thunder Bluff"]={{m=1456,x=34.70,y=57.70}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Brock Stoneseeker - Loch Modan"]={{m=1432,x=37.10,y=47.90}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Brom Killian - Undercity"]={{m=1458,x=56.10,y=37.00}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Dank Drizzlecut - Dun Morogh"]={{m=1426,x=69.30,y=55.40}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Gelman Stonehand - Stormwind City"]={{m=1453,x=59.00,y=37.70}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Geofram Bouldertoe - Ironforge"]={{m=1455,x=50.30,y=26.00}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Grungle - Riverglades"]={{m=2548,x=77.74,y=51.93}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Halavuul Cragwind - Zephras Isle"]={{m=2521,x=65.44,y=80.47}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Johan Focht - Silverpine Forest"]={{m=1421,x=43.40,y=40.60}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Krunn - Durotar"]={{m=1411,x=51.90,y=40.90}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Kurdram Stonehammer - Darkshore"]={{m=1439,x=38.20,y=41.00}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Makaru - Orgrimmar"]={{m=1454,x=73.10,y=26.60}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Matt Johnson - Duskwood"]={{m=1431,x=74.00,y=49.70}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Messana Crestwind - Zephras Isle"]={{m=2521,x=44.77,y=44.56}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Pikkle - Tanaris"]={{m=1446,x=51.10,y=28.00}}
TB.RECIPE_TRAINER_TARGETS[1306126]["Yarr Hammerstone - Dun Morogh"]={{m=1426,x=50.00,y=50.30}}

----------------------------------------------------------------------
-- Legal notices and data attribution:
-- Data: ForeverDB.net (https://foreverdb.net), build 1.60.1.71346. Reuse requires this credit: see NOTICE.txt (GPL-3.0 section 7(b)).
-- ForeverDB/CMaNGOS facts are GPL-3.0 with the attribution term reproduced in NOTICE.txt.
-- Data from ForeverDB.net (https://foreverdb.net). This file is distributed under GPL-3.0 with that attribution.
-- Trainer spell lists are modified/reduced from ItemTree_Data EraSources.lua, derived from CMaNGOS classic-db (GPL-3.0).
-- CMaNGOS notice: World of Warcraft content and materials are trademarks and copyrights of Blizzard or its licensors.
-- CMaNGOS is not affiliated with Blizzard or its licensors. ItemTree corresponding source: https://github.com/Rockjaw-Bonesnapper-Co/itemtree-era-sources
-- Audited teacher facts: PlayerSources, SeedTrainers, ProfessionMaster skill-sources and ForeverDB trainer counts.
-- Zone names, NPC fallback facts and learn-quest trainers: QuestieDB (GPL-3.0, https://github.com/Questie/Questie).
-- Quest, special-NPC and object teachers (TEACHERS, RECIPE_ORIGINS): CMaNGOS classic-db (GPL-3.0, https://github.com/cmangos/classic-db)
-- quest_template, dbscripts_on_gossip, npc_trainer, creature_template_spells; Discolored potion teachers: OneForAll
-- Data/ProfessionFees.lua special teach groups (GPL-3.0). Trainer costs (RECIPE_TRAINER_FEES): ForeverDB Recipes.lua tc,
-- also where it corrects a Data/TrainerFees.lua copy error. Full-roster trainer names: ForeverDB NPCs.lua profTrainers + Recipes.lua tn.
-- Learn ranks (RECIPE_RANKS): OneForAll Data/Professions/*.lua and Data/Smelting.lua req (GPL-3.0-or-later); ForeverDB Camp.lua kit skills.
----------------------------------------------------------------------
