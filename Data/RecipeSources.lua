----------------------------------------------------------------------
-- Toolbox - Recipe acquisition catalogue.
-- [item ID] = { v={A={vendor-zone},H={...}}, q={A={quest-zone},H={...}}, d={drop-zone}, i={boss-trash-instance} }.
-- RECIPE_SOURCE_TARGETS[item][display line] = { {m=uiMap,x=percent,y=percent}, ... }.
-- CURRENCY_ITEMS[item] = true: every vendor of the teaching item asks tokens/currency, never gold.
-- CLOSED_INSTANCES[instance] = true: a raid that is not open on Forever yet (its lines read "(raid not open)").
----------------------------------------------------------------------
local TB = Toolbox

TB.RECIPE_SOURCES = {
    [728]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Westfall Stew - Westfall"},H={}}},
    [2406]={d={"World Drop"}},
    [2407]={d={"World Drop"}},
    [2408]={d={"World Drop"}},
    [2409]={d={"World Drop"},i={"Trash Loot - Wailing Caverns"}},
    [2553]={d={"World Drop"},i={"Searing Blade Cultist - Ragefire Chasm","Skum - Wailing Caverns","Sneed - The Deadmines"}},
    [2555]={d={"World Drop"}},
    [2598]={d={"Alliance Chest - Hillsbrad Foothills","Alliance Chest - Silverpine Forest","Alliance Strongbox - Location unknown","Battered Chest - Redridge Mountains","Battered Chest - Westfall","Solid Chest - Wetlands","Tattered Chest - Location unknown"}},
    [2601]={d={"World Drop"},i={"Deviate Venomwing - Wailing Caverns","Hamhock - The Stockade"}},
    [2697]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Goretusk Liver Pie - Westfall"},H={}}},
    [2698]={v={A={"Kendor Kabonka - Stormwind City"},H={}},d={"World Drop"}},
    [2699]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Redridge Goulash - Redridge Mountains"},H={}}},
    [2700]={v={A={"Kendor Kabonka - Stormwind City"},H={}},d={"World Drop"}},
    [2701]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Seasoned Wolf Kabobs - Duskwood"},H={}}},
    [2881]={d={"World Drop"},i={"Jergosh the Invoker - Ragefire Chasm"}},
    [2882]={d={"World Drop"},i={"Evolving Ectoplasm - Wailing Caverns","Razorclaw the Butcher - Shadowfang Keep"}},
    [2883]={d={"World Drop"},i={"Commander Springvale - Shadowfang Keep","Defias Pirate - The Deadmines","Druid of the Fang - Wailing Caverns"}},
    [2889]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Beer Basted Boar Ribs - Dun Morogh"},H={}}},
    [3393]={d={"World Drop"},i={"Trash Loot - Ruins of Lordaeron"}},
    [3394]={d={"World Drop"}},
    [3395]={d={"World Drop"}},
    [3396]={d={"World Drop"}},
    [3608]={d={"World Drop"},i={"Aku'mai Snapjaw - Blackfathom Deeps","Targorr the Dread - The Stockade"}},
    [3609]={q={A={"Supplying the Front - Ironforge"},H={}},d={"World Drop"}},
    [3610]={d={"World Drop"},i={"Trash Loot - The Hall of Thanes"}},
    [3611]={d={"World Drop"},i={"Deep Pool Threshfin - Blackfathom Deeps","Kam Deepfury - The Stockade","Verdan the Everliving - Wailing Caverns"}},
    [3612]={d={"World Drop"}},
    [3678]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Crocolisk Hunting - Loch Modan"},H={}}},
    [3679]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Thelsamar Blood Sausages - Loch Modan"},H={}}},
    [3680]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Selling Fish - Redridge Mountains"},H={}}},
    [3681]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Apprentice's Duties - Wetlands"},H={}}},
    [3682]={v={A={"Kendor Kabonka - Stormwind City"},H={"Keena - Arathi Highlands","Nerrist - Stranglethorn Vale"}},q={A={"Ormer's Revenge - Wetlands"},H={}}},
    [3683]={v={A={"Kendor Kabonka - Stormwind City"},H={}},q={A={"Dusky Crab Cakes - Duskwood"},H={}}},
    [3734]={v={A={"Super-Seller 680 - Desolace","Ulthaan - Ashenvale"},H={"Super-Seller 680 - Desolace"}},q={A={},H={"The Rescue - Hillsbrad Foothills"}}},
    [3735]={v={A={"Vendor-Tron 1000 - Desolace"},H={"Vendor-Tron 1000 - Desolace","Zargh - The Barrens"}},q={A={},H={"Elixir of Pain - Hillsbrad Foothills"}}},
    [3736]={q={A={"Costly Menace - Hillsbrad Foothills"},H={}}},
    [3737]={q={A={"Soothing Turtle Bisque - Hillsbrad Foothills"},H={"Soothing Turtle Bisque - Hillsbrad Foothills"}}},
    [3830]={d={"World Drop"}},
    [3831]={d={"World Drop"}},
    [3832]={d={"World Drop"},i={"Trash Loot - Scarlet Monastery"}},
    [3866]={d={"World Drop"},i={"Trash Loot - Shadowfang Keep"}},
    [3867]={d={"World Drop"},i={"Trash Loot - Excavation Site: Wetlands"}},
    [3868]={d={"World Drop"}},
    [3869]={d={"World Drop"},i={"Ward Guardian - Razorfen Kraul"}},
    [3870]={d={"World Drop"},i={"Aggem Thorncurse - Razorfen Kraul"}},
    [3871]={d={"World Drop"}},
    [3872]={d={"World Drop"},i={"Haunted Servitor - Shadowfang Keep"}},
    [3873]={d={"World Drop"},i={"Interrogator Vishas - Scarlet Monastery"}},
    [3874]={d={"World Drop"},i={"Archaedas - Uldaman"}},
    [3875]={d={"World Drop"}},
    [4292]={d={"World Drop"}},
    [4293]={d={"World Drop"},i={"Bleak Worg - Shadowfang Keep","Defias Pirate - The Deadmines"}},
    [4294]={d={"World Drop"},i={"Mr. Smite - The Deadmines","Trash Loot - Ruins of Lordaeron"}},
    [4296]={d={"World Drop"},i={"Blackfathom Myrmidon - Blackfathom Deeps","Trash Loot - Razorfen Kraul"}},
    [4297]={d={"World Drop"},i={"Commander Springvale - Shadowfang Keep","Cookie - The Deadmines","Ghamoo-ra - Blackfathom Deeps"}},
    [4298]={d={"World Drop"}},
    [4299]={d={"World Drop"},i={"Relic Guardian - Excavation Site: Wetlands","Trash Loot - Scarlet Monastery"}},
    [4300]={d={"World Drop"},i={"Peacekeeper Security Suit - Gnomeregan","Tuten'kash - Razorfen Downs"}},
    [4301]={d={"World Drop"}},
    [4345]={d={"World Drop"},i={"Deviate Viper - Wailing Caverns","Rhahk'Zor - The Deadmines","Searing Blade Enforcer - Ragefire Chasm"}},
    [4346]={d={"World Drop"},i={"Jergosh the Invoker - Ragefire Chasm","Lord Cobrahn - Wailing Caverns"}},
    [4347]={d={"World Drop"},i={"Bjork - Ruins of Lordaeron","Mr. Smite - The Deadmines","Sneed - The Deadmines"}},
    [4348]={d={"World Drop"},i={"Trash Loot - Shadowfang Keep"}},
    [4349]={d={"World Drop"},i={"Murkshallow Snapclaw - Blackfathom Deeps","Shadowfang Moonwalker - Shadowfang Keep","Trash Loot - Ruins of Lordaeron"}},
    [4350]={d={"World Drop"},i={"Defias Prisoner - The Stockade","Razorfen Warden - Razorfen Kraul"}},
    [4351]={d={"World Drop"}},
    [4352]={d={"World Drop"},i={"Gelihast - Blackfathom Deeps","Leprous Assistant - Gnomeregan"}},
    [4353]={d={"World Drop"}},
    [4354]={d={"World Drop"},i={"Twilight Shadowmage - Blackfathom Deeps"}},
    [4355]={v={A={"Micha Yance - Hillsbrad Foothills"},H={"Ghok'kah - Dustwallow Marsh"}},d={"Shadowforge Surveyor - Badlands"}},
    [4356]={d={"World Drop"}},
    [4408]={d={"Alliance Chest - Hillsbrad Foothills","Alliance Chest - Silverpine Forest","Alliance Strongbox - Location unknown","Battered Chest - Redridge Mountains","Battered Chest - Westfall","Large Battered Chest - Wailing Caverns","Solid Chest - Wetlands","Tattered Chest - Location unknown"},i={"Viktor the Vile - Ruins of Lordaeron"}},
    [4409]={d={"World Drop"},i={"Evolving Ectoplasm - Wailing Caverns"}},
    [4410]={d={"World Drop"},i={"Lady Anacondra - Wailing Caverns","Mekgineer Thermaplugg - Gnomeregan","Searing Blade Enforcer - Ragefire Chasm","Undead Dynamiter - Shadowfang Keep"}},
    [4411]={d={"Mekgineer Thermaplugg - Gnomeregan"},i={"Mekgineer Thermaplugg - Gnomeregan"}},
    [4412]={d={"World Drop"},i={"Captain Greenskin - The Deadmines"}},
    [4413]={d={"Mekgineer Thermaplugg - Gnomeregan"},i={"Mekgineer Thermaplugg - Gnomeregan"}},
    [4414]={d={"World Drop"},i={"Mekgineer Thermaplugg - Gnomeregan"}},
    [4415]={d={"World Drop"},i={"Mekgineer Thermaplugg - Gnomeregan"}},
    [4416]={d={"World Drop"},i={"Archaedas - Uldaman","Trash Loot - Razorfen Downs"}},
    [4417]={d={"World Drop"}},
    [4597]={q={A={"My First Real Potion - Westfall"},H={"Wild Eyes - Silverpine Forest","Wild Hearts - Silverpine Forest"}}},
    [4609]={v={A={"Narj Deepslice - Arathi Highlands","Super-Seller 680 - Desolace"},H={"Super-Seller 680 - Desolace"}},q={A={"Barbecued Buzzard Wings - Badlands"},H={"Barbecued Buzzard Wings - Badlands"}}},
    [4624]={q={A={"Liquid Stone - Badlands"},H={"Liquid Stone - Badlands"}}},
    [5083]={q={A={},H={"Kodo Hide Bag - Thunder Bluff"}}},
    [5482]={q={A={"Recipe of the Kaldorei - Teldrassil"},H={}}},
    [5483]={v={A={},H={"Grimtak - Durotar","Naluk - Riverglades"}}},
    [5484]={v={A={},H={"Wunna Darkmane - Mulgore"}}},
    [5485]={v={A={"Laird - Darkshore"},H={}}},
    [5486]={v={A={},H={"Tari'qa - The Barrens"}},q={A={"Easy Strider Living - Darkshore"},H={}}},
    [5487]={q={A={},H={"Dig Rat Stew - The Barrens"}}},
    [5488]={v={A={},H={"Tari'qa - The Barrens"}}},
    [5489]={v={A={"Ulthaan - Ashenvale","Vendor-Tron 1000 - Desolace"},H={"Vendor-Tron 1000 - Desolace"}}},
    [5528]={v={A={"Heldan Galesong - Darkshore","Kriggon Talsone - Westfall"},H={}}},
    [5543]={d={"World Drop"},i={"Commander Springvale - Shadowfang Keep","Evolving Ectoplasm - Wailing Caverns","Fallenroot Hellcaller - Blackfathom Deeps","Goblin Craftsman - The Deadmines","Odo the Blindwatcher - Shadowfang Keep"}},
    [5578]={d={"World Drop"},i={"Rhahk'Zor - The Deadmines","Trash Loot - Shadowfang Keep"}},
    [5640]={v={A={"Defias Profiteer - Westfall","Ranik - The Barrens","Xandar Goodbeard - Loch Modan"},H={"Defias Profiteer - Westfall","Hagrus - Orgrimmar","Ranik - The Barrens"}}},
    [5642]={v={A={"Soolie Berryfizz - Ironforge","Ulthir - Darnassus","Vendor-Tron 1000 - Desolace"},H={"Kor'geld - Orgrimmar","Vendor-Tron 1000 - Desolace"}}},
    [5643]={v={A={"Ulthir - Darnassus","Vendor-Tron 1000 - Desolace"},H={"Hagrus - Orgrimmar","Vendor-Tron 1000 - Desolace"}}},
    [5771]={v={A={"Gina MacGregor - Westfall","Valdaron - Darkshore"},H={"Andrew Hilbert - Silverpine Forest","Mahu - Thunder Bluff"}},d={"Defias Looter - Westfall","Moonrage Tailor - Silverpine Forest","Pyrewood Tailor - Silverpine Forest"}},
    [5772]={v={A={"Amy Davenport - Redridge Mountains","Jennabink Powerseam - Wetlands","Kiknikle - The Barrens","Rann Flamespinner - Loch Modan","Valdaron - Darkshore","Zixil - Hillsbrad Foothills"},H={"Borya - Orgrimmar","Kiknikle - The Barrens","Mahu - Thunder Bluff","Millie Gregorian - Undercity","Wrahk - The Barrens","Yonada - The Barrens","Zixil - Hillsbrad Foothills"}},d={"Defias Renegade Mage - Westfall","Hillsbrad Tailor - Hillsbrad Foothills"}},
    [5773]={d={"Dark Strand Voidcaller - Darkshore","Defias Enchanter - Duskwood","Grimtotem Geomancer - Thousand Needles"}},
    [5774]={d={"World Drop"},i={"Trash Loot - Scarlet Monastery"}},
    [5775]={d={"Shadowy Assassin - Hillsbrad Foothills","Syndicate Spy - Alterac Mountains","Theramore Infiltrator - Dustwallow Marsh"}},
    [5786]={v={A={"Gina MacGregor - Westfall","Mavralyn - Darkshore"},H={"Andrew Hilbert - Silverpine Forest"}},d={"Defias Squallshaper - The Deadmines","Theramore Marine - The Barrens"},i={"Defias Squallshaper - The Deadmines"}},
    [5787]={v={A={"Gina MacGregor - Westfall","Mavralyn - Darkshore"},H={"Andrew Hilbert - Silverpine Forest"}},d={"Defias Pirate - The Deadmines","Theramore Preserver - The Barrens"},i={"Captain Greenskin - The Deadmines"}},
    [5788]={v={A={"Blixrez Goodstitch - Stranglethorn Vale","Micha Yance - Hillsbrad Foothills"},H={"Blixrez Goodstitch - Stranglethorn Vale","Christoph Jeffcoat - Hillsbrad Foothills"}},d={"Captain Halyndor - Wetlands","Kurzen Commando - Stranglethorn Vale"}},
    [5789]={v={A={"Blixrez Goodstitch - Stranglethorn Vale","Helenia Olden - Dustwallow Marsh"},H={"Blixrez Goodstitch - Stranglethorn Vale"}},d={"Blackwater Deckhand - Arathi Highlands","Bloodsail Raider - Stranglethorn Vale"}},
    [5972]={d={"World Drop"},i={"Deviate Shambler - Wailing Caverns","Undead Excavator - Ruins of Lordaeron"}},
    [5973]={v={A={"Hammon Karwn - Arathi Highlands","Lardan - Ashenvale","Vendor-Tron 1000 - Desolace"},H={"Jandia - Thousand Needles","Keena - Arathi Highlands","Vendor-Tron 1000 - Desolace"}}},
    [5974]={d={"World Drop"},i={"Houndmaster Loksey - Scarlet Monastery"}},
    [6039]={v={A={"Kelsey Yance - Stranglethorn Vale"},H={"Kelsey Yance - Stranglethorn Vale"}}},
    [6044]={d={"World Drop"},i={"Bazil Thredd - The Stockade","Blackfathom Myrmidon - Blackfathom Deeps","Edwin VanCleef - The Deadmines","Fel Ancient - City of Dalaran"}},
    [6045]={d={"World Drop"}},
    [6046]={d={"World Drop"}},
    [6047]={v={A={"Krinkle Goodsteel - Tanaris"},H={"Krinkle Goodsteel - Tanaris"}}},
    [6053]={v={A={"Kzixx - Duskwood","Xandar Goodbeard - Loch Modan"},H={"Hula'mahi - The Barrens","Kzixx - Duskwood"}}},
    [6054]={v={A={"Harklan Moongrove - Ashenvale"},H={"Christoph Jeffcoat - Hillsbrad Foothills"}}},
    [6055]={v={A={"Nandar Branson - Hillsbrad Foothills"},H={"Jeeda - Stonetalon Mountains"}}},
    [6056]={v={A={"Drovnar Strongbrew - Arathi Highlands","Glyx Brewright - Stranglethorn Vale"},H={"Glyx Brewright - Stranglethorn Vale"}}},
    [6057]={v={A={"Alchemist Pestlezugg - Tanaris","Glyx Brewright - Stranglethorn Vale","Logannas - Feralas"},H={"Alchemist Pestlezugg - Tanaris","Bronk - Feralas","Glyx Brewright - Stranglethorn Vale"}}},
    [6068]={v={A={"Bliztik - Duskwood","Vendor-Tron 1000 - Desolace"},H={"Bliztik - Duskwood","Montarr - Thousand Needles","Vendor-Tron 1000 - Desolace"}}},
    [6211]={d={"World Drop"},i={"Deviate Guardian - Wailing Caverns","Razorfen Groundshaker - Razorfen Kraul"}},
    [6270]={v={A={"Tharynn Bouden - Elwynn Forest","Valdaron - Darkshore"},H={"Borya - Orgrimmar","Constance Brisboise - Tirisfal Glades","Wrahk - The Barrens"}}},
    [6271]={d={"World Drop"}},
    [6272]={v={A={"Drake Lindgren - Elwynn Forest","Elynna - Darnassus","Ranik - The Barrens"},H={"Andrew Hilbert - Silverpine Forest","Ranik - The Barrens","Wrahk - The Barrens"}}},
    [6274]={v={A={"Alexandra Bolero - Stormwind City","Gina MacGregor - Westfall"},H={"Borya - Orgrimmar","Mallen Swain - Hillsbrad Foothills","Yonada - The Barrens"}}},
    [6275]={v={A={"Elynna - Darnassus","Jennabink Powerseam - Wetlands","Ranik - The Barrens","Rann Flamespinner - Loch Modan","Sheri Zipstitch - Duskwood"},H={"Millie Gregorian - Undercity","Ranik - The Barrens"}}},
    [6325]={v={A={"Catherine Leland - Stormwind City","Gretta Ganter - Dun Morogh","Khara Deepwater - Loch Modan","Nyalah Brightfire - Zephras Isle","Nyoma - Teldrassil","Tharynn Bouden - Elwynn Forest"},H={"Harn Longcast - Mulgore","Lizbeth Cromwell - Undercity","Martine Tramblay - Tirisfal Glades","Nyalah Brightfire - Zephras Isle","Sewa Mistrunner - Thunder Bluff"}}},
    [6326]={v={A={"Kriggon Talsone - Westfall","Nessa Shadowsong - Teldrassil","Nyalah Brightfire - Zephras Isle","Tansy Puddlefizz - Ironforge"},H={"Martine Tramblay - Tirisfal Glades","Nyalah Brightfire - Zephras Isle","Zansoa - Durotar"}}},
    [6328]={v={A={"Khara Deepwater - Loch Modan","Nyalah Brightfire - Zephras Isle","Nyoma - Teldrassil","Tansy Puddlefizz - Ironforge","Tharynn Bouden - Elwynn Forest"},H={"Harn Longcast - Mulgore","Killian Sanatha - Silverpine Forest","Lizbeth Cromwell - Undercity","Naal Mistrunner - Thunder Bluff","Nyalah Brightfire - Zephras Isle"}}},
    [6329]={v={A={"Khara Deepwater - Loch Modan"},H={}}},
    [6330]={v={A={"Catherine Leland - Stormwind City","Gritta Chumwater - Riverglades","Kilxx - The Barrens","Lindea Rabonne - Hillsbrad Foothills"},H={"Derak Nightfall - Hillsbrad Foothills","Gritta Chumwater - Riverglades","Kilxx - The Barrens","Naal Mistrunner - Thunder Bluff","Ronald Burch - Undercity","Sewa Mistrunner - Thunder Bluff"}}},
    [6342]={v={A={"Crate of Enchanting Supplies - Redridge Mountains","Eaysaa Brightgust - Zephras Isle","Jessara Cordell - Stormwind City","Kania - Silithus","Nasalanna Windsinger - Zephras Isle","Tilli Thistlefuzz - Ironforge","Vaean - Darnassus"},H={"Crate of Enchanting Supplies - The Barrens","Eaysaa Brightgust - Zephras Isle","Kania - Silithus","Kithas - Orgrimmar","Leo Sarn - Silverpine Forest","Lilly - Silverpine Forest","Nasalanna Windsinger - Zephras Isle","Nata Dawnstrider - Thunder Bluff","Thaddeus Webb - Undercity","Vance Undergloom - Tirisfal Glades"}},d={"World Drop"}},
    [6344]={d={"World Drop"}},
    [6346]={v={A={},H={"Kithas - Orgrimmar","Lilly - Silverpine Forest"}},d={"Wrathtail Sea Witch - Ashenvale"}},
    [6347]={d={"World Drop"},i={"Gilnid - The Deadmines","Infurnus - The Hall of Thanes","Ragefire Shaman - Ragefire Chasm","Rethilgore - Shadowfang Keep","Trash Loot - Ruins of Lordaeron"}},
    [6348]={d={"World Drop"},i={"Gilnid - The Deadmines","Ragefire Trogg - Ragefire Chasm"}},
    [6349]={v={A={"Tilli Thistlefuzz - Ironforge"},H={"Kithas - Orgrimmar","Leo Sarn - Silverpine Forest","Nata Dawnstrider - Thunder Bluff"}}},
    [6368]={v={A={"Catherine Leland - Stormwind City","Gritta Chumwater - Riverglades","Heldan Galesong - Darkshore","Kilxx - The Barrens","Kriggon Talsone - Westfall","Nessa Shadowsong - Teldrassil","Stuart Fleming - Wetlands"},H={"Gritta Chumwater - Riverglades","Killian Sanatha - Silverpine Forest","Kilxx - The Barrens","Ronald Burch - Undercity","Shankys - Orgrimmar","Zansoa - Durotar"}}},
    [6369]={v={A={"Heldan Galesong - Darkshore","Kelsey Yance - Stranglethorn Vale","Lindea Rabonne - Hillsbrad Foothills","Stuart Fleming - Wetlands","Tansy Puddlefizz - Ironforge"},H={"Kelsey Yance - Stranglethorn Vale","Lizbeth Cromwell - Undercity","Shankys - Orgrimmar","Wik'Tar - Ashenvale","Wulan - Desolace"}}},
    [6375]={d={"World Drop"},i={"Defias Squallshaper - The Deadmines","Trash Loot - Ruins of Lordaeron"}},
    [6377]={v={A={"Zixil - Hillsbrad Foothills"},H={"Nata Dawnstrider - Thunder Bluff","Zixil - Hillsbrad Foothills"}}},
    [6390]={d={"World Drop"},i={"Lord Pythas - Wailing Caverns"}},
    [6391]={d={"World Drop"}},
    [6401]={v={A={"Sheri Zipstitch - Duskwood","Super-Seller 680 - Desolace"},H={"Mallen Swain - Hillsbrad Foothills","Super-Seller 680 - Desolace"}}},
    [6454]={d={"World Drop"},i={"Bazil Thredd - The Stockade"}},
    [6474]={v={A={"Kalldan Felmoon - The Barrens"},H={"Kalldan Felmoon - The Barrens"}}},
    [6475]={v={A={"Kalldan Felmoon - The Barrens"},H={"Kalldan Felmoon - The Barrens"}}},
    [6476]={q={A={"Deviate Eradication - Wailing Caverns"},H={"Deviate Eradication - Wailing Caverns"}}},
    [6661]={d={"World Drop"}},
    [6663]={d={"World Drop"}},
    [6672]={q={A={"Flash Bomb Recipe - Badlands"},H={"Flash Bomb Recipe - Badlands"}},d={"Mekgineer Thermaplugg - Gnomeregan"}},
    [6710]={q={A={"Moonglow Vest - Darnassus"},H={}}},
    [6716]={d={"World Drop"},i={"Defias Pirate - The Deadmines","Searing Blade Enforcer - Ragefire Chasm","The Abandoned - Ruins of Lordaeron"}},
    [6735]={q={A={"Gearing Redridge - Ironforge"},H={}}},
    [6892]={v={A={"Drac Roughcut - Loch Modan"},H={"Andrew Hilbert - Silverpine Forest"}}},
    [7084]={d={"World Drop"}},
    [7085]={d={"World Drop"},i={"Gelihast - Blackfathom Deeps"}},
    [7086]={d={"World Drop"},i={"Archaedas - Uldaman"}},
    [7087]={v={A={"Norvin Alderman - Alterac Mountains","Super-Seller 680 - Desolace","Xizk Goodstitch - Stranglethorn Vale"},H={"Super-Seller 680 - Desolace","Xizk Goodstitch - Stranglethorn Vale"}}},
    [7088]={v={A={"Stitch Pinwizzle - Riverglades","Vizzklick - Tanaris"},H={"Stitch Pinwizzle - Riverglades","Vizzklick - Tanaris"}}},
    [7089]={v={A={"Brienna Starglow - Feralas","Norvin Alderman - Alterac Mountains"},H={"Jun'ha - Arathi Highlands"}}},
    [7090]={d={"World Drop"},i={"Fallenroot Shadowstalker - Blackfathom Deeps"}},
    [7091]={d={"World Drop"},i={"Defias Strip Miner - The Deadmines"}},
    [7092]={d={"World Drop"},i={"Fenrus the Devourer - Shadowfang Keep","Razorfen Warrior - Razorfen Kraul"}},
    [7114]={v={A={"Wenna Silkbeard - Wetlands"},H={"Kireena - Desolace"}}},
    [7192]={d={"Mekgineer Thermaplugg - Gnomeregan"}},
    [7288]={d={"World Drop"},i={"Skum - Wailing Caverns"}},
    [7289]={v={A={"Clyde Ranthal - Redridge Mountains"},H={}},d={"Redridge Mongrel - Redridge Mountains"}},
    [7290]={v={A={"Wenna Silkbeard - Wetlands"},H={}},d={"Dragonmaw Scout - Wetlands"}},
    [7360]={d={"World Drop"},i={"Slavering Worg - Shadowfang Keep"}},
    [7361]={v={A={"Harlown Darkweave - Ashenvale"},H={}},d={"Shadethicket Raincaller - Ashenvale"}},
    [7362]={v={A={"Zixil - Hillsbrad Foothills"},H={"Zixil - Hillsbrad Foothills"}}},
    [7363]={d={"World Drop"},i={"Gelihast - Blackfathom Deeps","Lord Serpentis - Wailing Caverns"}},
    [7364]={d={"World Drop"},i={"Razormane Raider - Wailing Caverns"}},
    [7449]={d={"World Drop"},i={"Galak Stormer - Gnomeregan"}},
    [7450]={d={"World Drop"},i={"Gloomrise Soldier - Excavation Site: Wetlands","Interrogator Vishas - Scarlet Monastery"}},
    [7451]={v={A={"Pratt McGrubben - Feralas","Saenorion - Darnassus","Vendor-Tron 1000 - Desolace"},H={"Jangdor Swiftstrider - Feralas","Joseph Moore - Undercity","Vendor-Tron 1000 - Desolace"}}},
    [7452]={d={"World Drop"}},
    [7453]={d={"World Drop"}},
    [7560]={v={A={"Gearcutter Cogspinner - Ironforge","Jinky Twizzlefixxit - Thousand Needles"},H={"Jinky Twizzlefixxit - Thousand Needles"}},d={"Mekgineer Thermaplugg - Gnomeregan"}},
    [7561]={v={A={"Kzixx - Duskwood","Super-Seller 680 - Desolace","Veenix - Stonetalon Mountains","Zixil - Hillsbrad Foothills"},H={"Kzixx - Duskwood","Super-Seller 680 - Desolace","Veenix - Stonetalon Mountains","Zixil - Hillsbrad Foothills"}},d={"Daggerspine Siren - Hillsbrad Foothills","Mekgineer Thermaplugg - Gnomeregan"}},
    [7613]={v={A={"Vendor-Tron 1000 - Desolace","Wenna Silkbeard - Wetlands"},H={"George Candarte - Hillsbrad Foothills","Vendor-Tron 1000 - Desolace"}}},
    [7742]={v={A={"Zan Shivsproket - Alterac Mountains"},H={"Zan Shivsproket - Alterac Mountains"}},d={"Mekgineer Thermaplugg - Gnomeregan"}},
    [7975]={d={"World Drop"},i={"Archaedas - Uldaman"}},
    [7976]={d={"World Drop"}},
    [7978]={q={A={},H={"On Iron Pauldrons - Orgrimmar"}}},
    [7979]={q={A={},H={"Barbaric Battlements - Orgrimmar"}}},
    [7980]={q={A={},H={"Horns of Frenzy - Orgrimmar"}}},
    [7981]={q={A={},H={"Trampled Under Foot - Orgrimmar"}}},
    [7982]={q={A={},H={"Joys of Omosh - Orgrimmar"}}},
    [7983]={q={A={"Smelt On, Smelt Off - Stranglethorn Vale"},H={"Smelt On, Smelt Off - Stranglethorn Vale"}}},
    [7984]={q={A={"The Great Silver Deceiver - Stranglethorn Vale"},H={"The Great Silver Deceiver - Stranglethorn Vale"}}},
    [7985]={q={A={"The Art of the Imbue - Stranglethorn Vale"},H={"The Art of the Imbue - Stranglethorn Vale"}}},
    [7989]={d={"Monstrous Crawler - Swamp of Sorrows","Skullsplitter Beastmaster - Stranglethorn Vale","Skullsplitter Spiritchaser - Stranglethorn Vale","World Drop"}},
    [7990]={d={"World Drop"}},
    [7991]={d={"World Drop"}},
    [7992]={d={"World Drop"},i={"Archaedas - Uldaman"}},
    [7993]={d={"World Drop"},i={"Antu'sul - Zul'Farrak","Deeprot Tangler - Maraudon"}},
    [7994]={v={A={},H={"Sumi - Orgrimmar"}},q={A={},H={"The Old Ways - Orgrimmar"}}},
    [7995]={v={A={"Harggan - The Hinterlands"},H={"Gharash - Swamp of Sorrows"}}},
    [8028]={d={"Jammal'an the Prophet - The Temple of Atal'Hakkar","Shade of Eranikus - The Temple of Atal'Hakkar","World Drop"}},
    [8029]={d={"World Drop"},i={"Twilight Corrupter - Zul'Farrak"}},
    [8030]={v={A={"Magnus Frostwake - Western Plaguelands"},H={"Magnus Frostwake - Western Plaguelands"}}},
    [8384]={d={"World Drop"}},
    [8385]={v={A={"Pratt McGrubben - Feralas"},H={"Jangdor Swiftstrider - Feralas"}},d={"World Drop"}},
    [8386]={d={"World Drop"}},
    [8387]={d={"World Drop"}},
    [8388]={d={"Bristleback Nomad - Shen'dralas"}},
    [8389]={d={"World Drop"},i={"Anvilrage Overseer - Blackrock Depths","Primordial Behemoth - Maraudon"}},
    [8390]={d={"World Drop"},i={"Atal'ai Slave - The Temple of Atal'Hakkar","Stonevault Brawler - Uldaman"}},
    [8395]={d={"Wastewander Bandit - Tanaris"}},
    [8397]={d={"Wastewander Shadow Mage - Tanaris"}},
    [8398]={d={"Wastewander Thief - Tanaris"}},
    [8399]={d={"Wastewander Rogue - Tanaris"}},
    [8400]={d={"Andre Firebeard - Tanaris","Wastewander Assassin - Tanaris","Wastewander Scofflaw - Tanaris"}},
    [8401]={d={"Wastewander Rogue - Tanaris"}},
    [8402]={d={"Andre Firebeard - Tanaris","Wastewander Assassin - Tanaris","Wastewander Scofflaw - Tanaris"}},
    [8403]={q={A={"Wild Leather Shoulders - Feralas"},H={"Wild Leather Shoulders - Feralas"}}},
    [8404]={q={A={"Wild Leather Vest - Feralas"},H={"Wild Leather Vest - Feralas"}}},
    [8405]={q={A={"Wild Leather Helmet - Feralas"},H={"Wild Leather Helmet - Feralas"}}},
    [8406]={q={A={"Wild Leather Boots - Feralas"},H={"Wild Leather Boots - Feralas"}}},
    [8407]={q={A={"Wild Leather Leggings - Feralas"},H={"Wild Leather Leggings - Feralas"}}},
    [8408]={q={A={"Master of the Wild Leather - Feralas"},H={"Master of the Wild Leather - Feralas"}}},
    [8409]={v={A={"Nioma - The Hinterlands"},H={"Jangdor Swiftstrider - Feralas"}}},
    [9293]={d={"World Drop"}},
    [9294]={d={"World Drop"}},
    [9295]={d={"World Drop"},i={"Tinkerer Gizlock - Maraudon"}},
    [9296]={d={"Skeletal Flayer - Western Plaguelands","Slavering Ghoul - Western Plaguelands"}},
    [9297]={d={"World Drop"}},
    [9298]={d={"World Drop"},i={"Putridus Trickster - Maraudon"}},
    [9300]={v={A={"Nina Lightbrew - Blasted Lands"},H={"Rartar - Swamp of Sorrows"}}},
    [9301]={v={A={"Maria Lumere - Stormwind City"},H={"Algernon - Undercity"}}},
    [9302]={v={A={"Logannas - Feralas"},H={"Bronk - Feralas"}}},
    [9303]={v={A={"Alchemist Pestlezugg - Tanaris"},H={"Alchemist Pestlezugg - Tanaris"}}},
    [9304]={v={A={"Alchemist Pestlezugg - Tanaris"},H={"Alchemist Pestlezugg - Tanaris"}}},
    [9305]={v={A={"Alchemist Pestlezugg - Tanaris"},H={"Alchemist Pestlezugg - Tanaris"}}},
    [9367]={q={A={"The Origins of Smithing - Stormwind City"},H={}}},
    [10300]={d={"World Drop"},i={"Scarlet Myrmidon - Scarlet Monastery"}},
    [10301]={d={"World Drop"},i={"Scarlet Torturer - Scarlet Monastery"}},
    [10302]={d={"World Drop"},i={"Archaedas - Uldaman"}},
    [10311]={v={A={"Elynna - Darnassus"},H={"Mahu - Thunder Bluff"}}},
    [10312]={d={"World Drop"},i={"Trash Loot - Shadowfang Keep"}},
    [10314]={v={A={"Outfitter Eric - Ironforge"},H={"Borya - Orgrimmar"}}},
    [10315]={d={"World Drop"},i={"Glutton - Razorfen Downs"}},
    [10316]={d={"World Drop"},i={"Kresh - Wailing Caverns"}},
    [10317]={v={A={"Outfitter Eric - Ironforge"},H={"Borya - Orgrimmar"}}},
    [10318]={v={A={"Cowardly Crosby - Stranglethorn Vale"},H={"Cowardly Crosby - Stranglethorn Vale"}},d={"Bloodsail Swabby - Stranglethorn Vale"}},
    [10320]={d={"World Drop"}},
    [10321]={v={A={"Outfitter Eric - Ironforge"},H={"Millie Gregorian - Undercity"}}},
    [10323]={v={A={"Outfitter Eric - Ironforge"},H={"Millie Gregorian - Undercity"}}},
    [10325]={v={A={"Alexandra Bolero - Stormwind City"},H={"Mahu - Thunder Bluff"}}},
    [10326]={v={A={"Outfitter Eric - Ironforge"},H={"Millie Gregorian - Undercity"}}},
    [10424]={d={"World Drop"}},
    [10463]={q={A={"The Undermarket - Searing Gorge"},H={"The Undermarket - Searing Gorge"}}},
    [10601]={d={"World Drop"},i={"Irradiated Pillager - Gnomeregan"}},
    [10602]={v={A={"Knaz Blunderflame - Stranglethorn Vale","Yuka Screwspigot - Burning Steppes"},H={"Knaz Blunderflame - Stranglethorn Vale","Yuka Screwspigot - Burning Steppes"}}},
    [10603]={d={"World Drop"},i={"Scarlet Sorcerer - Scarlet Monastery"}},
    [10604]={d={"World Drop"}},
    [10605]={d={"World Drop"}},
    [10606]={d={"World Drop"}},
    [10607]={v={A={"Jubie Gadgetspring - Azshara"},H={"Jubie Gadgetspring - Azshara"}}},
    [10608]={d={"World Drop"}},
    [10609]={v={A={"Ruppo Zipcoil - The Hinterlands"},H={"Ruppo Zipcoil - The Hinterlands"}},d={"Dark Iron Sentry - Searing Gorge"}},
    [10728]={v={A={"Narkk - Stranglethorn Vale"},H={"Narkk - Stranglethorn Vale"}}},
    [10858]={v={A={"Jannos Ironwill - Arathi Highlands","Jazzrik - Badlands"},H={"Jazzrik - Badlands","Muuran - Desolace"}}},
    [11038]={d={"World Drop"},i={"Defias Pirate - The Deadmines"}},
    [11039]={v={A={"Dalria - Ashenvale"},H={"Kulwia - Stonetalon Mountains"}},d={"World Drop"},i={"Searing Blade Warlock - Ragefire Chasm","Sneed - The Deadmines","Trash Loot - Gnomeregan"}},
    [11081]={d={"World Drop"},i={"Druid of the Fang - Wailing Caverns","Shadowfang Moonwalker - Shadowfang Keep"}},
    [11098]={d={"World Drop"},i={"Ghamoo-ra - Blackfathom Deeps","Rhahk'Zor - The Deadmines"}},
    [11101]={v={A={"Dalria - Ashenvale"},H={"Kulwia - Stonetalon Mountains"}}},
    [11150]={d={"Balgaras the Foul - Wetlands","Dark Iron Demolitionist - Wetlands","Dark Iron Dwarf - Wetlands","Dark Iron Saboteur - Wetlands","Dark Iron Tunneler - Wetlands"}},
    [11151]={d={"Blackened Ancient - Stonetalon Mountains","Charred Ancient - Stonetalon Mountains","Crazed Ancient - Ashenvale","Vengeful Ancient - Stonetalon Mountains","Withered Ancient - Ashenvale"}},
    [11152]={d={"Scargil - Hillsbrad Foothills","Torn Fin Coastrunner - Hillsbrad Foothills","Torn Fin Muckdweller - Hillsbrad Foothills","Torn Fin Oracle - Hillsbrad Foothills","Torn Fin Tidehunter - Hillsbrad Foothills"}},
    [11163]={v={A={"Micha Yance - Hillsbrad Foothills"},H={"Keena - Arathi Highlands"}},d={"World Drop"}},
    [11164]={d={"World Drop"},i={"Kraul Bat - Razorfen Kraul","Shadowfang Ragetooth - Shadowfang Keep"}},
    [11165]={d={"World Drop"},i={"Electrocutioner 6000 - Gnomeregan"}},
    [11166]={d={"Nimar the Slayer - Arathi Highlands","Witherbark Berserker - Arathi Highlands","Witherbark Headhunter - Arathi Highlands","Witherbark Shadow Hunter - Arathi Highlands","Zalas Witherbark - Arathi Highlands"}},
    [11167]={d={"World Drop"},i={"Trash Loot - City of Dalaran"}},
    [11168]={d={"World Drop"}},
    [11202]={d={"World Drop"}},
    [11203]={d={"Venture Co. Strip Miner - Stranglethorn Vale"}},
    [11204]={d={"World Drop"}},
    [11205]={d={"Mire Lord - Swamp of Sorrows","Molt Thorn - Swamp of Sorrows","Swampwalker - Swamp of Sorrows","Swampwalker Elder - Swamp of Sorrows","Tangled Horror - Swamp of Sorrows"}},
    [11206]={d={"Syndicate Assassin - Alterac Mountains","Wastewander Assassin - Tanaris","Wastewander Scofflaw - Tanaris"}},
    [11207]={d={"Pyromancer Loregrain - Blackrock Depths"},i={"Pyromancer Loregrain - Blackrock Depths"}},
    [11208]={d={"World Drop"},i={"Vile Larva - Maraudon"}},
    [11223]={v={A={"Mythrin'dir - Darnassus"},H={"Banalash - Swamp of Sorrows"}},d={"World Drop"}},
    [11224]={d={"World Drop"}},
    [11225]={d={"World Drop"}},
    [11226]={d={"World Drop"}},
    [11610]={d={"Grizzle - Blackrock Depths"},i={"Ring of Law - Blackrock Depths"}},
    [11611]={d={"Hammered Patron - Blackrock Depths","Ribbly's Crony - Blackrock Depths"},i={"Ribbly's Crony - Blackrock Depths"}},
    [11612]={d={"Ribbly Screwspigot - Blackrock Depths"},i={"Ribbly Screwspigot - Blackrock Depths"}},
    [11614]={d={"Various sources - Blackrock Depths"}},
    [11615]={d={"Various sources - Blackrock Depths"}},
    [11813]={d={"Lord Roccor - Blackrock Depths"},i={"Lord Roccor - Blackrock Depths"}},
    [11827]={d={"Crowd Pummeler 9-60 - Gnomeregan","Gnome Engineer's Renewal Gift - Location unknown"},i={"Crowd Pummeler 9-60 - Gnomeregan"}},
    [11828]={d={"Goblin Engineer's Renewal Gift - Location unknown","Mekgineer Thermaplugg - Gnomeregan"},i={"Mekgineer Thermaplugg - Gnomeregan"}},
    [12162]={v={A={"Jutak - Stranglethorn Vale","Kaita Deepforge - Stormwind City"},H={"Jutak - Stranglethorn Vale","Sumi - Orgrimmar"}}},
    [12163]={v={A={"Zarena Cromwind - Stranglethorn Vale"},H={"Zarena Cromwind - Stranglethorn Vale"}}},
    [12164]={v={A={"Jaquilina Dramet - Stranglethorn Vale"},H={"Jaquilina Dramet - Stranglethorn Vale","Vharr - Stranglethorn Vale"}}},
    [12226]={v={A={},H={"Abigail Shiel - Tirisfal Glades"}}},
    [12227]={v={A={"Super-Seller 680 - Desolace"},H={"Super-Seller 680 - Desolace"}}},
    [12228]={v={A={"Corporal Bluth - Stranglethorn Vale","Hammon Karwn - Arathi Highlands","Helenia Olden - Dustwallow Marsh","Vendor-Tron 1000 - Desolace"},H={"Keena - Arathi Highlands","Nerrist - Stranglethorn Vale","Ogg'marr - Dustwallow Marsh","Vendor-Tron 1000 - Desolace"}}},
    [12229]={v={A={"Super-Seller 680 - Desolace","Vivianna - Feralas"},H={"Sheendra Tallgrass - Feralas","Super-Seller 680 - Desolace"}}},
    [12231]={v={A={"Corporal Bluth - Stranglethorn Vale","Vendor-Tron 1000 - Desolace"},H={"Nerrist - Stranglethorn Vale","Vendor-Tron 1000 - Desolace"}}},
    [12232]={v={A={"Vendor-Tron 1000 - Desolace"},H={"Banalash - Swamp of Sorrows","Kireena - Desolace","Ogg'marr - Dustwallow Marsh","Vendor-Tron 1000 - Desolace"}}},
    [12233]={v={A={"Helenia Olden - Dustwallow Marsh","Janet Hommers - Desolace","Super-Seller 680 - Desolace"},H={"Super-Seller 680 - Desolace"}}},
    [12239]={v={A={"Helenia Olden - Dustwallow Marsh","Super-Seller 680 - Desolace"},H={"Ogg'marr - Dustwallow Marsh","Super-Seller 680 - Desolace"}},d={"Searing Hatchling - Dustwallow Marsh"}},
    [12240]={v={A={"Janet Hommers - Desolace","Vendor-Tron 1000 - Desolace"},H={"Kireena - Desolace","Vendor-Tron 1000 - Desolace"}}},
    [12261]={d={"World Drop"}},
    [12682]={d={"World Drop"}},
    [12683]={d={"World Drop"},i={"Landslide - Maraudon"}},
    [12684]={d={"World Drop"}},
    [12685]={d={"World Drop"}},
    [12687]={q={A={"Imperial Plate Shoulders - Tanaris"},H={"Imperial Plate Shoulders - Tanaris"}},d={"World Drop"}},
    [12688]={q={A={"Imperial Plate Belt - Tanaris"},H={"Imperial Plate Belt - Tanaris"}},d={"World Drop"}},
    [12689]={d={"World Drop"}},
    [12690]={q={A={"Imperial Plate Bracer - Tanaris"},H={"Imperial Plate Bracer - Tanaris"}},d={"World Drop"}},
    [12691]={d={"World Drop"},i={"Nekrum Gutchewer - Zul'Farrak"}},
    [12692]={d={"Atal'ai Witch Doctor - The Temple of Atal'Hakkar","Shade of Eranikus - The Temple of Atal'Hakkar","World Drop"}},
    [12693]={d={"World Drop"}},
    [12694]={d={"World Drop"}},
    [12695]={d={"World Drop"}},
    [12696]={q={A={"The Demon Forge - Blackrock Spire"},H={"The Demon Forge - Blackrock Spire"}}},
    [12697]={d={"Anvilrage Medic - Blackrock Depths","Dreamscythe - The Temple of Atal'Hakkar","Jadefire Hellcaller - Felwood","World Drop"}},
    [12698]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}},d={"Arena Treasure Chest - Stranglethorn Vale","Hive'Zora Tunneler - Silithus"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [12699]={q={A={"Fiery Plate Gauntlets - Winterspring"},H={"Fiery Plate Gauntlets - Winterspring"}}},
    [12700]={q={A={"Imperial Plate Boots - Tanaris"},H={"Imperial Plate Boots - Tanaris"}},d={"World Drop"}},
    [12701]={q={A={"Imperial Plate Helm - Tanaris"},H={"Imperial Plate Helm - Tanaris"}},d={"World Drop"}},
    [12702]={d={"World Drop"},i={"Nefarian - Blackwing Lair"}},
    [12703]={v={A={"Magnus Frostwake - Western Plaguelands"},H={"Magnus Frostwake - Western Plaguelands"}},d={"World Drop"}},
    [12704]={d={"World Drop"},i={"Highlord Omokk - Blackrock Spire","Hydromancer Velratha - Zul'Farrak"}},
    [12705]={q={A={"Imperial Plate Chest - Tanaris"},H={"Imperial Plate Chest - Tanaris"}},d={"World Drop"}},
    [12706]={d={"Strashaz Serpent Guard - Dustwallow Marsh"}},
    [12707]={d={"Scarlet Cavalier - Western Plaguelands"}},
    [12711]={d={"World Drop"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [12713]={d={"Blackmaw Thrall - Blackmaw Hold","Jaedenar Guardian - Felwood","Vilebranch Aman'zasi Guard - The Hinterlands","World Drop"},i={"Lorekeeper Polkelt - Scholomance","Thuzadin Necromancer - Stratholme"}},
    [12714]={d={"Strashaz Warrior - Dustwallow Marsh"}},
    [12715]={q={A={"Imperial Plate Leggings - Tanaris"},H={"Imperial Plate Leggings - Tanaris"}},d={"World Drop"}},
    [12716]={d={"World Drop"}},
    [12717]={d={"World Drop"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [12718]={d={"Strashaz Myrmidon - Dustwallow Marsh"}},
    [12719]={d={"Scarlet Smith - Western Plaguelands"}},
    [12720]={d={"World Drop"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [12725]={q={A={"Enchanted Thorium Platemail: Volume III - Location unknown"},H={"Enchanted Thorium Platemail: Volume III - Location unknown"}}},
    [12726]={q={A={"Enchanted Thorium Platemail: Volume II - Location unknown"},H={"Enchanted Thorium Platemail: Volume II - Location unknown"}}},
    [12727]={q={A={"Enchanted Thorium Platemail: Volume I - Location unknown"},H={"Enchanted Thorium Platemail: Volume I - Location unknown"}}},
    [12728]={d={"World Drop"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [12819]={v={A={"Magnus Frostwake - Western Plaguelands"},H={"Magnus Frostwake - Western Plaguelands"}},d={"World Drop"}},
    [12821]={q={A={"Snakestone of the Shadow Huntress - Winterspring"},H={"Snakestone of the Shadow Huntress - Winterspring"}}},
    [12823]={v={A={"Magnus Frostwake - Western Plaguelands"},H={"Magnus Frostwake - Western Plaguelands"}}},
    [12824]={q={A={"Sweet Serenity - Winterspring"},H={"Sweet Serenity - Winterspring"}},d={"World Drop"}},
    [12825]={q={A={"Corruption - Winterspring"},H={"Corruption - Winterspring"}},d={"World Drop"}},
    [12827]={d={"Blacksmithing Plans - Stratholme","Crimson Defender - Stratholme","Crimson Gallant - Stratholme","Crimson Priest - Stratholme","Crimson Sorcerer - Stratholme","Skeletal Berserker - Stratholme","Skeletal Guardian - Stratholme"}},
    [12828]={d={"Volchan - Burning Steppes"}},
    [12830]={d={"Various sources - Stratholme"}},
    [12833]={d={"Maleki the Pallid - Stratholme"},i={"Maleki the Pallid - Stratholme"}},
    [12834]={d={"Goraluk Anvilcrack - Upper Blackrock Spire"},i={"Goraluk Anvilcrack - Upper Blackrock Spire"}},
    [12835]={d={"Quartermaster Zigris - Lower Blackrock Spire"},i={"Quartermaster Zigris - Lower Blackrock Spire"}},
    [12836]={d={"Foreman Marcrid - Western Plaguelands"}},
    [12837]={d={"Goraluk Anvilcrack - Upper Blackrock Spire"},i={"Goraluk Anvilcrack - Upper Blackrock Spire"}},
    [12838]={d={"Bannok Grimaxe - Lower Blackrock Spire"},i={"Bannok Grimaxe - Lower Blackrock Spire"}},
    [12839]={d={"Cannon Master Willey - Stratholme"},i={"Cannon Master Willey - Stratholme"}},
    [12958]={v={A={"Alchemist Pestlezugg - Tanaris"},H={"Alchemist Pestlezugg - Tanaris"}}},
    [13287]={v={A={},H={"Tunkk - Arathi Highlands"}},d={"Dragonmaw Centurion - Wetlands"}},
    [13288]={v={A={"Androd Fadran - Arathi Highlands"},H={}},d={"Daggerspine Shorestalker - Hillsbrad Foothills"}},
    [13308]={v={A={"Rizz Loosebolt - Alterac Mountains","Super-Seller 680 - Desolace"},H={"Rizz Loosebolt - Alterac Mountains","Super-Seller 680 - Desolace"}}},
    [13309]={v={A={"Fradd Swiftgear - Wetlands","Jinky Twizzlefixxit - Thousand Needles"},H={"Jinky Twizzlefixxit - Thousand Needles"}}},
    [13310]={v={A={"Mazk Snipeshot - Stranglethorn Vale","Super-Seller 680 - Desolace"},H={"Mazk Snipeshot - Stranglethorn Vale","Super-Seller 680 - Desolace"}}},
    [13311]={v={A={"Gnaz Blunderflame - Stranglethorn Vale"},H={"Gnaz Blunderflame - Stranglethorn Vale"}},d={"Venture Co. Tinkerer - Stranglethorn Vale"}},
    [13476]={d={"Blackrock Slayer - Burning Steppes"}},
    [13477]={v={A={"Ulthir - Darnassus"},H={"Algernon - Undercity"}}},
    [13478]={v={A={"Soolie Berryfizz - Ironforge"},H={"Kor'geld - Orgrimmar"}}},
    [13479]={d={"Scarlet Archmage - Eastern Plaguelands","Scarlet Cleric - Eastern Plaguelands","Scarlet Curate - Eastern Plaguelands","Scarlet Enchanter - Eastern Plaguelands"}},
    [13481]={d={"Small Brown-wrapped Package - Un'Goro Crater"}},
    [13482]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [13483]={v={A={"Plugger Spazzring - Blackrock Depths"},H={"Plugger Spazzring - Blackrock Depths"}}},
    [13484]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [13485]={v={A={"Magnus Frostwake - Western Plaguelands"},H={"Magnus Frostwake - Western Plaguelands"}},d={"World Drop"}},
    [13486]={d={"World Drop"}},
    [13487]={d={"World Drop"},i={"Doomforge Dragoon - Blackrock Depths"}},
    [13488]={d={"World Drop"}},
    [13489]={d={"World Drop"}},
    [13490]={d={"World Drop"},i={"Ragereaver Golem - Blackrock Depths"}},
    [13491]={d={"Jadefire Rogue - Felwood","Legashi Rogue - Azshara"}},
    [13492]={d={"World Drop"}},
    [13493]={d={"World Drop"}},
    [13494]={d={"Firebrand Invoker - Blackrock Spire","Firebrand Pyromancer - Blackrock Spire"},i={"Firebrand Invoker - Blackrock Spire"}},
    [13495]={d={"Frostmaul Giant - Winterspring"}},
    [13496]={d={"Decaying Horror - Western Plaguelands","Rotting Behemoth - Western Plaguelands"}},
    [13497]={d={"Cobalt Mageweaver - Winterspring"}},
    [13499]={d={"Dark Adept - Eastern Plaguelands","Shadowmage - Eastern Plaguelands"}},
    [13500]={d={"World Drop"}},
    [13501]={v={A={"Magnus Frostwake - Western Plaguelands"},H={"Magnus Frostwake - Western Plaguelands"}},d={"Darkmaster Gandling - Scholomance"},i={"Darkmaster Gandling - Scholomance"}},
    [13517]={v={A={"Dala Fairmaw - Mount Hyjal"},H={"Dala Fairmaw - Mount Hyjal"}}},
    [13518]={d={"World Drop"}},
    [13519]={d={"General Drakkisath - Upper Blackrock Spire"},i={"General Drakkisath - Upper Blackrock Spire"}},
    [13520]={d={"Balnazzar - Stratholme"},i={"Balnazzar - Stratholme","Grand Crusader Dathrohan - Stratholme"}},
    [13521]={d={"Ras Frostwhisper - Scholomance"},i={"Ras Frostwhisper - Scholomance","Ras Frostwhisperer - Scholomance"}},
    [13522]={d={"Gyth - Upper Blackrock Spire"}},
    [13939]={v={A={"Gikkix - Tanaris"},H={"Gikkix - Tanaris"}}},
    [13940]={v={A={"Kelsey Yance - Stranglethorn Vale"},H={"Kelsey Yance - Stranglethorn Vale"}}},
    [13941]={v={A={"Kelsey Yance - Stranglethorn Vale"},H={"Kelsey Yance - Stranglethorn Vale"}}},
    [13942]={v={A={"Gikkix - Tanaris"},H={"Gikkix - Tanaris"}}},
    [13943]={v={A={"Kelsey Yance - Stranglethorn Vale"},H={"Kelsey Yance - Stranglethorn Vale"}}},
    [13945]={v={A={"Gikkix - Tanaris"},H={"Gikkix - Tanaris"}}},
    [13946]={v={A={"Gikkix - Tanaris"},H={"Gikkix - Tanaris"}}},
    [13947]={v={A={"Vivianna - Feralas"},H={"Sheendra Tallgrass - Feralas"}}},
    [13948]={v={A={"Vivianna - Feralas"},H={"Sheendra Tallgrass - Feralas"}}},
    [13949]={v={A={"Vivianna - Feralas"},H={"Sheendra Tallgrass - Feralas"}}},
    [14466]={d={"World Drop"}},
    [14467]={d={"World Drop"}},
    [14468]={v={A={"Qia - Winterspring"},H={"Qia - Winterspring"}},d={"Ice Thistle Yeti - Winterspring"}},
    [14469]={v={A={"Darnall - Moonglade"},H={"Darnall - Moonglade"}}},
    [14470]={d={"World Drop"}},
    [14471]={d={"Twilight Fire Guard - Searing Gorge"}},
    [14472]={v={A={"Darnall - Moonglade"},H={"Darnall - Moonglade"}}},
    [14473]={d={"Lingering Highborne - Azshara"}},
    [14474]={d={"World Drop"},i={"Constrictor Vine - Maraudon"}},
    [14476]={d={"Twilight Fire Guard - Searing Gorge"}},
    [14477]={d={"Lingering Highborne - Azshara","Unseen Servant - Eastern Plaguelands"}},
    [14478]={d={"World Drop"},i={"Anvilrage Guardsman - Blackrock Depths"}},
    [14479]={d={"World Drop"},i={"General Angerforge - Blackrock Depths"}},
    [14480]={d={"Unseen Servant - Eastern Plaguelands"}},
    [14481]={v={A={"Qia - Winterspring"},H={"Qia - Winterspring"}}},
    [14482]={d={"Thaurissan Firewalker - Burning Steppes"}},
    [14483]={v={A={"Lorelae Wintersong - Moonglade"},H={"Lorelae Wintersong - Moonglade"}}},
    [14484]={d={"World Drop"}},
    [14485]={d={"Dark Summoner - Eastern Plaguelands"}},
    [14486]={d={"Overmaster Pyron - Blackrock Mountain"}},
    [14488]={v={A={"Darnall - Moonglade"},H={"Darnall - Moonglade"}}},
    [14489]={d={"World Drop"},i={"Doctor Theolen Krastinov - Scholomance"}},
    [14490]={d={"Thaurissan Firewalker - Burning Steppes"}},
    [14491]={d={"World Drop"},i={"Phalanx - Blackrock Depths"}},
    [14492]={d={"World Drop"}},
    [14493]={d={"Cobalt Mageweaver - Winterspring"}},
    [14494]={d={"World Drop"}},
    [14495]={d={"Spectral Citizen - Stratholme"}},
    [14496]={d={"World Drop"},i={"Balnazzar - Stratholme"}},
    [14497]={d={"World Drop"}},
    [14498]={d={"World Drop"}},
    [14499]={d={"World Drop"},i={"Rage Talon Dragonspawn - Blackrock Spire"}},
    [14500]={d={"Dark Caster - Eastern Plaguelands"}},
    [14501]={d={"World Drop"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [14504]={d={"World Drop"},i={"Blazing Fireguard - Blackrock Depths","Crimson Guardsman - Stratholme","Firebrand Grunt - Blackrock Spire"}},
    [14505]={d={"Dark Caster - Eastern Plaguelands"}},
    [14506]={d={"World Drop"},i={"Ghoul Ravener - Stratholme"}},
    [14507]={d={"World Drop"}},
    [14508]={d={"World Drop"},i={"Thuzadin Acolyte - Stratholme"}},
    [14509]={d={"World Drop"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [14510]={d={"World Drop"},i={"Rage Talon Flamescale - Blackrock Spire"}},
    [14511]={d={"Blackhand Assassin - Blackrock Spire","Blackhand Iron Guard - Blackrock Spire","Blackwing Warlock - Blackwing Lair","Firelord - Molten Core","Gurubashi Bat Rider - Zul'Gurub","Lava Surger - Molten Core","Molten Destroyer - Molten Core","Tomb Horror - Naxxramas"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [14512]={d={"Balnazzar - Stratholme"},i={"Balnazzar - Stratholme","Grand Crusader Dathrohan - Stratholme"}},
    [14513]={d={"Firebrand Pyromancer - Blackrock Spire"},i={"Firebrand Pyromancer - Blackrock Spire"}},
    [14514]={d={"Darkmaster Gandling - Scholomance"},i={"Darkmaster Gandling - Scholomance"}},
    [14526]={v={A={"Qia - Winterspring"},H={"Qia - Winterspring"}}},
    [14627]={v={A={"Danielle Zipstitch - Duskwood"},H={}}},
    [14630]={v={A={"Super-Seller 680 - Desolace","Xizk Goodstitch - Stranglethorn Vale"},H={"Super-Seller 680 - Desolace","Xizk Goodstitch - Stranglethorn Vale"}}},
    [14634]={v={A={"Bro'kin - Alterac Mountains"},H={"Bro'kin - Alterac Mountains"}},d={"World Drop"}},
    [14635]={v={A={"Rikqiz - Stranglethorn Vale"},H={"Rikqiz - Stranglethorn Vale"}},d={"Haunting Phantasm - Scarlet Monastery"}},
    [14639]={v={A={"Fradd Swiftgear - Wetlands","Gagsprocket - The Barrens","Namdo Bizzfizzle - Dun Morogh"},H={"Gagsprocket - The Barrens"}},d={"Black Ooze - Wetlands","Tar Ooze - Excavation Site: Wetlands"}},
    [15724]={v={A={"Zannok Hidepiercer - Silithus"},H={"Zannok Hidepiercer - Silithus"}}},
    [15725]={v={A={"Leonard Porter - Western Plaguelands"},H={"Werg Thickblade - Tirisfal Glades"}}},
    [15726]={v={A={"Masat T'andr - Swamp of Sorrows"},H={"Masat T'andr - Swamp of Sorrows"}},i={"Atal'ai Witch Doctor - The Temple of Atal'Hakkar"}},
    [15727]={d={"Portal Seeker - Blasted Lands","Shadowsworn Thug - Blasted Lands"}},
    [15728]={d={"Legashi Rogue - Azshara"}},
    [15729]={v={A={"Blimo Gadgetspring - Azshara"},H={"Blimo Gadgetspring - Azshara"}}},
    [15730]={d={"General Drakkisath - Upper Blackrock Spire"},i={"General Drakkisath - Upper Blackrock Spire"}},
    [15731]={d={"World Drop"},i={"Ancient Stone Keeper - Uldaman"}},
    [15732]={d={"Firegut Brute - Burning Steppes"}},
    [15733]={d={"Murk Worm - The Temple of Atal'Hakkar"}},
    [15734]={v={A={"Pratt McGrubben - Feralas"},H={"Jangdor Swiftstrider - Feralas"}}},
    [15735]={v={A={"Gigget Zipcoil - The Hinterlands"},H={"Gigget Zipcoil - The Hinterlands"}},d={"Vilebranch Hideskinner - The Hinterlands"}},
    [15737]={d={"World Drop"}},
    [15738]={d={"Blackrock Soldier - Burning Steppes"}},
    [15739]={d={"Jaedenar Cultist - Felwood"}},
    [15740]={v={A={"Qia - Winterspring"},H={"Qia - Winterspring"}}},
    [15741]={v={A={"Leonard Porter - Western Plaguelands"},H={"Werg Thickblade - Tirisfal Glades"}}},
    [15742]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}},d={"World Drop"}},
    [15743]={d={"World Drop"}},
    [15744]={d={"Jadefire Trickster - Felwood"}},
    [15745]={d={"World Drop"}},
    [15746]={d={"World Drop"}},
    [15747]={d={"Winterfall Den Watcher - Winterspring"}},
    [15748]={d={"Blackrock Slayer - Burning Steppes"}},
    [15749]={d={"Firebrand Grunt - Blackrock Spire"},i={"Firebrand Grunt - Blackrock Spire"}},
    [15751]={v={A={"Blimo Gadgetspring - Azshara"},H={"Blimo Gadgetspring - Azshara"}},d={"Cliff Walker - Azshara"}},
    [15752]={d={"Deadwood Shaman - Felwood"}},
    [15753]={d={"Arkkoran Oracle - Azshara"}},
    [15755]={d={"World Drop"}},
    [15756]={v={A={"Jase Farlane - Eastern Plaguelands"},H={"Jase Farlane - Eastern Plaguelands"}}},
    [15757]={d={"World Drop"}},
    [15758]={v={A={"Nergal - Un'Goro Crater"},H={"Nergal - Un'Goro Crater"}},d={"Devilsaur - Un'Goro Crater"}},
    [15759]={v={A={"Plugger Spazzring - Blackrock Depths"},H={"Plugger Spazzring - Blackrock Depths"}}},
    [15760]={d={"Vilebranch Hideskinner - The Hinterlands"}},
    [15761]={d={"Winterfall Totemic - Winterspring"}},
    [15762]={v={A={"Zannok Hidepiercer - Silithus"},H={"Zannok Hidepiercer - Silithus"}}},
    [15763]={d={"Cliff Breaker - Azshara"}},
    [15764]={d={"Son of Arkkoroc - Azshara"}},
    [15765]={d={"World Drop"},i={"Blackhand Incarcerator - Blackrock Spire"}},
    [15768]={d={"Ghoul Ravener - Stratholme"},i={"Ghoul Ravener - Stratholme"}},
    [15770]={d={"Anvilrage Marshal - Blackrock Depths"},i={"Anvilrage Marshal - Blackrock Depths"}},
    [15771]={d={"Decaying Horror - Western Plaguelands"}},
    [15772]={d={"Cloned Ooze - Un'Goro Crater","Glutinous Ooze - Un'Goro Crater","Muculent Ooze - Un'Goro Crater","Primal Ooze - Un'Goro Crater"}},
    [15773]={d={"Spectral Researcher - Scholomance"}},
    [15774]={d={"Blackrock Battlemaster - Burning Steppes"}},
    [15775]={d={"Firebrand Legionnaire - Blackrock Spire"},i={"Firebrand Legionnaire - Blackrock Spire"}},
    [15776]={d={"Scholomance Dark Summoner - Scholomance"},i={"Scholomance Dark Summoner - Scholomance"}},
    [15777]={d={"Crimson Battle Mage - Stratholme"}},
    [15779]={d={"Winterfall Ursa - Winterspring"}},
    [15781]={d={"Anvilrage Captain - Blackrock Depths"},i={"Magmus - Blackrock Depths"}},
    [16041]={v={A={"Gearcutter Cogspinner - Ironforge"},H={"Sovik - Orgrimmar"}}},
    [16042]={v={A={"Gearcutter Cogspinner - Ironforge"},H={"Sovik - Orgrimmar"}}},
    [16043]={d={"World Drop"},i={"Trash Loot - Shadowfang Keep"}},
    [16044]={d={"World Drop"}},
    [16045]={d={"Spitelash Siren - Azshara"}},
    [16046]={v={A={"Kor'gar - Riverglades","Xizzer Fizzbolt - Winterspring"},H={"Xizzer Fizzbolt - Winterspring"}}},
    [16047]={v={A={"Kor'gar - Riverglades","Xizzer Fizzbolt - Winterspring"},H={"Kor'gar - Riverglades","Xizzer Fizzbolt - Winterspring"}}},
    [16048]={d={"Doomforge Craftsman - Blackrock Depths"},i={"Doomforge Craftsman - Blackrock Depths"}},
    [16049]={d={"Weapon Technician - Blackrock Depths"},i={"Weapon Technician - Blackrock Depths"}},
    [16050]={v={A={"Xizzer Fizzbolt - Winterspring"},H={"Xizzer Fizzbolt - Winterspring"}}},
    [16051]={d={"World Drop"}},
    [16052]={d={"Crimson Inquisitor - Stratholme"}},
    [16053]={d={"Doomforge Arcanasmith - Blackrock Depths"}},
    [16054]={d={"Cobalt Mageweaver - Winterspring"}},
    [16055]={d={"World Drop"},i={"Nefarian - Blackwing Lair"}},
    [16056]={d={"Mossflayer Shadowhunter - Eastern Plaguelands"}},
    [16110]={v={A={"Himmik - Winterspring","Malygen - Felwood"},H={"Bale - Felwood","Himmik - Winterspring"}}},
    [16111]={v={A={"Kriggon Talsone - Westfall"},H={"Banalash - Swamp of Sorrows","Uthok - Stranglethorn Vale"}}},
    [16112]={v={A={"Deneb Walker - Arathi Highlands"},H={"Balai Lok'Wein - Dustwallow Marsh"}}},
    [16113]={v={A={"Deneb Walker - Arathi Highlands"},H={"Balai Lok'Wein - Dustwallow Marsh"}}},
    [16214]={d={"Vilebranch Shadowcaster - The Hinterlands"}},
    [16215]={d={"World Drop"},i={"Rotgrip - Maraudon"}},
    [16216]={d={"Atal'ai Witch Doctor - The Temple of Atal'Hakkar"},i={"Atal'ai Witch Doctor - The Temple of Atal'Hakkar"}},
    [16217]={v={A={"Mythrin'dir - Darnassus"},H={"Daniel Bartlett - Undercity"}}},
    [16218]={d={"World Drop"}},
    [16219]={d={"Legashi Rogue - Azshara"}},
    [16220]={d={"World Drop"}},
    [16221]={v={A={"Qia - Winterspring"},H={"Qia - Winterspring"}},d={"Blackrock Sorcerer - Burning Steppes"}},
    [16222]={d={"Scarlet Warder - Eastern Plaguelands"}},
    [16223]={d={"Anguished Highborne - Winterspring"}},
    [16224]={v={A={"Lorelae Wintersong - Moonglade"},H={"Lorelae Wintersong - Moonglade"}},d={"Gordok Mage-Lord - Dire Maul North"}},
    [16242]={d={"Scarlet Enchanter - Eastern Plaguelands"}},
    [16243]={v={A={"Lorelae Wintersong - Moonglade"},H={"Lorelae Wintersong - Moonglade"}}},
    [16244]={d={"Spirestone Mystic - Blackrock Spire"},i={"Spirestone Mystic - Blackrock Spire"}},
    [16245]={d={"World Drop"},i={"Maleki the Pallid - Stratholme"}},
    [16246]={d={"Deadwind Warlock - Deadwind Pass"}},
    [16247]={d={"Blackhand Elite - Blackrock Spire"},i={"Blackhand Elite - Blackrock Spire"}},
    [16248]={d={"Thuzadin Shadowcaster - Stratholme"},i={"Thuzadin Shadowcaster - Stratholme"}},
    [16249]={d={"Crimson Sorcerer - Stratholme"},i={"Crimson Sorcerer - Stratholme"}},
    [16250]={d={"Various sources - Blackrock Spire"},i={"Highlord Omokk - Blackrock Spire","Shadow Hunter Vosh'gajin - Blackrock Spire","Spirestone Warlord - Blackrock Spire","War Master Voone - Blackrock Spire"}},
    [16251]={d={"World Drop"},i={"Atal'ai High Priest - The Temple of Atal'Hakkar","Hearthsinger Forresten - Stratholme","Magistrate Barthilas - Stratholme","Spirestone Warlord - Blackrock Spire"}},
    [16252]={d={"Scarlet Archmage - Eastern Plaguelands","Scarlet Spellbinder - Western Plaguelands"}},
    [16253]={d={"World Drop"},i={"Nefarian - Blackwing Lair"}},
    [16254]={d={"Spectral Researcher - Scholomance"}},
    [16255]={d={"Scholomance Adept - Scholomance"},i={"Scholomance Adept - Scholomance"}},
    [16767]={v={A={"Grizzek - Riverglades","Jabbey - Tanaris"},H={"Grizzek - Riverglades","Jabbey - Tanaris"}}},
    [17017]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17018]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17022]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17023]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17025]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17049]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17051]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17052]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17053]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17059]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17060]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [17062]={v={A={"Heldan Galesong - Darkshore","Kelsey Yance - Stranglethorn Vale","Lindea Rabonne - Hillsbrad Foothills","Stuart Fleming - Wetlands","Tansy Puddlefizz - Ironforge"},H={"Kelsey Yance - Stranglethorn Vale","Lizbeth Cromwell - Undercity","Shankys - Orgrimmar","Wik'Tar - Ashenvale","Wulan - Desolace"}}},
    [17200]={v={A={"Khole Jinglepocket - Stormwind City","Nardstrum Copperpinch - Undercity","Penney Copperpinch - Orgrimmar","Seersa Copperpinch - Thunder Bluff","Wulmort Jinglepocket - Ironforge"},H={"Khole Jinglepocket - Stormwind City","Nardstrum Copperpinch - Undercity","Penney Copperpinch - Orgrimmar","Seersa Copperpinch - Thunder Bluff","Wulmort Jinglepocket - Ironforge"}}},
    [17201]={v={A={"Khole Jinglepocket - Stormwind City","Nardstrum Copperpinch - Undercity","Penney Copperpinch - Orgrimmar","Seersa Copperpinch - Thunder Bluff","Wulmort Jinglepocket - Ironforge"},H={"Khole Jinglepocket - Stormwind City","Nardstrum Copperpinch - Undercity","Penney Copperpinch - Orgrimmar","Seersa Copperpinch - Thunder Bluff","Wulmort Jinglepocket - Ironforge"}}},
    [17706]={d={"Redridge Alpha - Redridge Mountains","Smokywood Pastures Special Gift - Winter Veil"}},
    [17709]={d={"Frenzied Plaguehound - Eastern Plaguelands","Smokywood Pastures Special Gift - Winter Veil"}},
    [17720]={d={"Smokywood Pastures Special Gift - Winter Veil"}},
    [17722]={d={"Smokywood Pastures Special Gift - Winter Veil","Southsea Freebooter - Tanaris"}},
    [17724]={d={"Smokywood Pastures Special Gift - Winter Veil"}},
    [17725]={d={"Smokywood Pastures Special Gift - Winter Veil"}},
    [18046]={v={A={"Dirge Quikcleave - Tanaris","Innkeeper Fizzgrimble - Tanaris","Innkeeper Zizplink - Riverglades","Truk Wildbeard - The Hinterlands"},H={"Dirge Quikcleave - Tanaris","Innkeeper Fizzgrimble - Tanaris","Innkeeper Zizplink - Riverglades"}}},
    [18160]={v={A={"Smudge Thunderwood - Alterac Mountains"},H={"Smudge Thunderwood - Alterac Mountains"}}},
    [18235]={d={"Schematic: Field Repair Bot 74A - Blackrock Depths"}},
    [18239]={v={A={"Rikqiz - Stranglethorn Vale"},H={"Rikqiz - Stranglethorn Vale"}},d={"Argus Shadow Mage - Alterac Mountains"}},
    [18252]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [18257]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [18259]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [18260]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [18264]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [18265]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [18267]={d={"Pusillin - Dire Maul East"},i={"Pusillin - Dire Maul East"}},
    [18290]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [18291]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [18292]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [18414]={d={"Gordok Reaver - Dire Maul","Gordok Warlock - Dire Maul","Knot Thimblejack's Cache - Dire Maul North"}},
    [18415]={d={"Gordok Reaver - Dire Maul","Knot Thimblejack's Cache - Dire Maul North"}},
    [18416]={d={"Gordok Reaver - Dire Maul","Gordok Warlock - Dire Maul","Knot Thimblejack's Cache - Dire Maul North"}},
    [18417]={d={"Gordok Bushwacker - Dire Maul","Knot Thimblejack's Cache - Dire Maul North"}},
    [18418]={d={"Gordok Reaver - Dire Maul","Gordok Warlock - Dire Maul","Knot Thimblejack's Cache - Dire Maul North"}},
    [18487]={v={A={"Shen'dralar Provisioner - Dire Maul"},H={"Shen'dralar Provisioner - Dire Maul"}},d={"Wildspawn Hellcaller - Dire Maul East"}},
    [18514]={d={"Gordok Warlock - Dire Maul","Knot Thimblejack's Cache - Dire Maul North"}},
    [18515]={d={"Knot Thimblejack's Cache - Dire Maul North"}},
    [18516]={d={"Gordok Bushwacker - Dire Maul","Gordok Reaver - Dire Maul","Gordok Warlock - Dire Maul","Knot Thimblejack's Cache - Dire Maul North"}},
    [18517]={d={"Knot Thimblejack's Cache - Dire Maul North"}},
    [18518]={d={"Gordok Warlock - Dire Maul","Knot Thimblejack's Cache - Dire Maul North"}},
    [18519]={d={"Knot Thimblejack's Cache - Dire Maul North"}},
    [18592]={q={A={"A Binding Contract - Blackrock Depths"},H={"A Binding Contract - Blackrock Depths"}}},
    [18647]={v={A={},H={"Sovik - Orgrimmar"}}},
    [18648]={v={A={"Crazk Sparks - Stranglethorn Vale","Gagsprocket - The Barrens"},H={"Crazk Sparks - Stranglethorn Vale","Gagsprocket - The Barrens"}}},
    [18649]={v={A={"Darian Singh - Stormwind City","Gearcutter Cogspinner - Ironforge"},H={}}},
    [18650]={v={A={"Blizrik Buckshot - Tanaris","Fizzix Boomshot - Riverglades"},H={"Blizrik Buckshot - Tanaris","Fizzix Boomshot - Riverglades"}}},
    [18651]={v={A={"Mazk Snipeshot - Stranglethorn Vale"},H={"Mazk Snipeshot - Stranglethorn Vale"}}},
    [18652]={v={A={"Xizzer Fizzbolt - Winterspring"},H={"Xizzer Fizzbolt - Winterspring"}}},
    [18653]={d={"Plugger Spazzring - Blackrock Depths"},i={"Plugger Spazzring - Blackrock Depths"}},
    [18654]={d={"Weapon Technician - Blackrock Depths"},i={"Weapon Technician - Blackrock Depths"}},
    [18656]={v={A={"Xizzer Fizzbolt - Winterspring"},H={"Xizzer Fizzbolt - Winterspring"}},d={"Scarlet Sentinel - Western Plaguelands"}},
    [18657]={d={"Solakar Flamewreath - Upper Blackrock Spire"}},
    [18658]={d={"Crimson Inquisitor - Stratholme"}},
    [18661]={d={"Weapon Technician - Blackrock Depths"},i={"General Angerforge - Blackrock Depths"}},
    [18731]={v={A={"Bombus Finespindle - Ironforge"},H={"Tamar - Orgrimmar"}}},
    [18949]={v={A={"Saenorion - Darnassus"},H={"Joseph Moore - Undercity"}},d={"Withered Ancient - Ashenvale"}},
    [19027]={v={A={"Zorbin Fandazzle - Feralas"},H={"Zorbin Fandazzle - Feralas"}}},
    [19202]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [19203]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [19204]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [19205]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [19206]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19207]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19208]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19209]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19210]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19211]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19212]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19215]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [19216]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [19217]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [19218]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [19219]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19220]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19326]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [19327]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [19328]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [19329]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [19330]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19331]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19332]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19333]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19442]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [19444]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19445]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [19446]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [19447]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [19448]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19449]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [19764]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19765]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19766]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19769]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19770]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19771]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19772]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19773]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19776]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19777]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19778]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19779]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19780]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [19781]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [20000]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [20001]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [20011]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [20012]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [20013]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [20014]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [20040]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [20075]={v={A={},H={"Ogg'marr - Dustwallow Marsh"}}},
    [20254]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [20546]={d={"Decoded True Believer Clippings - Location unknown","Twilight Geolord - Silithus"}},
    [20547]={d={"Decoded True Believer Clippings - Location unknown"}},
    [20548]={d={"Decoded True Believer Clippings - Location unknown"}},
    [20553]={d={"Decoded True Believer Clippings - Location unknown"}},
    [20554]={d={"Decoded True Believer Clippings - Location unknown"}},
    [20555]={d={"Decoded True Believer Clippings - Location unknown"}},
    [20576]={v={A={"Amy Davenport - Redridge Mountains"},H={}},d={"Black Dragon Whelp - Redridge Mountains"}},
    [20726]={d={"Emperor Vek'nilash - Temple of Ahn'Qiraj"},i={"Emperor Vek'nilash - Temple of Ahn'Qiraj"}},
    [20727]={i={"Battleguard Sartura - Temple of Ahn'Qiraj","Fankriss the Unyielding - Temple of Ahn'Qiraj","Ouro - Temple of Ahn'Qiraj","Princess Huhuran - Temple of Ahn'Qiraj","The Prophet Skeram - Temple of Ahn'Qiraj","Viscidus - Temple of Ahn'Qiraj"}},
    [20728]={i={"Battleguard Sartura - Temple of Ahn'Qiraj","Fankriss the Unyielding - Temple of Ahn'Qiraj","Ouro - Temple of Ahn'Qiraj","Princess Huhuran - Temple of Ahn'Qiraj","The Prophet Skeram - Temple of Ahn'Qiraj","Viscidus - Temple of Ahn'Qiraj"}},
    [20729]={i={"Battleguard Sartura - Temple of Ahn'Qiraj","Fankriss the Unyielding - Temple of Ahn'Qiraj","Ouro - Temple of Ahn'Qiraj","Princess Huhuran - Temple of Ahn'Qiraj","The Prophet Skeram - Temple of Ahn'Qiraj","Viscidus - Temple of Ahn'Qiraj"}},
    [20730]={i={"Battleguard Sartura - Temple of Ahn'Qiraj","Fankriss the Unyielding - Temple of Ahn'Qiraj","Ouro - Temple of Ahn'Qiraj","Princess Huhuran - Temple of Ahn'Qiraj","The Prophet Skeram - Temple of Ahn'Qiraj","Viscidus - Temple of Ahn'Qiraj"}},
    [20731]={i={"Battleguard Sartura - Temple of Ahn'Qiraj","Fankriss the Unyielding - Temple of Ahn'Qiraj","Ouro - Temple of Ahn'Qiraj","Princess Huhuran - Temple of Ahn'Qiraj","The Prophet Skeram - Temple of Ahn'Qiraj","Viscidus - Temple of Ahn'Qiraj"}},
    [20732]={v={A={"Kania - Silithus"},H={"Kania - Silithus"}}},
    [20733]={v={A={"Kania - Silithus"},H={"Kania - Silithus"}}},
    [20734]={i={"Battleguard Sartura - Temple of Ahn'Qiraj","Fankriss the Unyielding - Temple of Ahn'Qiraj","Ouro - Temple of Ahn'Qiraj","Princess Huhuran - Temple of Ahn'Qiraj","The Prophet Skeram - Temple of Ahn'Qiraj","Viscidus - Temple of Ahn'Qiraj"}},
    [20735]={d={"Emperor Vek'lor - Temple of Ahn'Qiraj"},i={"Twin Emperors - Temple of Ahn'Qiraj"}},
    [20736]={i={"Battleguard Sartura - Temple of Ahn'Qiraj","Fankriss the Unyielding - Temple of Ahn'Qiraj","Ouro - Temple of Ahn'Qiraj","Princess Huhuran - Temple of Ahn'Qiraj","The Prophet Skeram - Temple of Ahn'Qiraj","Viscidus - Temple of Ahn'Qiraj"}},
    [20752]={v={A={"Crate of Enchanting Supplies - Redridge Mountains","Jessara Cordell - Stormwind City","Kania - Silithus","Nasalanna Windsinger - Zephras Isle","Tilli Thistlefuzz - Ironforge","Vaean - Darnassus"},H={"Crate of Enchanting Supplies - The Barrens","Kania - Silithus","Kithas - Orgrimmar","Leo Sarn - Silverpine Forest","Lilly - Silverpine Forest","Nasalanna Windsinger - Zephras Isle","Nata Dawnstrider - Thunder Bluff","Thaddeus Webb - Undercity"}}},
    [20753]={v={A={"Crate of Enchanting Supplies - Redridge Mountains","Jessara Cordell - Stormwind City","Kania - Silithus","Nasalanna Windsinger - Zephras Isle","Tilli Thistlefuzz - Ironforge","Vaean - Darnassus"},H={"Crate of Enchanting Supplies - The Barrens","Kania - Silithus","Kithas - Orgrimmar","Leo Sarn - Silverpine Forest","Lilly - Silverpine Forest","Nasalanna Windsinger - Zephras Isle","Nata Dawnstrider - Thunder Bluff","Thaddeus Webb - Undercity"}}},
    [20754]={v={A={"Kania - Silithus"},H={"Kania - Silithus"}}},
    [20755]={v={A={"Kania - Silithus"},H={"Kania - Silithus"}}},
    [20756]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [20757]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [20758]={v={A={"Crate of Enchanting Supplies - Redridge Mountains","Jessara Cordell - Stormwind City","Kania - Silithus","Nasalanna Windsinger - Zephras Isle","Tilli Thistlefuzz - Ironforge","Vaean - Darnassus"},H={"Crate of Enchanting Supplies - The Barrens","Kania - Silithus","Kithas - Orgrimmar","Leo Sarn - Silverpine Forest","Lilly - Silverpine Forest","Nasalanna Windsinger - Zephras Isle","Nata Dawnstrider - Thunder Bluff","Thaddeus Webb - Undercity"}}},
    [20761]={v={A={"Lokhtos Darkbargainer - Blackrock Depths"},H={"Lokhtos Darkbargainer - Blackrock Depths"}}},
    [21025]={q={A={"Dirge's Kickin' Chimaerok Chops - Tanaris"},H={"Dirge's Kickin' Chimaerok Chops - Tanaris"}}},
    [21099]={v={A={"Derek Odds - Alterac Mountains","Emrul Riknussun - Ironforge","Erika Tate - Stormwind City","Fimbo Greasemitz - Riverglades","Fyldan - Darnassus","Gloria Femmel - Redridge Mountains","Kalsey Sanden - Redridge Mountains","Kelsey Yance - Stranglethorn Vale","Micha Yance - Hillsbrad Foothills","Miranda Turner - Riverglades","Nyalah Brightfire - Zephras Isle","Nyoma - Teldrassil","Paige - Alterac Mountains","Zerril Softbreeze - Zephras Isle"},H={"Aza'bek - The Barrens","Derak Nightfall - Hillsbrad Foothills","Fimbo Greasemitz - Riverglades","Kelsey Yance - Stranglethorn Vale","Naal Mistrunner - Thunder Bluff","Nyalah Brightfire - Zephras Isle","Otho Moji'ko - The Hinterlands","Qujo - The Hinterlands","Ronald Burch - Undercity","Tarban Hearthgrain - The Barrens","Wulan - Desolace","Xen'to - Orgrimmar","Zerril Softbreeze - Zephras Isle"}}},
    [21219]={v={A={"Derek Odds - Alterac Mountains","Emrul Riknussun - Ironforge","Erika Tate - Stormwind City","Fimbo Greasemitz - Riverglades","Fyldan - Darnassus","Gloria Femmel - Redridge Mountains","Kalsey Sanden - Redridge Mountains","Kelsey Yance - Stranglethorn Vale","Micha Yance - Hillsbrad Foothills","Miranda Turner - Riverglades","Nyalah Brightfire - Zephras Isle","Nyoma - Teldrassil","Paige - Alterac Mountains","Zerril Softbreeze - Zephras Isle"},H={"Aza'bek - The Barrens","Derak Nightfall - Hillsbrad Foothills","Fimbo Greasemitz - Riverglades","Kelsey Yance - Stranglethorn Vale","Naal Mistrunner - Thunder Bluff","Nyalah Brightfire - Zephras Isle","Otho Moji'ko - The Hinterlands","Qujo - The Hinterlands","Ronald Burch - Undercity","Tarban Hearthgrain - The Barrens","Wulan - Desolace","Xen'to - Orgrimmar","Zerril Softbreeze - Zephras Isle"}}},
    [21358]={v={A={"Stitch Pinwizzle - Riverglades","Vizzklick - Tanaris"},H={"Stitch Pinwizzle - Riverglades","Vizzklick - Tanaris"}}},
    [21371]={i={"Baron Geddon - Molten Core","Garr - Molten Core","Gehennas - Molten Core","Golemagg the Incinerator - Molten Core","Lucifron - Molten Core","Magmadar - Molten Core","Shazzrah - Molten Core"}},
    [21547]={d={"Dark Iron Slaver - Searing Gorge","Dark Iron Taskmaster - Searing Gorge","Dark Iron Watchman - Searing Gorge"}},
    [21548]={d={"Princess Tempestria - Winterspring","The Windreaver - Silithus"}},
    [21722]={q={A={"Festive Recipes - Moonglade"},H={"Festive Recipes - Moonglade"}},d={"World Drop"}},
    [21723]={q={A={"Festive Recipes - Moonglade"},H={"Festive Recipes - Moonglade"}},d={"World Drop"}},
    [21724]={d={"Small Rocket Recipes - Moonglade"}},
    [21725]={d={"Small Rocket Recipes - Moonglade"}},
    [21726]={d={"Small Rocket Recipes - Moonglade"}},
    [21727]={d={"Large Rocket Recipes - Moonglade"}},
    [21728]={d={"Large Rocket Recipes - Moonglade"}},
    [21729]={d={"Large Rocket Recipes - Moonglade"}},
    [21730]={d={"Cluster Rocket Recipes - Moonglade"}},
    [21731]={d={"Cluster Rocket Recipes - Moonglade"}},
    [21732]={d={"Cluster Rocket Recipes - Moonglade"}},
    [21733]={d={"Large Cluster Rocket Recipes - Moonglade"}},
    [21734]={d={"Large Cluster Rocket Recipes - Moonglade"}},
    [21735]={d={"Large Cluster Rocket Recipes - Moonglade"}},
    [21737]={q={A={"Cluster Launcher - Moonglade"},H={"Cluster Launcher - Moonglade"}},d={"World Drop"}},
    [21738]={q={A={"Firework Launcher - Moonglade"},H={"Firework Launcher - Moonglade"}},d={"World Drop"}},
    [22219]={v={A={"Lieutenant General Andorov - Ruins of Ahn'Qiraj"},H={"Lieutenant General Andorov - Ruins of Ahn'Qiraj"}}},
    [22220]={d={"Moam - Ruins of Ahn'Qiraj"},i={"Moam - Ruins of Ahn'Qiraj"}},
    [22221]={v={A={"Lieutenant General Andorov - Ruins of Ahn'Qiraj"},H={"Lieutenant General Andorov - Ruins of Ahn'Qiraj"}}},
    [22222]={d={"The Prophet Skeram - Temple of Ahn'Qiraj"},i={"The Prophet Skeram - Temple of Ahn'Qiraj"}},
    [22307]={v={A={"Crate of Enchanting Supplies - Redridge Mountains","Jessara Cordell - Stormwind City","Kania - Silithus","Nasalanna Windsinger - Zephras Isle","Tilli Thistlefuzz - Ironforge","Vaean - Darnassus"},H={"Crate of Enchanting Supplies - The Barrens","Kania - Silithus","Kithas - Orgrimmar","Leo Sarn - Silverpine Forest","Lilly - Silverpine Forest","Nasalanna Windsinger - Zephras Isle","Nata Dawnstrider - Thunder Bluff","Thaddeus Webb - Undercity"}}},
    [22308]={v={A={"Kania - Silithus"},H={"Kania - Silithus"}}},
    [22309]={d={"Magister Kalendris - Dire Maul West"},i={"Magister Kalendris - Dire Maul West"}},
    [22310]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [22312]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [22388]={d={"World Drop"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [22389]={d={"Ancient Core Hound - Molten Core","Anubisath Defender - Temple of Ahn'Qiraj","Anubisath Sentinel - Temple of Ahn'Qiraj","Firelord - Molten Core","Hive'Zara Wasp - Ruins of Ahn'Qiraj","Lava Elemental - Molten Core","Razzashi Broodwidow - Zul'Gurub","Risen Deathknight - Naxxramas"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [22390]={d={"Ancient Core Hound - Molten Core","Anubisath Defender - Temple of Ahn'Qiraj","Bony Construct - Naxxramas","Carrion Spinner - Naxxramas","Gurubashi Berserker - Zul'Gurub","Hive'Zara Wasp - Ruins of Ahn'Qiraj","Mad Servant - Zul'Gurub","Vekniss Guardian - Temple of Ahn'Qiraj"},i={"Nefarian - Blackwing Lair","Onyxia - Onyxia's Lair","Ragnaros - Molten Core"}},
    [22392]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [22683]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [22703]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [22704]={v={A={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"},H={"Argent Quartermaster Hasana - Tirisfal Glades","Argent Quartermaster Lightspark - Western Plaguelands","Quartermaster Miranda Breechlock - Eastern Plaguelands"}}},
    [22705]={v={A={"Duke Hydraxis - Azshara"},H={"Duke Hydraxis - Azshara"}}},
    [22729]={v={A={"Gelvas Grimegate - Elwynn Forest"},H={"Gelvas Grimegate - Elwynn Forest"}}},
    [22772]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [22773]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [22774]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [210178]={d={"Sneed - The Deadmines"}},
    [210709]={v={A={"Kzixx - Duskwood","Zixil - Hillsbrad Foothills"},H={"Kzixx - Duskwood","Zixil - Hillsbrad Foothills"}}},
    [210779]={v={A={"Elaine Compton - Stormwind City","Marcy Baker - Darnassus","Tamelyn Aldridge - Ironforge"},H={"Dokimi - Thunder Bluff","Gishah - Undercity","Jornah - Orgrimmar"}}},
    [211247]={v={A={"Elaine Compton - Stormwind City","Marcy Baker - Darnassus","Tamelyn Aldridge - Ironforge"},H={"Dokimi - Thunder Bluff","Gishah - Undercity","Jornah - Orgrimmar"}},d={"Burning Blade Augur - Desolace"}},
    [212230]={v={A={"Elaine Compton - Stormwind City","Marcy Baker - Darnassus","Tamelyn Aldridge - Ironforge"},H={"Dokimi - Thunder Bluff","Gishah - Undercity","Jornah - Orgrimmar"}}},
    [215129]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215138]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215141]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215149]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215152]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215153]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215155]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215156]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215163]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215367]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215368]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215369]={v={A={"Elynna - Darnassus"},H={"Borya - Orgrimmar"}},d={"Skeletal Fiend - Duskwood"}},
    [215370]={v={A={"Elynna - Darnassus"},H={"Borya - Orgrimmar"}},d={"Shadowhide Darkweaver - Redridge Mountains"}},
    [215383]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215384]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215422]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215423]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215424]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215429]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215431]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215432]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [215433]={v={A={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"},H={"Ziri \"The Wrench\" Littlesprocket - Gnomeregan"}}},
    [217244]={v={A={"Vizzklick - Tanaris"},H={"Vizzklick - Tanaris"}}},
    [217249]={d={"World Drop"}},
    [217251]={d={"World Drop"}},
    [217254]={d={"World Drop"}},
    [217258]={v={A={"Super-Seller 680 - Desolace","Xizk Goodstitch - Stranglethorn Vale"},H={"Super-Seller 680 - Desolace","Xizk Goodstitch - Stranglethorn Vale"}}},
    [217260]={d={"World Drop"}},
    [217262]={d={"World Drop"}},
    [217264]={d={"World Drop"}},
    [217266]={d={"Large Solid Chest - Scarlet Monastery"}},
    [217271]={v={A={"Pratt McGrubben - Feralas"},H={"Jangdor Swiftstrider - Feralas"}},d={"World Drop"}},
    [217274]={q={A={"The Origins of Smithing - Stormwind City"},H={}}},
    [217276]={d={"Scarlet Protector - Scarlet Monastery"}},
    [217278]={d={"World Drop"}},
    [217280]={v={A={"Krinkle Goodsteel - Tanaris"},H={"Krinkle Goodsteel - Tanaris"}}},
    [217282]={v={A={"Zarena Cromwind - Stranglethorn Vale"},H={"Zarena Cromwind - Stranglethorn Vale"}}},
    [217284]={d={"World Drop"}},
    [217286]={d={"World Drop"}},
    [217399]={v={A={"Elaine Compton - Stormwind City","Marcy Baker - Darnassus","Tamelyn Aldridge - Ironforge"},H={"Dokimi - Thunder Bluff","Gishah - Undercity","Jornah - Orgrimmar"}}},
    [221336]={v={A={"Maximillian \"The Greaser\" - Thousand Needles"},H={"Maximillian \"The Greaser\" - Thousand Needles"}}},
    [223163]={d={"Fel Interloper - Burning Steppes","Otherworldly Treasure - Location unknown"}},
    [227898]={v={A={"Blimo Gadgetspring - Azshara"},H={"Blimo Gadgetspring - Azshara"}}},
    [227899]={d={"Cliff Breaker - Azshara"}},
    [227901]={d={"Ribbly Screwspigot - Blackrock Depths"}},
    [227902]={v={A={"Plugger Spazzring - Blackrock Depths"},H={"Plugger Spazzring - Blackrock Depths"}}},
    [227903]={d={"Anvilrage Captain - Blackrock Depths"}},
    [227904]={d={"Anvilrage Marshal - Blackrock Depths"}},
    [227905]={d={"Azuregos - Azshara","Baron Rivendare - Stratholme","Darkmaster Gandling - Scholomance","General Drakkisath - Upper Blackrock Spire","Lord Kazzak - The Tainted Scar","Onyxia - Onyxia's Lair"}},
    [227906]={d={"Firebrand Grunt - Blackrock Spire"}},
    [227907]={d={"Firebrand Legionnaire - Blackrock Spire"}},
    [227908]={d={"Firegut Brute - Burning Steppes"}},
    [227910]={d={"Knot Thimblejack's Cache - Dire Maul North"}},
    [228114]={d={"Azuregos - Azshara","Baron Rivendare - Stratholme","Darkmaster Gandling - Scholomance","General Drakkisath - Upper Blackrock Spire","Lord Kazzak - The Tainted Scar","Onyxia - Onyxia's Lair"}},
    [228117]={d={"Azuregos - Azshara","Baron Rivendare - Stratholme","Darkmaster Gandling - Scholomance","General Drakkisath - Upper Blackrock Spire","Lord Kazzak - The Tainted Scar","Onyxia - Onyxia's Lair"}},
    [228119]={d={"King Mosh - Un'Goro Crater"}},
    [228120]={d={"King Mosh - Un'Goro Crater"}},
    [228121]={v={A={"Pix Xizzix - Stranglethorn Vale"},H={"Pix Xizzix - Stranglethorn Vale"}}},
    [228250]={d={"World Drop"}},
    [228276]={d={"Knot Thimblejack's Cache - Dire Maul North"}},
    [228301]={d={"Knot Thimblejack's Cache - Dire Maul North"}},
    [228303]={v={A={"Shen'dralar Provisioner - Dire Maul"},H={"Shen'dralar Provisioner - Dire Maul"}}},
    [228309]={v={A={"Masat T'andr - Swamp of Sorrows"},H={"Masat T'andr - Swamp of Sorrows"}}},
    [228310]={d={"Azuregos - Azshara","Baron Rivendare - Stratholme","Darkmaster Gandling - Scholomance","General Drakkisath - Upper Blackrock Spire","Lord Kazzak - The Tainted Scar","Onyxia - Onyxia's Lair"}},
    [228312]={d={"Goraluk Anvilcrack - Upper Blackrock Spire"}},
    [228313]={v={A={"Magnus Frostwake - Western Plaguelands"},H={"Magnus Frostwake - Western Plaguelands"}},d={"World Drop"}},
    [228314]={d={"World Drop"}},
    [228315]={d={"World Drop"}},
    [228316]={d={"World Drop"}},
    [228317]={d={"World Drop"}},
    [228318]={d={"World Drop"}},
    [228319]={d={"Knot Thimblejack's Cache - Dire Maul North"}},
    [228477]={d={"Knot Thimblejack's Cache - Dire Maul North"}},
    [228979]={v={A={"Duke Hydraxis - Azshara"},H={"Duke Hydraxis - Azshara"}}},
    [228982]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [228993]={d={"World Drop"}},
    [232434]={v={A={"Chief Expeditionary Requisitioner Enkles - Silithus"},H={"Apothecary Quinard - Silithus"}}},
    [232437]={v={A={"Chief Expeditionary Requisitioner Enkles - Silithus"},H={"Apothecary Quinard - Silithus"}}},
    [232443]={v={A={"Chief Expeditionary Requisitioner Enkles - Silithus"},H={"Apothecary Quinard - Silithus"}}},
    [232610]={v={A={"Rin'wosho the Trader - Stranglethorn Vale"},H={"Rin'wosho the Trader - Stranglethorn Vale"}}},
    [236754]={v={A={"Gorn One Eye - Felwood"},H={"Gorn One Eye - Felwood"}},q={A={"Running Firewater - Azshara"},H={"Running Firewater - Azshara"}}},
    [238298]={d={"Grand Crusader Caldoran - Scarlet Enclave"}},
    [238299]={d={"Alexei the Beastlord - Scarlet Enclave","Grand Crusader Caldoran - Scarlet Enclave"}},
    [238300]={d={"Grand Crusader Caldoran - Scarlet Enclave","High Commander Beatrix - Scarlet Enclave"}},
    [238301]={d={"World Drop"}},
    [238302]={d={"World Drop"}},
    [238303]={d={"World Drop"}},
    [238304]={d={"World Drop"}},
    [238305]={d={"World Drop"}},
    [238306]={d={"Grand Crusader Caldoran - Scarlet Enclave"}},
    [238307]={d={"Alexei the Beastlord - Scarlet Enclave","Grand Crusader Caldoran - Scarlet Enclave"}},
    [238308]={d={"Grand Crusader Caldoran - Scarlet Enclave","High Commander Beatrix - Scarlet Enclave"}},
    [238309]={d={"World Drop"}},
    [238310]={d={"World Drop"}},
    [238311]={d={"World Drop"}},
    [238312]={d={"World Drop"}},
    [238313]={d={"World Drop"}},
    [238314]={d={"Grand Crusader Caldoran - Scarlet Enclave"}},
    [238315]={d={"Alexei the Beastlord - Scarlet Enclave","Grand Crusader Caldoran - Scarlet Enclave"}},
    [238316]={d={"Grand Crusader Caldoran - Scarlet Enclave","High Commander Beatrix - Scarlet Enclave"}},
    [238317]={d={"World Drop"}},
    [238318]={d={"World Drop"}},
    [238319]={d={"World Drop"}},
    [238320]={d={"World Drop"}},
    [238321]={d={"World Drop"}},
    [238322]={d={"Grand Crusader Caldoran - Scarlet Enclave"}},
    [238323]={d={"Alexei the Beastlord - Scarlet Enclave","Grand Crusader Caldoran - Scarlet Enclave"}},
    [238324]={d={"Grand Crusader Caldoran - Scarlet Enclave","High Commander Beatrix - Scarlet Enclave"}},
    [238325]={d={"World Drop"}},
    [238326]={d={"World Drop"}},
    [238327]={d={"World Drop"}},
    [238328]={d={"World Drop"}},
    [238329]={d={"World Drop"}},
    [249474]={d={"Coastal Frenzy - Darkshore","Vile Fin Tidehunter - Silverpine Forest"}},
    [249475]={d={"Dark Strand Cultist - Ashenvale"}},
    [249476]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249477]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249478]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249479]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249480]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249481]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249482]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249483]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249484]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249485]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249486]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"Mysterious Mysticism - Desolace"},H={"Mysterious Mysticism - Desolace"}}},
    [249487]={d={"Boulderfist Magus - Arathi Highlands"}},
    [249488]={d={"Mage Hunter - Desolace"}},
    [249489]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"Mysterious Mysticism - Desolace"},H={"Mysterious Mysticism - Desolace"}}},
    [249493]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249494]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249495]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249496]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249502]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249503]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249504]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249505]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249506]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249507]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249508]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249509]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249510]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249511]={d={"Firemane Scout - Dustwallow Marsh"}},
    [249512]={d={"Dustbelcher Ogre Mage - Badlands"}},
    [249513]={d={"Hatecrest Sorceress - Feralas"}},
    [249514]={d={"Deadwood Gardener - Felwood"}},
    [249515]={d={"Muculent Ooze - Un'Goro Crater"}},
    [249516]={d={"Spitelash Myrmidon - Azshara"}},
    [249519]={d={"Mor Grayhoof - Blackrock Spire"}},
    [249520]={d={"Pyroguard Emberseer - Upper Blackrock Spire"},i={"Pyroguard Emberseer - Upper Blackrock Spire"}},
    [249521]={d={"Mother Smolderweb - Lower Blackrock Spire"},i={"Mother Smolderweb - Lower Blackrock Spire"}},
    [249522]={d={"Flamekin Torcher - Burning Steppes"}},
    [249523]={d={"Spectral Tutor - Scholomance"},i={"Spectral Tutor - Scholomance"}},
    [249524]={d={"Thuzadin Acolyte - Stratholme"},i={"Maleki the Pallid - Stratholme","Nerub'enkan - Stratholme"}},
    [249525]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249526]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249529]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249530]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249532]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249534]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249535]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249536]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249537]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249538]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249539]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [249879]={d={"Frostmane Seer - Dun Morogh"}},
    [249880]={d={"Windshear Geomancer - Stonetalon Mountains"}},
    [249881]={d={"Torn Fin Oracle - Hillsbrad Foothills"}},
    [249882]={d={"Woodpaw Mystic - Feralas"}},
    [249883]={d={"Marsh Oracle - Swamp of Sorrows"}},
    [249884]={d={"Deadwind Ogre Mage - Deadwind Pass"}},
    [249885]={v={A={"Kalsey Sanden - Redridge Mountains"},H={"Aza'bek - The Barrens"}}},
    [249886]={v={A={"Kalsey Sanden - Redridge Mountains"},H={"Aza'bek - The Barrens"}}},
    [249887]={v={A={"Kalsey Sanden - Redridge Mountains"},H={"Aza'bek - The Barrens"}}},
    [249888]={v={A={"Kalsey Sanden - Redridge Mountains"},H={"Aza'bek - The Barrens"}}},
    [249889]={v={A={"Kalsey Sanden - Redridge Mountains"},H={"Aza'bek - The Barrens"}}},
    [249890]={v={A={"Kalsey Sanden - Redridge Mountains"},H={"Aza'bek - The Barrens"}}},
    [250173]={v={A={"Qia - Winterspring"},H={"Qia - Winterspring"}}},
    [250175]={d={"Monstrous Plaguebat - Eastern Plaguelands"}},
    [250176]={d={"Child of Tortolla - Mount Hyjal"}},
    [250177]={d={"Ghostfang Alpha - Mount Hyjal"}},
    [250178]={d={"Rabid Shardtooth - Winterspring"}},
    [250179]={q={A={"Now We're Cooking - Mount Hyjal"},H={"Now We're Cooking - Mount Hyjal"}}},
    [250180]={d={"Frostsaber Pride Watcher - Winterspring"}},
    [250181]={d={"Venomhide Ravasaur - Un'Goro Crater"}},
    [250182]={d={"Ashenvale Bear - Ashenvale"}},
    [250183]={d={"Various sources - The Shaper's Terrace"}},
    [250184]={d={"Bloodfen Lashtail - Dustwallow Marsh"}},
    [250185]={q={A={},H={"Changing Tastes - Excavation Site: Wetlands"}},d={"Young Stranglethorn Raptor - Stranglethorn Vale"}},
    [250186]={d={"Lost One Cook - Swamp of Sorrows"}},
    [250187]={d={"Mottled Raptor - Wetlands","Sunscale Screecher - The Barrens"}},
    [250188]={d={"Dire Condor - Redridge Mountains"}},
    [250189]={d={"Spitelash Enchantress - Azshara"}},
    [250363]={d={"Nether Sorceress - Desolace"}},
    [250364]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250365]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250366]={d={"Elder Finseer - Elwynn Forest","Murloc Forager - Elwynn Forest","Vile Fin Attacker - Tirisfal Glades","Vile Fin Muckdweller - Tirisfal Glades"}},
    [250367]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250368]={d={"Xavian Hellcaller - Ashenvale"}},
    [250369]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250370]={d={"Kolkar Centaur - Desolace"}},
    [250371]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250372]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250373]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250374]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250375]={d={"Venture Co. Hireling - Mulgore","Young Wendigo - Dun Morogh"}},
    [250376]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250377]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250378]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250379]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250380]={d={"Gnarlpine Gardener - Teldrassil","Kul Tiras Sailor - Durotar"}},
    [250381]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250382]={d={"Bloodfury Harpy - Stonetalon Mountains"}},
    [250383]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250384]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250385]={d={"Shadethicket Oracle - Ashenvale"}},
    [250386]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250387]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250388]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250389]={d={"Galak Mauler - Thousand Needles"}},
    [250976]={d={"Dustwind Harpy - Durotar","Kobold Geomancer - Elwynn Forest"}},
    [250977]={d={"Blackwood Totemic - Darkshore","Witchwing Windcaller - The Barrens"}},
    [250978]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250979]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"A New Need for Shadow Protection - Desolace"},H={"A New Need for Shadow Protection - Desolace"}}},
    [250980]={d={"Spitelash Screamer - Azshara"}},
    [250981]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250982]={d={"Bloodfeather Harpy - Teldrassil","Hatescreech - Teldrassil","Windfury Wind Witch - Mulgore","Windmistress Gaedress - Teldrassil"}},
    [250983]={d={"Raging Rot Hide - Silverpine Forest"}},
    [250984]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250985]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"A New Need for Shadow Protection - Desolace"},H={"A New Need for Shadow Protection - Desolace"}}},
    [250986]={d={"Northspring Roguefeather - Feralas"}},
    [250987]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250988]={d={"Gnarlpine Mystic - Teldrassil","Tirisfal Farmer - Tirisfal Glades"}},
    [250989]={d={"Stormscale Siren - Darkshore","Theramore Preserver - The Barrens"}},
    [250990]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250992]={d={"Vilebranch Witch Doctor - The Hinterlands"}},
    [250993]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250994]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250995]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250997]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250998]={v={A={"Nina Surefire - Redridge Mountains"},H={"Apothecary Durelle - The Barrens"}}},
    [250999]={v={A={"Maria Lumere - Stormwind City"},H={"Algernon - Undercity"}},q={A={"Gettin' Buzzed - Azshara"},H={"Gettin' Buzzed - Azshara"}}},
    [251335]={d={"Syndicate Watchman - Hillsbrad Foothills"}},
    [251336]={d={"Skeletal Warrior - Duskwood"}},
    [251337]={d={"Wrathtail Myrmidon - Ashenvale"}},
    [251338]={d={"Shadowhide Gnoll - Redridge Mountains"}},
    [251339]={d={"Grimtotem Bandit - Thousand Needles"}},
    [251340]={d={"World Drop"},i={"Bazzalan - Ragefire Chasm","Fel Steed - Shadowfang Keep","Gilnid - The Deadmines","Kresh - Wailing Caverns","Lord Cobrahn - Wailing Caverns","Rhahk'Zor - The Deadmines"}},
    [251341]={d={"World Drop"},i={"Captain Greenskin - The Deadmines","Kresh - Wailing Caverns","Sneed - The Deadmines"}},
    [251342]={d={"World Drop"},i={"Gilnid - The Deadmines","Oggleflint - Ragefire Chasm"}},
    [251343]={d={"World Drop"},i={"Bazzalan - Ragefire Chasm","Captain Greenskin - The Deadmines","Cookie - The Deadmines"}},
    [251344]={d={"World Drop"},i={"Bazzalan - Ragefire Chasm","Jergosh the Invoker - Ragefire Chasm","Taragaman the Hungerer - Ragefire Chasm"}},
    [251345]={d={"World Drop"},i={"Fenrus the Devourer - Shadowfang Keep","Lady Sarevess - Blackfathom Deeps","Lord Pythas - Wailing Caverns","Verdan the Everliving - Wailing Caverns"}},
    [251346]={d={"World Drop"},i={"Lady Sarevess - Blackfathom Deeps","Skum - Wailing Caverns","Targorr the Dread - The Stockade"}},
    [251347]={d={"World Drop"},i={"Archmage Arugal - Shadowfang Keep","Odo the Blindwatcher - Shadowfang Keep","Razorclaw the Butcher - Shadowfang Keep","Skum - Wailing Caverns"}},
    [251348]={d={"World Drop"},i={"Commander Springvale - Shadowfang Keep","Edwin VanCleef - The Deadmines","Fenrus the Devourer - Shadowfang Keep","Lord Pythas - Wailing Caverns","Razorclaw the Butcher - Shadowfang Keep","Targorr the Dread - The Stockade","Verdan the Everliving - Wailing Caverns","Wolf Master Nandos - Shadowfang Keep"}},
    [251349]={d={"World Drop"},i={"Edwin VanCleef - The Deadmines","Ghamoo-ra - Blackfathom Deeps","Targorr the Dread - The Stockade","Verdan the Everliving - Wailing Caverns"}},
    [251350]={d={"World Drop"},i={"Dextren Ward - The Stockade","Hamhock - The Stockade","Interrogator Vishas - Scarlet Monastery","Mekgineer Thermaplugg - Gnomeregan","Roogug - Razorfen Kraul"}},
    [251351]={d={"World Drop"},i={"Bazil Thredd - The Stockade","Bloodmage Thalnos - Scarlet Monastery","Mekgineer Thermaplugg - Gnomeregan","Old Serra'kis - Blackfathom Deeps","Overlord Ramtusk - Razorfen Kraul","Twilight Lord Kelris - Blackfathom Deeps","Viscous Fallout - Gnomeregan"}},
    [251352]={d={"World Drop"},i={"Aggem Thorncurse - Razorfen Kraul","Houndmaster Loksey - Scarlet Monastery","Twilight Lord Kelris - Blackfathom Deeps","Viscous Fallout - Gnomeregan"}},
    [251353]={d={"World Drop"},i={"Aggem Thorncurse - Razorfen Kraul","Aku'mai - Blackfathom Deeps","Crowd Pummeler 9-60 - Gnomeregan","Houndmaster Loksey - Scarlet Monastery","Interrogator Vishas - Scarlet Monastery","Lorgus Jett - Blackfathom Deeps","Twilight Lord Kelris - Blackfathom Deeps"}},
    [251354]={d={"World Drop"},i={"Agathelos the Raging - Razorfen Kraul","Death Speaker Jargba - Razorfen Kraul","Lorgus Jett - Blackfathom Deeps","Mekgineer Thermaplugg - Gnomeregan","Overlord Ramtusk - Razorfen Kraul"}},
    [251355]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251356]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251357]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251358]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251359]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251360]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Kresh - Wailing Caverns","Lord Cobrahn - Wailing Caverns","Rhahk'Zor - The Deadmines","Sneed - The Deadmines"},i={"Bazzalan - Ragefire Chasm"}},
    [251361]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Fel Steed - Shadowfang Keep","Kresh - Wailing Caverns"}},
    [251362]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Lord Cobrahn - Wailing Caverns","Oggleflint - Ragefire Chasm","Shadow Charger - Shadowfang Keep"}},
    [251363]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Mr. Smite - The Deadmines"}},
    [251364]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Cookie - The Deadmines","Lord Cobrahn - Wailing Caverns","Taragaman the Hungerer - Ragefire Chasm"}},
    [251365]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251366]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251367]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251368]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251369]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251370]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251371]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251372]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251373]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251374]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251375]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251376]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Aggem Thorncurse - Razorfen Kraul","Lorgus Jett - Blackfathom Deeps"}},
    [251377]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251378]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Aku'mai - Blackfathom Deeps","Old Serra'kis - Blackfathom Deeps"}},
    [251379]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Twilight Lord Kelris - Blackfathom Deeps"}},
    [251380]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Lady Sarevess - Blackfathom Deeps","Lord Serpentis - Wailing Caverns","Targorr the Dread - The Stockade"}},
    [251381]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Baron Silverlaine - Shadowfang Keep","Fenrus the Devourer - Shadowfang Keep","Lady Sarevess - Blackfathom Deeps"}},
    [251382]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Fenrus the Devourer - Shadowfang Keep","Wolf Master Nandos - Shadowfang Keep"}},
    [251383]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Commander Springvale - Shadowfang Keep"}},
    [251384]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}},d={"Verdan the Everliving - Wailing Caverns"}},
    [251385]={d={"Screeching Roguefeather - Thousand Needles"}},
    [251386]={d={"Syndicate Highwayman - Arathi Highlands","Syndicate Smuggler - Arathi Highlands"}},
    [251387]={d={"Slitherblade Naga - Desolace"}},
    [251388]={d={"Kurzen Jungle Fighter - Stranglethorn Vale"}},
    [251389]={d={"Dustbelcher Warrior - Badlands"}},
    [251390]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"Big, No, MASSIVE Iron Axes - Desolace"},H={"Big, No, MASSIVE Iron Axes - Desolace"}}},
    [251391]={d={"Crushridge Ogre - Alterac Mountains"}},
    [251392]={d={"Magram Necromancer - Shen'dralas","Outcast Necromancer - Desolace"}},
    [251393]={d={"Daggerspine Sorceress - Arathi Highlands"}},
    [251394]={d={"Stonevault Shaman - Badlands"}},
    [251395]={d={"Naga Explorer - Stranglethorn Vale"}},
    [251396]={d={"Witherbark Sadist - The Hinterlands"}},
    [251397]={d={"Southsea Pirate - Tanaris"}},
    [251398]={d={"World Drop"}},
    [251399]={d={"World Drop"},i={"Arcanist Doan - Scarlet Monastery","Sergeant Bly - Zul'Farrak"}},
    [251400]={d={"World Drop"}},
    [251401]={d={"World Drop"},i={"Arcanist Doan - Scarlet Monastery","Sergeant Bly - Zul'Farrak"}},
    [251402]={d={"World Drop"},i={"High Inquisitor Whitemane - Scarlet Monastery"}},
    [251403]={d={"World Drop"},i={"Atal'alarion - The Temple of Atal'Hakkar","Chief Ukorz Sandscalp - Zul'Farrak","Princess Theradras - Maraudon"}},
    [251404]={d={"World Drop"},i={"Lord Roccor - Blackrock Depths","Morphaz - The Temple of Atal'Hakkar","Razorlash - Maraudon","Witch Doctor Zum'rah - Zul'Farrak"}},
    [251405]={d={"World Drop"},i={"Noxxion - Maraudon"}},
    [251406]={d={"World Drop"},i={"Archaedas - Uldaman","Plugger Spazzring - Blackrock Depths","Shadowpriest Sezz'ziz - Zul'Farrak","Tinkerer Gizlock - Maraudon"}},
    [251407]={d={"World Drop"},i={"Chief Ukorz Sandscalp - Zul'Farrak","High Interrogator Gerstahn - Blackrock Depths","Houndmaster Grebmar - Blackrock Depths","Landslide - Maraudon","Pyromancer Loregrain - Blackrock Depths","Shade of Eranikus - The Temple of Atal'Hakkar"}},
    [251413]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251414]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251415]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251416]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251417]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251418]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251419]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251420]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251421]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251422]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251423]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251424]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251425]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251426]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251427]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251428]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251429]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251430]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251431]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251432]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251433]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251434]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251435]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251436]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251437]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251438]={d={"Highborne Apparition - Azshara","Highborne Lichling - Azshara"}},
    [251439]={d={"Dark Iron Lookout - Searing Gorge","Dark Iron Sentry - Searing Gorge","Dark Iron Taskmaster - Searing Gorge"}},
    [251440]={d={"Deadwood Gardener - Felwood","Deadwood Pathfinder - Felwood","Deadwood Warrior - Felwood"}},
    [251441]={d={"Blood Elf Reclaimer - Azshara"}},
    [251442]={d={"Jadefire Betrayer - Felwood","Jadefire Trickster - Felwood"}},
    [251443]={d={"Berserk Owlbeast - Winterspring","Crazed Owlbeast - Winterspring","Moontouched Owlbeast - Winterspring","Raging Owlbeast - Winterspring"}},
    [251444]={d={"Noxious Plaguebat - Eastern Plaguelands","Plaguebat - Eastern Plaguelands","Plaguehound - Eastern Plaguelands","Plaguehound Runt - Eastern Plaguelands"}},
    [251445]={d={"Scarlet Paladin - Western Plaguelands","Scarlet Priest - Western Plaguelands","Scarlet Sentinel - Western Plaguelands"}},
    [251446]={d={"Wormwing Ambusher - Mount Hyjal","Wormwing Harpy - Mount Hyjal","Wormwing Windwitch - Mount Hyjal","Zarrat Wormwing - Mount Hyjal"}},
    [251447]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251448]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251449]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251451]={d={"Bloodaxe Veteran - Blackrock Spire"},i={"Bloodaxe Veteran - Blackrock Spire"}},
    [251452]={d={"Gordok Brute - Dire Maul"},i={"Gordok Brute - Dire Maul"}},
    [251453]={d={"Legashi Summoner - Blackmaw Hold"}},
    [251454]={d={"Gogger Rock Keeper - Stonetalon Mountains"}},
    [251455]={d={"Dark Strand Enforcer - Ashenvale"}},
    [251456]={d={"Bleakheart Hellcaller - Ashenvale"}},
    [251457]={d={"Saltstone Crystalhide - Thousand Needles"}},
    [251458]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"Big, No, MASSIVE Iron Axes - Desolace"},H={"Big, No, MASSIVE Iron Axes - Desolace"}}},
    [251459]={d={"Mirefin Coastrunner - Dustwallow Marsh"}},
    [251460]={v={A={"Martha Wellsworth - Riverglades"},H={"Hamur - Riverglades"}},q={A={},H={"Step Two: More Rock - Riverglades"}}},
    [251461]={d={"Stonevault Bonesnapper - Badlands"}},
    [251462]={d={"Woodpaw Mongrel - Feralas"}},
    [251463]={d={"Lost One Hunter - Swamp of Sorrows"}},
    [251464]={d={"Gordunni Brute - Feralas"}},
    [251465]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251466]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251467]={d={"Anvilrage Soldier - Blackrock Depths"},i={"Anvilrage Soldier - Blackrock Depths"}},
    [251468]={v={A={"Pexmit - Mount Hyjal"},H={"Pexmit - Mount Hyjal"}},q={A={"Back to the Grind - Mount Hyjal"},H={}}},
    [251469]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [251470]={v={A={"Meilosh - Felwood"},H={"Meilosh - Felwood"}}},
    [251471]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [251526]={d={"Various sources - Redridge Mountains"}},
    [252761]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252762]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252763]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252764]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252765]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252766]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252767]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252768]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252769]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252770]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252771]={d={"World Drop"},i={"Kresh - Wailing Caverns","Lord Cobrahn - Wailing Caverns","Mr. Smite - The Deadmines","Rhahk'Zor - The Deadmines","Sneed - The Deadmines"}},
    [252772]={d={"World Drop"},i={"Kresh - Wailing Caverns","Lord Cobrahn - Wailing Caverns","Taragaman the Hungerer - Ragefire Chasm"}},
    [252773]={d={"World Drop"},i={"Captain Greenskin - The Deadmines","Fel Steed - Shadowfang Keep","Gilnid - The Deadmines","Mr. Smite - The Deadmines","Rhahk'Zor - The Deadmines"}},
    [252774]={d={"World Drop"},i={"Kresh - Wailing Caverns","Lord Cobrahn - Wailing Caverns","Oggleflint - Ragefire Chasm","Rethilgore - Shadowfang Keep"}},
    [252775]={d={"World Drop"},i={"Lord Cobrahn - Wailing Caverns","Taragaman the Hungerer - Ragefire Chasm"}},
    [252776]={d={"World Drop"},i={"Cookie - The Deadmines","Gilnid - The Deadmines","Mr. Smite - The Deadmines","Rhahk'Zor - The Deadmines"}},
    [252777]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Captain Greenskin - The Deadmines","Oggleflint - Ragefire Chasm"}},
    [252778]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Captain Greenskin - The Deadmines","Cookie - The Deadmines"}},
    [252779]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Kresh - Wailing Caverns","Mr. Smite - The Deadmines","Sneed - The Deadmines"}},
    [252780]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Bazzalan - Ragefire Chasm","Rhahk'Zor - The Deadmines"}},
    [252781]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Cookie - The Deadmines","Fel Steed - Shadowfang Keep"}},
    [252782]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Lady Anacondra - Wailing Caverns","Lord Cobrahn - Wailing Caverns"}},
    [252783]={v={A={"Bombus Finespindle - Ironforge","Jillian Tanner - Stormwind City","Nioma - The Hinterlands","Saenorion - Darnassus"},H={"Jangdor Swiftstrider - Feralas","Joseph Moore - Undercity","Mahu - Thunder Bluff","Tamar - Orgrimmar"}}},
    [252784]={v={A={"Bombus Finespindle - Ironforge","Jillian Tanner - Stormwind City","Nioma - The Hinterlands","Saenorion - Darnassus"},H={"Jangdor Swiftstrider - Feralas","Joseph Moore - Undercity","Mahu - Thunder Bluff","Tamar - Orgrimmar"}}},
    [252786]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252787]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252788]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252789]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252790]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252791]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252792]={d={"World Drop"},i={"Edwin VanCleef - The Deadmines","Fenrus the Devourer - Shadowfang Keep","Lord Serpentis - Wailing Caverns","Skum - Wailing Caverns"}},
    [252793]={d={"World Drop"},i={"Lord Serpentis - Wailing Caverns","Skum - Wailing Caverns","Wolf Master Nandos - Shadowfang Keep"}},
    [252794]={d={"World Drop"},i={"Edwin VanCleef - The Deadmines","Ghamoo-ra - Blackfathom Deeps","Mutanus the Devourer - Wailing Caverns","Razorclaw the Butcher - Shadowfang Keep","Targorr the Dread - The Stockade"}},
    [252795]={d={"World Drop"},i={"Baron Silverlaine - Shadowfang Keep","Edwin VanCleef - The Deadmines","Ghamoo-ra - Blackfathom Deeps","Lord Serpentis - Wailing Caverns","Skum - Wailing Caverns","Wolf Master Nandos - Shadowfang Keep"}},
    [252796]={d={"World Drop"},i={"Archmage Arugal - Shadowfang Keep","Edwin VanCleef - The Deadmines","Lady Sarevess - Blackfathom Deeps","Lord Pythas - Wailing Caverns","Lord Serpentis - Wailing Caverns"}},
    [252797]={d={"World Drop"},i={"Baron Silverlaine - Shadowfang Keep","Edwin VanCleef - The Deadmines","Lady Sarevess - Blackfathom Deeps","Verdan the Everliving - Wailing Caverns"}},
    [252798]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Lord Pythas - Wailing Caverns","Skum - Wailing Caverns"}},
    [252799]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Baron Silverlaine - Shadowfang Keep","Edwin VanCleef - The Deadmines","Lady Sarevess - Blackfathom Deeps","Lord Pythas - Wailing Caverns","Shadow Charger - Shadowfang Keep"}},
    [252800]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Ghamoo-ra - Blackfathom Deeps","Verdan the Everliving - Wailing Caverns"}},
    [252801]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Deathsworn Captain - Shadowfang Keep","Lord Pythas - Wailing Caverns","Verdan the Everliving - Wailing Caverns","Wolf Master Nandos - Shadowfang Keep"}},
    [252802]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Ghamoo-ra - Blackfathom Deeps"}},
    [252803]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Archmage Arugal - Shadowfang Keep","Commander Springvale - Shadowfang Keep","Edwin VanCleef - The Deadmines","Ghamoo-ra - Blackfathom Deeps","Lady Sarevess - Blackfathom Deeps","Shadow Charger - Shadowfang Keep","Targorr the Dread - The Stockade","Verdan the Everliving - Wailing Caverns"}},
    [252804]={d={"Shadowhorn Stag - Ashenvale"}},
    [252805]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252806]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252807]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252808]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252809]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252810]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252811]={v={A={"Nioma - The Hinterlands","Saenorion - Darnassus"},H={"Jangdor Swiftstrider - Feralas","Mahu - Thunder Bluff"}}},
    [252812]={v={A={"Nioma - The Hinterlands","Saenorion - Darnassus"},H={"Jangdor Swiftstrider - Feralas","Mahu - Thunder Bluff"}}},
    [252814]={d={"World Drop"},i={"Aku'mai - Blackfathom Deeps","Dextren Ward - The Stockade","Hamhock - The Stockade","Viscous Fallout - Gnomeregan"}},
    [252815]={d={"World Drop"}},
    [252816]={d={"World Drop"},i={"Bloodmage Thalnos - Scarlet Monastery","Kam Deepfury - The Stockade","Twilight Lord Kelris - Blackfathom Deeps"}},
    [252817]={d={"World Drop"},i={"Agathelos the Raging - Razorfen Kraul","Aggem Thorncurse - Razorfen Kraul","Hamhock - The Stockade","Houndmaster Loksey - Scarlet Monastery","Interrogator Vishas - Scarlet Monastery","Overlord Ramtusk - Razorfen Kraul"}},
    [252818]={d={"World Drop"},i={"Bazil Thredd - The Stockade","Bloodmage Thalnos - Scarlet Monastery"}},
    [252819]={d={"World Drop"},i={"Bloodmage Thalnos - Scarlet Monastery","Kam Deepfury - The Stockade","Roogug - Razorfen Kraul"}},
    [252820]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Bazil Thredd - The Stockade","Gelihast - Blackfathom Deeps","Old Serra'kis - Blackfathom Deeps","Twilight Lord Kelris - Blackfathom Deeps"}},
    [252821]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Lorgus Jett - Blackfathom Deeps","Twilight Lord Kelris - Blackfathom Deeps"}},
    [252822]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Bazil Thredd - The Stockade"}},
    [252823]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Aku'mai - Blackfathom Deeps","Gelihast - Blackfathom Deeps"}},
    [252824]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Death Speaker Jargba - Razorfen Kraul","Twilight Lord Kelris - Blackfathom Deeps"},i={"Gelihast - Blackfathom Deeps"}},
    [252825]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}},d={"Bazil Thredd - The Stockade","Gelihast - Blackfathom Deeps"}},
    [252826]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252827]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252828]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252829]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252830]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252831]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252832]={v={A={"Granny Finespindle - Ironforge"},H={}}},
    [252833]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"Leather Technique - Desolace"},H={"Leather Technique - Desolace"}}},
    [252834]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252836]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252837]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252838]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252839]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252840]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252841]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252842]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252843]={d={"World Drop"},i={"Amnennar the Coldbringer - Razorfen Downs","Herod - Scarlet Monastery","Revelosh - Uldaman"}},
    [252844]={d={"World Drop"},i={"Grimlok - Uldaman","Revelosh - Uldaman"}},
    [252845]={d={"World Drop"},i={"Arcanist Doan - Scarlet Monastery","High Inquisitor Fairbanks - Scarlet Monastery"}},
    [252846]={d={"World Drop"},i={"Tuten'kash - Razorfen Downs"}},
    [252847]={d={"World Drop"},i={"Arcanist Doan - Scarlet Monastery","Nekrum Gutchewer - Zul'Farrak"}},
    [252848]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252849]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252850]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252851]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252852]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252853]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252854]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252855]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252856]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252857]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252858]={d={"Highborne Apparition - Azshara"}},
    [252859]={d={"Dark Iron Taskmaster - Searing Gorge"}},
    [252860]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252861]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252862]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252863]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252864]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252865]={d={"Deadwood Shaman - Felwood"}},
    [252866]={d={"Deadwood Warrior - Felwood"}},
    [252867]={d={"World Drop"},i={"Witch Doctor Zum'rah - Zul'Farrak"}},
    [252868]={d={"World Drop"},i={"Morphaz - The Temple of Atal'Hakkar"}},
    [252869]={d={"World Drop"},i={"Archaedas - Uldaman","Hurley Blackbreath - Blackrock Depths","Theka the Martyr - Zul'Farrak"}},
    [252870]={d={"World Drop"},i={"Chief Ukorz Sandscalp - Zul'Farrak","Phalanx - Blackrock Depths","Princess Theradras - Maraudon"}},
    [252871]={d={"World Drop"},i={"Avatar of Hakkar - The Temple of Atal'Hakkar","Chief Ukorz Sandscalp - Zul'Farrak","Rotgrip - Maraudon"}},
    [252872]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252873]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252874]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252875]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252876]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252877]={v={A={"Pexmit - Mount Hyjal"},H={"Pexmit - Mount Hyjal"}},q={A={},H={"Leather for Inclement Weather - Mount Hyjal"}}},
    [252878]={d={"Primal Ooze - Un'Goro Crater"}},
    [252879]={d={"Entropic Beast - Felwood"}},
    [252880]={d={"Carrion Vulture - Western Plaguelands"}},
    [252881]={d={"Scarlet Hunter - Western Plaguelands"}},
    [252882]={d={"Scorching Elemental - Un'Goro Crater"}},
    [252883]={q={A={"Leather Technique - Desolace"},H={"Leather Technique - Desolace"}},d={"Shadowsworn Thug - Blasted Lands"}},
    [252884]={d={"Scourge Soldier - Eastern Plaguelands"}},
    [252885]={d={"Putrid Gargoyle - Eastern Plaguelands"}},
    [252886]={d={"Spitelash Battlemaster - Azshara"}},
    [252887]={d={"Flamekin Sprite - Burning Steppes"}},
    [252888]={d={"Blackrock Soldier - Burning Steppes"}},
    [252889]={d={"Sky Shadow - Deadwind Pass"}},
    [252890]={d={"Winterfall Den Watcher - Winterspring"}},
    [252891]={d={"Warpwood Treant - Dire Maul"},i={"Warpwood Treant - Dire Maul"}},
    [252892]={d={"Gordok Ogre-Mage - Feralas"}},
    [252893]={d={"Blackmaw Druid - Blackmaw Hold"}},
    [252894]={d={"Eldreth Seether - Dire Maul"}},
    [252895]={d={"Firebrand Invoker - Blackrock Spire"}},
    [252896]={d={"World Drop"},i={"Arcanist Doan - Scarlet Monastery","Glutton - Razorfen Downs","High Inquisitor Whitemane - Scarlet Monastery"}},
    [252897]={d={"World Drop"}},
    [252898]={d={"World Drop"},i={"High Inquisitor Fairbanks - Scarlet Monastery","Ragglesnout - Razorfen Downs"}},
    [252899]={d={"World Drop"}},
    [252900]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252901]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252902]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252903]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252904]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252905]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252906]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252907]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252908]={d={"Dunemaul Ogre - Tanaris"}},
    [252909]={d={"Rage Scar Yeti - Feralas"}},
    [252910]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252911]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252912]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252913]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252914]={d={"Ravasaur - Un'Goro Crater"}},
    [252915]={d={"Incendosaur - Searing Gorge"}},
    [252916]={d={"Groddoc Thunderer - Feralas"}},
    [252917]={d={"Swamp Talker - Swamp of Sorrows"}},
    [252918]={d={"World Drop"},i={"Pyromancer Loregrain - Blackrock Depths"}},
    [252919]={d={"World Drop"},i={"Chief Ukorz Sandscalp - Zul'Farrak","Gahz'rilla - Zul'Farrak","High Interrogator Gerstahn - Blackrock Depths","Lord Vyletongue - Maraudon","Nekrum Gutchewer - Zul'Farrak"}},
    [252920]={d={"World Drop"},i={"Antu'sul - Zul'Farrak","Morphaz - The Temple of Atal'Hakkar","Noxxion - Maraudon"}},
    [252921]={d={"World Drop"},i={"Archaedas - Uldaman","Chief Ukorz Sandscalp - Zul'Farrak","Lord Roccor - Blackrock Depths","Ribbly Screwspigot - Blackrock Depths"}},
    [252922]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252923]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252924]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252925]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252926]={d={"Jaedenar Adept - Felwood"}},
    [252927]={d={"Tar Creeper - Un'Goro Crater"}},
    [252928]={d={"Shadowsworn Cultist - Blasted Lands"}},
    [252929]={d={"Blood Elf Defender - Location unknown","Blood Elf Surveyor - Azshara"}},
    [252930]={d={"Skeletal Sorcerer - Western Plaguelands"}},
    [252931]={d={"Shadowsworn Adept - Blasted Lands"}},
    [252932]={d={"Spitelash Siren - Azshara"}},
    [252933]={v={A={"Pexmit - Mount Hyjal"},H={"Pexmit - Mount Hyjal"}},q={A={},H={"Leather for Inclement Weather - Mount Hyjal"}}},
    [252934]={d={"Unliving Mossflayer - Eastern Plaguelands"}},
    [252935]={d={"Plaguehound - Eastern Plaguelands"}},
    [252936]={d={"Deadwind Ogre Mage - Deadwind Pass"}},
    [252937]={d={"Crimson Battle Mage - Stratholme"}},
    [252938]={d={"World Drop"}},
    [252939]={d={"Blackhand Assassin - Blackrock Spire"},i={"Blackhand Assassin - Blackrock Spire"}},
    [252940]={d={"Spectral Researcher - Scholomance"}},
    [252941]={v={A={"Daniel Stitchsong - Redridge Mountains"},H={"Pawani - The Barrens"}}},
    [252942]={v={A={"Nioma - The Hinterlands"},H={"Jangdor Swiftstrider - Feralas"}}},
    [253665]={v={A={"Alexandra Bolero - Stormwind City","Antonio Bolero - Stormwind City","Basket of Textile Supplies - Redridge Mountains","Brienna Starglow - Feralas","Captured Servant of Azora - Redridge Mountains","Cowardly Crosby - Stranglethorn Vale","Dani'ill - Darnassus","Danielle Zipstitch - Duskwood","Darnall - Moonglade","Dominique Stefano - Alterac Mountains","Ellie Stonebrow - Ironforge","Elynna - Darnassus","Franklin Hamar - Redridge Mountains","Jennabink Powerseam - Wetlands","Lohgan Eva - Duskwood","Othesia Evengale - Zephras Isle","Outfitter Eric - Ironforge","Poranna Snowbraid - Ironforge","Rann Flamespinner - Loch Modan","Sheri Zipstitch - Duskwood","Stitch Pinwizzle - Riverglades","Taleen Shimmerthread - Zephras Isle","Valdaron - Darkshore","Vizzklick - Tanaris","Xizk Goodstitch - Stranglethorn Vale"},H={"Angela Ward - Undercity","Basket of Textile Supplies - The Barrens","Boramu - Thunder Bluff","Borya - Orgrimmar","Captured Servant of Azora - Redridge Mountains","Cowardly Crosby - Stranglethorn Vale","Darah - Orgrimmar","Darnall - Moonglade","Ghok'kah - Dustwallow Marsh","Jun'ha - Arathi Highlands","Mahu - Thunder Bluff","Mallen Swain - Hillsbrad Foothills","Millie Gregorian - Undercity","Othesia Evengale - Zephras Isle","Stitch Pinwizzle - Riverglades","Taleen Shimmerthread - Zephras Isle","Vizzklick - Tanaris","Wrahk - The Barrens","Xizk Goodstitch - Stranglethorn Vale","Yonada - The Barrens"}}},
    [253668]={v={A={"Alexandra Bolero - Stormwind City","Antonio Bolero - Stormwind City","Basket of Textile Supplies - Redridge Mountains","Brienna Starglow - Feralas","Captured Servant of Azora - Redridge Mountains","Cowardly Crosby - Stranglethorn Vale","Dani'ill - Darnassus","Danielle Zipstitch - Duskwood","Darnall - Moonglade","Dominique Stefano - Alterac Mountains","Ellie Stonebrow - Ironforge","Elynna - Darnassus","Franklin Hamar - Redridge Mountains","Jennabink Powerseam - Wetlands","Lohgan Eva - Duskwood","Othesia Evengale - Zephras Isle","Outfitter Eric - Ironforge","Poranna Snowbraid - Ironforge","Rann Flamespinner - Loch Modan","Sheri Zipstitch - Duskwood","Stitch Pinwizzle - Riverglades","Taleen Shimmerthread - Zephras Isle","Valdaron - Darkshore","Vizzklick - Tanaris","Xizk Goodstitch - Stranglethorn Vale"},H={"Angela Ward - Undercity","Basket of Textile Supplies - The Barrens","Boramu - Thunder Bluff","Borya - Orgrimmar","Captured Servant of Azora - Redridge Mountains","Cowardly Crosby - Stranglethorn Vale","Darah - Orgrimmar","Darnall - Moonglade","Ghok'kah - Dustwallow Marsh","Jun'ha - Arathi Highlands","Mahu - Thunder Bluff","Mallen Swain - Hillsbrad Foothills","Millie Gregorian - Undercity","Othesia Evengale - Zephras Isle","Stitch Pinwizzle - Riverglades","Taleen Shimmerthread - Zephras Isle","Vizzklick - Tanaris","Wrahk - The Barrens","Xizk Goodstitch - Stranglethorn Vale","Yonada - The Barrens"}}},
    [253890]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253892]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253894]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253896]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253898]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253900]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253902]={d={"World Drop"},i={"Captain Greenskin - The Deadmines","Cookie - The Deadmines","Kresh - Wailing Caverns","Lady Anacondra - Wailing Caverns","Lord Cobrahn - Wailing Caverns","Rethilgore - Shadowfang Keep","Rhahk'Zor - The Deadmines"}},
    [253904]={d={"World Drop"},i={"Cookie - The Deadmines","Mr. Smite - The Deadmines"}},
    [253906]={d={"World Drop"},i={"Cookie - The Deadmines","Jergosh the Invoker - Ragefire Chasm","Lord Cobrahn - Wailing Caverns","Mr. Smite - The Deadmines","Sneed - The Deadmines"}},
    [253908]={d={"World Drop"},i={"Gilnid - The Deadmines","Lord Cobrahn - Wailing Caverns","Sneed - The Deadmines"}},
    [253910]={d={"World Drop"},i={"Bazzalan - Ragefire Chasm","Gilnid - The Deadmines","Lady Anacondra - Wailing Caverns","Mr. Smite - The Deadmines","Rethilgore - Shadowfang Keep","Sneed - The Deadmines"}},
    [253912]={d={"World Drop"},i={"Bazzalan - Ragefire Chasm","Cookie - The Deadmines","Kresh - Wailing Caverns","Oggleflint - Ragefire Chasm","Rethilgore - Shadowfang Keep"}},
    [253914]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253916]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253918]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253920]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253922]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253924]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253926]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253928]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253930]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253932]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253934]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253936]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253938]={d={"World Drop"},i={"Fenrus the Devourer - Shadowfang Keep","Lord Pythas - Wailing Caverns","Lord Serpentis - Wailing Caverns","Mutanus the Devourer - Wailing Caverns","Odo the Blindwatcher - Shadowfang Keep","Razorclaw the Butcher - Shadowfang Keep","Targorr the Dread - The Stockade","Verdan the Everliving - Wailing Caverns"}},
    [253940]={d={"World Drop"},i={"Edwin VanCleef - The Deadmines","Fenrus the Devourer - Shadowfang Keep","Lord Serpentis - Wailing Caverns","Mutanus the Devourer - Wailing Caverns","Targorr the Dread - The Stockade"}},
    [253942]={d={"World Drop"},i={"Baron Silverlaine - Shadowfang Keep","Edwin VanCleef - The Deadmines","Lady Sarevess - Blackfathom Deeps","Lord Pythas - Wailing Caverns","Targorr the Dread - The Stockade","Verdan the Everliving - Wailing Caverns","Wolf Master Nandos - Shadowfang Keep"}},
    [253944]={d={"World Drop"},i={"Edwin VanCleef - The Deadmines","Lord Serpentis - Wailing Caverns","Razorclaw the Butcher - Shadowfang Keep","Wolf Master Nandos - Shadowfang Keep"}},
    [253946]={d={"World Drop"},i={"Fenrus the Devourer - Shadowfang Keep","Ghamoo-ra - Blackfathom Deeps","Lord Pythas - Wailing Caverns","Odo the Blindwatcher - Shadowfang Keep"}},
    [253948]={d={"World Drop"},i={"Lord Pythas - Wailing Caverns"}},
    [253950]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253952]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253954]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253956]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253958]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253960]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253962]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253964]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253966]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253968]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253970]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253972]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253974]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"I Need a Tailor - Desolace"},H={"I Need a Tailor - Desolace"}}},
    [253976]={d={"World Drop"},i={"Aku'mai - Blackfathom Deeps","Bazil Thredd - The Stockade","Bloodmage Thalnos - Scarlet Monastery","Electrocutioner 6000 - Gnomeregan","Houndmaster Loksey - Scarlet Monastery"}},
    [253978]={d={"World Drop"},i={"Aku'mai - Blackfathom Deeps","Bazil Thredd - The Stockade","Grubbis - Gnomeregan"}},
    [253980]={d={"World Drop"},i={"Aku'mai - Blackfathom Deeps","Charlga Razorflank - Razorfen Kraul","Hamhock - The Stockade","Kam Deepfury - The Stockade","Old Serra'kis - Blackfathom Deeps"}},
    [253982]={d={"World Drop"},i={"Houndmaster Loksey - Scarlet Monastery","Roogug - Razorfen Kraul","Twilight Lord Kelris - Blackfathom Deeps","Viscous Fallout - Gnomeregan"}},
    [253984]={d={"World Drop"},i={"Aggem Thorncurse - Razorfen Kraul","Gelihast - Blackfathom Deeps","Interrogator Vishas - Scarlet Monastery","Twilight Lord Kelris - Blackfathom Deeps"}},
    [253986]={d={"World Drop"},i={"Lorgus Jett - Blackfathom Deeps","Overlord Ramtusk - Razorfen Kraul","Twilight Lord Kelris - Blackfathom Deeps"}},
    [253988]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253990]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253992]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253994]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253996]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [253998]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254000]={d={"Gravelsnout Surveyor - Thousand Needles"}},
    [254014]={d={"Witherbark Troll - Arathi Highlands"}},
    [254016]={d={"Slitherblade Sea Witch - Desolace"}},
    [254018]={d={"Bloodscalp Mystic - Stranglethorn Vale"}},
    [254020]={d={"Mirefin Murloc - Dustwallow Marsh"}},
    [254022]={d={"Saltscale Oracle - Stranglethorn Vale"}},
    [254024]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254026]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254028]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254030]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254032]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254034]={d={"Dustbelcher Mystic - Badlands"}},
    [254036]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254038]={d={"World Drop"},i={"Arcanist Doan - Scarlet Monastery"}},
    [254040]={d={"World Drop"},i={"High Inquisitor Whitemane - Scarlet Monastery"}},
    [254042]={d={"World Drop"},i={"Obsidian Sentinel - Uldaman"}},
    [254044]={d={"World Drop"},i={"Obsidian Sentinel - Uldaman"}},
    [254046]={d={"World Drop"},i={"Grimlok - Uldaman"}},
    [254048]={d={"World Drop"},i={"High Inquisitor Whitemane - Scarlet Monastery"}},
    [254050]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254052]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254054]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254056]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254058]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254060]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254062]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254064]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254066]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254068]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254070]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254072]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254074]={d={"Haldarr Trickster - Azshara"}},
    [254076]={d={"Inferno Elemental - Searing Gorge"}},
    [254078]={d={"Vilebranch Soothsayer - The Hinterlands"}},
    [254080]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254082]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254084]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254086]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254088]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254090]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254092]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254094]={d={"Elder Rage Scar - Feralas"}},
    [254096]={d={"World Drop"},i={"Chief Ukorz Sandscalp - Zul'Farrak"}},
    [254098]={d={"World Drop"},i={"Antu'sul - Zul'Farrak","Hurley Blackbreath - Blackrock Depths","Rotgrip - Maraudon"}},
    [254100]={d={"World Drop"},i={"Antu'sul - Zul'Farrak","Chief Ukorz Sandscalp - Zul'Farrak","Fineous Darkvire - Blackrock Depths","High Interrogator Gerstahn - Blackrock Depths","Nekrum Gutchewer - Zul'Farrak","Pyromancer Loregrain - Blackrock Depths"}},
    [254102]={d={"World Drop"},i={"Jammal'an the Prophet - The Temple of Atal'Hakkar","Noxxion - Maraudon","Princess Theradras - Maraudon","Ribbly Screwspigot - Blackrock Depths","Theka the Martyr - Zul'Farrak"}},
    [254104]={d={"World Drop"},i={"Chief Ukorz Sandscalp - Zul'Farrak","Jammal'an the Prophet - The Temple of Atal'Hakkar","Witch Doctor Zum'rah - Zul'Farrak"}},
    [254106]={d={"World Drop"},i={"Antu'sul - Zul'Farrak","Chief Ukorz Sandscalp - Zul'Farrak","Landslide - Maraudon","Lord Roccor - Blackrock Depths","Tinkerer Gizlock - Maraudon"}},
    [254108]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254110]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254112]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254114]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254116]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254118]={v={A={"Mivin Shadowweave - Redridge Mountains"},H={"Jim'bek - The Barrens"}}},
    [254120]={d={"Skeletal Terror - Western Plaguelands"}},
    [254122]={d={"Suffering Highborne - Winterspring"}},
    [254124]={v={A={"Pexmit - Mount Hyjal"},H={"Pexmit - Mount Hyjal"}},q={A={},H={"Threading a Solution - Mount Hyjal"}}},
    [254126]={d={"Irontree Stomper - Felwood"}},
    [254128]={d={"Dreadmaul Warlock - Blasted Lands"}},
    [254130]={d={"Plague Ravager - Eastern Plaguelands"}},
    [254132]={d={"Tortured Druid - Silithus"}},
    [254134]={v={A={"Dala Fairmaw - Mount Hyjal"},H={"Dala Fairmaw - Mount Hyjal"}}},
    [254136]={d={"Withered Protector - Felwood"}},
    [254138]={d={"Searing Ghoul - Western Plaguelands"}},
    [254140]={d={"Venom Belcher - Stratholme"},i={"Venom Belcher - Stratholme"}},
    [254681]={d={"Maraudine Stormer - Desolace"}},
    [254682]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"I Need a Tailor - Desolace"},H={"I Need a Tailor - Desolace"}}},
    [254684]={d={"Firemane Flamecaller - Dustwallow Marsh"}},
    [254685]={d={"Glassweb Spider - Searing Gorge"}},
    [254686]={d={"Hatecrest Serpent Guard - Feralas"}},
    [255723]={d={"Syndicate Mercenary - Arathi Highlands"}},
    [255724]={d={"Defias Enchanter - Duskwood"}},
    [255725]={d={"Gordunni Shaman - Feralas"}},
    [255726]={d={"Shadowforge Tunneler - Badlands"}},
    [255727]={d={"Syndicate Sentry - Alterac Mountains"}},
    [255728]={d={"Lost One Muckdweller - Swamp of Sorrows"}},
    [255729]={v={A={"Pexmit - Mount Hyjal"},H={"Pexmit - Mount Hyjal"}},q={A={},H={"A Rest Without Pain - Mount Hyjal"}}},
    [255730]={d={"Scarlet Trainee - Scarlet Monastery"},i={"Herod - Scarlet Monastery"}},
    [255731]={q={A={"Transmuted Tincture - Azshara"},H={"Transmuted Tincture - Azshara"}}},
    [263511]={q={A={"Restocking the Larders - Zephras Isle"},H={"Restocking the Larders - Zephras Isle"}}},
    [263513]={q={A={"Crab Season - Zephras Isle"},H={"Crab Season - Zephras Isle"}}},
    [264201]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264202]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264203]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264204]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264205]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264206]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264207]={d={"Scarlet Scout - Tirisfal Glades"}},
    [264208]={d={"Dark Iron Demolitionist - Wetlands","Dragonmaw Saboteur - Excavation Site: Wetlands"}},
    [264209]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264210]={d={"Venture Co. Miner - Stranglethorn Vale"}},
    [264211]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264212]={d={"Boulderfist Shaman - Arathi Highlands"}},
    [264213]={d={"Shadowforge Geologist - Uldaman"}},
    [264214]={d={"Dark Iron Geologist - Searing Gorge"}},
    [264215]={d={"Wastewander Thief - Tanaris"}},
    [264216]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264217]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264218]={d={"Jade Ooze - The Hinterlands"}},
    [264219]={d={"Dunemaul Brute - Tanaris"}},
    [264220]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264221]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264222]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264223]={d={"Thaurissan Firewalker - Burning Steppes"}},
    [264224]={d={"Firegut Ogre - Burning Steppes"}},
    [264225]={d={"Deadwind Warlock - Deadwind Pass"}},
    [264226]={d={"Scourge Guard - Eastern Plaguelands"}},
    [264227]={d={"Abomination - Eastern Plaguelands"}},
    [264228]={d={"Jaedenar Legionnaire - Felwood"}},
    [264229]={d={"Spectral Tutor - Scholomance"},i={"Spectral Tutor - Scholomance"}},
    [264230]={d={"Crimson Inquisitor - Stratholme"}},
    [264231]={d={"Blackmaw Headhunter - Azshara","Blackmaw Headhunter - Blackmaw Hold"}},
    [264232]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264233]={v={A={"Pexmit - Mount Hyjal"},H={"Pexmit - Mount Hyjal"}},q={A={"Itching for a Fixing - Mount Hyjal"},H={}}},
    [264234]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264235]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [264237]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [269901]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"Gizmo for Warug - Desolace"},H={"Gizmo for Warug - Desolace"}}},
    [269903]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}},q={A={"Gizmo for Warug - Desolace"},H={"Gizmo for Warug - Desolace"}}},
    [273085]={d={"Rath'mael - Ruins of Lordaeron"},i={"Rath'mael - Ruins of Lordaeron"}},
    [273086]={d={"Gilnid - The Deadmines"},i={"Gilnid - The Deadmines"}},
    [273087]={d={"Lord Serpentis - Wailing Caverns"},i={"Lord Serpentis - Wailing Caverns"}},
    [273092]={d={"Sneed - The Deadmines"}},
    [273096]={d={"Razorclaw the Butcher - Shadowfang Keep"}},
    [273097]={d={"Relic Guardian - Excavation Site: Wetlands"},i={"Relic Guardian - Excavation Site: Wetlands"}},
    [273098]={d={"Lady Anacondra - Wailing Caverns"},i={"Lady Anacondra - Wailing Caverns"}},
    [273099]={d={"Unstable Sentinel - City of Dalaran"}},
    [273101]={d={"Slavecrusher Grox - Krol'dok Stronghold"}},
    [273102]={d={"Cookie - The Deadmines"},i={"Cookie - The Deadmines"}},
    [273103]={d={"Charlga Razorflank - Razorfen Kraul","Rath'mael - Ruins of Lordaeron","Shade of the Archmage - City of Dalaran"},i={"Charlga Razorflank - Razorfen Kraul"}},
    [273105]={d={"Commander Springvale - Shadowfang Keep"},i={"Commander Springvale - Shadowfang Keep"}},
    [273106]={d={"Shadetooth - Excavation Site: Wetlands"},i={"Shadetooth - Excavation Site: Wetlands"}},
    [273109]={d={"Houndmaster Loksey - Scarlet Monastery","The Beast - Upper Blackrock Spire"},i={"Houndmaster Loksey - Scarlet Monastery","The Beast - Upper Blackrock Spire"}},
    [273112]={d={"Ras Frostwhisper - Scholomance"},i={"Ras Frostwhisperer - Scholomance"}},
    [273113]={d={"Golem Lord Argelmach - Blackrock Depths"},i={"Golem Lord Argelmach - Blackrock Depths"}},
    [273115]={d={"Quartermaster Zigris - Lower Blackrock Spire"},i={"Quartermaster Zigris - Lower Blackrock Spire"}},
    [273116]={d={"Nanaya - The Shaper's Terrace"}},
    [273117]={d={"Ezra Grimm - Stratholme"}},
    [273118]={d={"Doctor Theolen Krastinov - Scholomance"}},
    [273119]={d={"Jammal'an the Prophet - The Temple of Atal'Hakkar"},i={"Jammal'an the Prophet - The Temple of Atal'Hakkar"}},
    [273120]={d={"Tendris Warpwood - Dire Maul West"}},
    [273121]={d={"Vectus - Scholomance"}},
    [273122]={d={"Ambassador Flamelash - Blackrock Depths"},i={"Ambassador Flamelash - Blackrock Depths"}},
    [273124]={d={"Baroness Anastari - Stratholme"},i={"Baroness Anastari - Stratholme"}},
    [273141]={d={"Gelihast - Blackfathom Deeps"},i={"Gelihast - Blackfathom Deeps"}},
    [273952]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273953]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273954]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273955]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273956]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273957]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273958]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273959]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273960]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273961]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273962]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273963]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273964]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273965]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273966]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273967]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273968]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273969]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273970]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273971]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273972]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273973]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273974]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273975]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273976]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273977]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273978]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273979]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273980]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273981]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273982]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273983]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273984]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273985]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273986]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273987]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273988]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273989]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273990]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273991]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273992]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273993]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273994]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273995]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273996]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273997]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273998]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [273999]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274000]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274001]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274002]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274003]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274004]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274005]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274006]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274007]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274008]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274009]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274010]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274011]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274012]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274013]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274014]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274015]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274016]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274017]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274018]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274019]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [274049]={d={"Crowd Pummeler 9-60 - Gnomeregan"},i={"Crowd Pummeler 9-60 - Gnomeregan"}},
    [274389]={q={A={"Choice Ammunition - Mount Hyjal"},H={"Choice Ammunition - Mount Hyjal"}}},
    [274390]={q={A={"Choice Ammunition - Mount Hyjal"},H={"Choice Ammunition - Mount Hyjal"}}},
    [274391]={q={A={"Dust to Dust - Mount Hyjal"},H={"Dust to Dust - Mount Hyjal"}}},
    [274392]={q={A={"Dust to Dust - Mount Hyjal"},H={"Dust to Dust - Mount Hyjal"}}},
    [274393]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [274394]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [274395]={q={A={"Dust to Dust - Mount Hyjal"},H={"Dust to Dust - Mount Hyjal"}}},
    [274398]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [274399]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [274400]={q={A={"Dust to Dust - Mount Hyjal"},H={"Dust to Dust - Mount Hyjal"}}},
    [274401]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
    [274415]={v={A={"Dala Fairmaw - Mount Hyjal"},H={"Dala Fairmaw - Mount Hyjal"}}},
    [274424]={v={A={"Dala Fairmaw - Mount Hyjal"},H={"Dala Fairmaw - Mount Hyjal"}}},
    [274491]={v={A={"Gorhak - Desolace","Molkar - Desolace"},H={"Gorhak - Desolace","Molkar - Desolace"}}},
    [274972]={v={A={"Fimbo Greasemitz - Riverglades"},H={"Fimbo Greasemitz - Riverglades"}},q={A={"A Taste of the Sea - Riverglades"},H={"A Taste of the Sea - Riverglades"}}},
    [274977]={v={A={"Martha Wellsworth - Riverglades"},H={"Na'zok - Riverglades"}},q={A={"Paletusk Harvesting - Riverglades"},H={"Paletusk Harvesting - Riverglades"}}},
    [275580]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [275581]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [275582]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [275583]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [275584]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [275585]={v={A={"Mishta - Silithus"},H={"Mishta - Silithus"}}},
    [275586]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275587]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275588]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275589]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275590]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275591]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275592]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275593]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275594]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275595]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275596]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275597]={v={A={"Aendel Windspear - Silithus"},H={"Aendel Windspear - Silithus"}}},
    [275598]={v={A={"Vargus - Silithus"},H={"Vargus - Silithus"}}},
    [275599]={v={A={"Vargus - Silithus"},H={"Vargus - Silithus"}}},
    [275600]={v={A={"Vargus - Silithus"},H={"Vargus - Silithus"}}},
    [275601]={v={A={"Vargus - Silithus"},H={"Vargus - Silithus"}}},
    [275602]={v={A={"Vargus - Silithus"},H={"Vargus - Silithus"}}},
    [275603]={v={A={"Vargus - Silithus"},H={"Vargus - Silithus"}}},
    [276542]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [276543]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [276544]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [276545]={v={A={"Aisarra Nightmeadow - Mount Hyjal"},H={"Aisarra Nightmeadow - Mount Hyjal"}}},
    [276928]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276929]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276930]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276931]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276932]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276933]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276934]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276935]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276936]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276937]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276938]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276939]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276940]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276941]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276942]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276943]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276944]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276945]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276946]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276947]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276948]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276949]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276950]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276951]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276952]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276953]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276954]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276955]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276956]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276957]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276958]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276959]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276960]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276961]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276962]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276963]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276964]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276965]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276966]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276967]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276968]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276969]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276970]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276971]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276972]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276973]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276974]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276975]={v={A={"Vayn Moongaze - Zephras Isle"},H={"Vayn Moongaze - Zephras Isle"}}},
    [276976]={v={A={},H={"Sutara Plainstalker - Mulgore"}}},
    [276977]={v={A={},H={"Sutara Plainstalker - Mulgore"}}},
    [276978]={v={A={},H={"Sutara Plainstalker - Mulgore"}}},
    [276979]={v={A={},H={"Sutara Plainstalker - Mulgore"}}},
    [276980]={v={A={},H={"Sutara Plainstalker - Mulgore"}}},
    [276981]={v={A={},H={"Sutara Plainstalker - Mulgore"}}},
    [276982]={v={A={},H={"Sutara Plainstalker - Mulgore"}}},
    [276983]={v={A={},H={"Sutara Plainstalker - Mulgore"}}},
    [276984]={v={A={"Archmage Alvareaux - Alterac Mountains"},H={}}},
    [276985]={v={A={"Archmage Alvareaux - Alterac Mountains"},H={}}},
    [276986]={v={A={"Archmage Alvareaux - Alterac Mountains"},H={}}},
    [276987]={v={A={"Archmage Alvareaux - Alterac Mountains"},H={}}},
    [276988]={v={A={"Archmage Alvareaux - Alterac Mountains"},H={}}},
    [276989]={v={A={"Archmage Alvareaux - Alterac Mountains"},H={}}},
    [276990]={v={A={"Archmage Alvareaux - Alterac Mountains"},H={}}},
    [276991]={v={A={"Archmage Alvareaux - Alterac Mountains"},H={}}},
    [277470]={q={A={"Harvesting the Harvesters - Westfall"},H={}},d={"Decrepit Harvester - Tirisfal Glades"}},
    [277673]={q={A={"The Quarry's Smith - Dun Morogh"},H={"This Is Spinal Axe - Durotar"}}},
    [277716]={v={A={"Saenorion - Darnassus"},H={"Flakk - Durotar"}},q={A={},H={"Beasts of Thunder Ridge - Durotar"}}},
    [279295]={i={"Blackmaw Augur - The Barrow Deeps","Blackmaw Shaman - The Barrow Deeps","Crystal Revenant - The Barrow Deeps","Rotting Keeper - Hyjal Summit"}},
    [279296]={i={"Blackthorne Ranger - Hyjal Summit","Druid of the Claw - Hyjal Summit","Frostsaber - Hyjal Summit"}},
    [279297]={i={"Deepscar Brute - The Barrow Deeps","Deepscar Wendigo - The Barrow Deeps","Druid of the Claw - Hyjal Summit","Frost Giant - The Barrow Deeps"}},
    [279298]={i={"Blackmaw Hunter - The Barrow Deeps","Deepscar Brute - The Barrow Deeps","Legashi Warlock - The Barrow Deeps"}},
    [279299]={i={"Blackmaw Shaman - The Barrow Deeps","Rotting Keeper - Hyjal Summit"}},
    [279300]={i={"Blackmaw Warrior - The Barrow Deeps","Frostsaber - Hyjal Summit"}},
    [279301]={i={"Blackmaw Defender - The Barrow Deeps","Blackmaw Hunter - The Barrow Deeps","Blackmaw Warrior - The Barrow Deeps","Rime Elemental - The Barrow Deeps","Rotting Keeper - Hyjal Summit"}},
    [279302]={i={"Trash Loot - Hyjal Summit","Trash Loot - The Barrow Deeps"}},
    [279303]={i={"Crystal Revenant - The Barrow Deeps","Deepscar Wendigo - The Barrow Deeps","Doomed Naturalist - The Barrow Deeps"}},
    [279304]={i={"Legashi Spiritcaller - The Barrow Deeps","Trash Loot - Hyjal Summit"}},
    [279305]={i={"Deepscar Brute - The Barrow Deeps","Seeping Wretch - Hyjal Summit"}},
    [279306]={i={"Trash Loot - Hyjal Summit","Trash Loot - The Barrow Deeps"}},
    [279307]={i={"Blackmaw Defender - The Barrow Deeps","Legashi Warlock - The Barrow Deeps"}},
    [279308]={i={"Blackmaw Warrior - The Barrow Deeps","Forlorn Sentinel - The Barrow Deeps","Fungal Brute - The Barrow Deeps","Seeping Wretch - Hyjal Summit"}},
    [279309]={i={"Deathvenom Crawler - The Barrow Deeps","Fel Imp - The Barrow Deeps","Hoarfrost Revenant - The Barrow Deeps","Legashi Warlock - The Barrow Deeps"}},
    [279310]={i={"Crystal Revenant - The Barrow Deeps","Deepscar Brute - The Barrow Deeps"}},
    [279311]={i={"Trash Loot - The Barrow Deeps"}},
    [279312]={i={"Hoarfrost Revenant - The Barrow Deeps","Legashi Slayer - The Barrow Deeps","Rotting Keeper - Hyjal Summit"}},
    [279313]={i={"Blackmaw Ursa - The Barrow Deeps","Deepscar Seer - The Barrow Deeps","Legashi Spiritcaller - The Barrow Deeps","Legashi Warlock - The Barrow Deeps"}},
    [279314]={i={"Blackmaw Shaman - The Barrow Deeps","Deepfrost Matriarch - The Barrow Deeps"}},
    [279315]={i={"Blackthorne Ranger - Hyjal Summit","Deepscar Wendigo - The Barrow Deeps","Fel Imp - The Barrow Deeps"}},
    [279316]={i={"Blackmaw Totemic - The Barrow Deeps","Doomed Naturalist - The Barrow Deeps","Druid of the Claw - Hyjal Summit"}},
    [279317]={i={"Trash Loot - Hyjal Summit","Trash Loot - The Barrow Deeps"}},
    [279318]={i={"Doomed Naturalist - The Barrow Deeps","Druid of the Claw - Hyjal Summit","Frostsaber - Hyjal Summit"}},
    [279319]={i={"Blackmaw Defender - The Barrow Deeps","Blackmaw Warrior - The Barrow Deeps","Deathvenom Crawler - The Barrow Deeps","Deepscar Brute - The Barrow Deeps","Legashi Spiritcaller - The Barrow Deeps"}},
    [279320]={i={"Blackmaw Warrior - The Barrow Deeps","Blackthorne Ranger - Hyjal Summit","Legashi Spiritcaller - The Barrow Deeps"}},
    [279321]={i={"Trash Loot - The Barrow Deeps"}},
    [279322]={i={"Trash Loot - Hyjal Summit","Trash Loot - The Barrow Deeps"}},
    [280321]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [280322]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [280323]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [280325]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [280326]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [280327]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [280328]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [284870]={d={"Crushridge Warmonger - Alterac Mountains"}},
    [284871]={d={"Felguard Sentinel - Mount Hyjal","Mazzogore - Mount Hyjal"}},
    [285285]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [285286]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [285287]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [285288]={v={A={"Fritz Fizzle - Redridge Mountains"},H={"Fizzlefuse - The Barrens"}}},
    [285289]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [285290]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [285291]={v={A={"Stondry Darkhammer - Redridge Mountains"},H={"Gor'mak - The Barrens"}}},
    [286153]={d={"Recipe: Raw Plated Armorfish - Deadwind Pass"}},
    [288206]={d={"Fishing Bobber - Location unknown"}},
    [289560]={v={A={"Alynsia - Redridge Mountains"},H={"Beneris - The Barrens"}}},
}

TB.RECIPE_SOURCE_TARGETS = {}
TB.RECIPE_SOURCE_TARGETS[728]={}
TB.RECIPE_SOURCE_TARGETS[728]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[728]["Westfall Stew - Westfall"]={{m=1436,x=56.42,y=30.52}}
TB.RECIPE_SOURCE_TARGETS[2409]={}
TB.RECIPE_SOURCE_TARGETS[2409]["Trash Loot - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[2553]={}
TB.RECIPE_SOURCE_TARGETS[2553]["Searing Blade Cultist - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[2553]["Skum - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[2553]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[2598]={}
TB.RECIPE_SOURCE_TARGETS[2598]["Alliance Chest - Hillsbrad Foothills"]={{m=1424,x=30.20,y=43.45},{m=1424,x=31.29,y=56.30},{m=1424,x=36.63,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[2598]["Alliance Chest - Silverpine Forest"]={{m=1421,x=62.85,y=63.31}}
TB.RECIPE_SOURCE_TARGETS[2598]["Battered Chest - Redridge Mountains"]={{m=1433,x=18.20,y=27.02},{m=1433,x=9.92,y=64.12},{m=1433,x=24.61,y=84.56}}
TB.RECIPE_SOURCE_TARGETS[2598]["Battered Chest - Westfall"]={{m=1436,x=48.47,y=60.88},{m=1436,x=45.91,y=19.17},{m=1436,x=29.60,y=47.33}}
TB.RECIPE_SOURCE_TARGETS[2598]["Solid Chest - Wetlands"]={{m=1437,x=13.89,y=34.83},{m=1437,x=38.96,y=34.32},{m=1437,x=48.30,y=74.21}}
TB.RECIPE_SOURCE_TARGETS[2601]={}
TB.RECIPE_SOURCE_TARGETS[2601]["Deviate Venomwing - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[2601]["Hamhock - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[2697]={}
TB.RECIPE_SOURCE_TARGETS[2697]["Goretusk Liver Pie - Westfall"]={{m=1436,x=56.42,y=30.52}}
TB.RECIPE_SOURCE_TARGETS[2697]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[2698]={}
TB.RECIPE_SOURCE_TARGETS[2698]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[2699]={}
TB.RECIPE_SOURCE_TARGETS[2699]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[2699]["Redridge Goulash - Redridge Mountains"]={{m=1433,x=17.59,y=43.84}}
TB.RECIPE_SOURCE_TARGETS[2700]={}
TB.RECIPE_SOURCE_TARGETS[2700]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[2701]={}
TB.RECIPE_SOURCE_TARGETS[2701]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[2701]["Seasoned Wolf Kabobs - Duskwood"]={{m=1431,x=73.75,y=43.48}}
TB.RECIPE_SOURCE_TARGETS[2881]={}
TB.RECIPE_SOURCE_TARGETS[2881]["Jergosh the Invoker - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[2882]={}
TB.RECIPE_SOURCE_TARGETS[2882]["Evolving Ectoplasm - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[2882]["Razorclaw the Butcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[2883]={}
TB.RECIPE_SOURCE_TARGETS[2883]["Commander Springvale - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[2883]["Defias Pirate - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[2883]["Druid of the Fang - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[2889]={}
TB.RECIPE_SOURCE_TARGETS[2889]["Beer Basted Boar Ribs - Dun Morogh"]={{m=1426,x=46.83,y=52.36}}
TB.RECIPE_SOURCE_TARGETS[2889]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[3393]={}
TB.RECIPE_SOURCE_TARGETS[3393]["Trash Loot - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[3608]={}
TB.RECIPE_SOURCE_TARGETS[3608]["Aku'mai Snapjaw - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[3608]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[3609]={}
TB.RECIPE_SOURCE_TARGETS[3609]["Supplying the Front - Ironforge"]={{m=1455,x=48.64,y=42.48}}
TB.RECIPE_SOURCE_TARGETS[3610]={}
TB.RECIPE_SOURCE_TARGETS[3610]["Trash Loot - The Hall of Thanes"]={{m=1455,x=77.10,y=51.30}}
TB.RECIPE_SOURCE_TARGETS[3611]={}
TB.RECIPE_SOURCE_TARGETS[3611]["Deep Pool Threshfin - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[3611]["Kam Deepfury - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[3611]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[3678]={}
TB.RECIPE_SOURCE_TARGETS[3678]["Crocolisk Hunting - Loch Modan"]={{m=1432,x=81.76,y=61.66}}
TB.RECIPE_SOURCE_TARGETS[3678]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[3679]={}
TB.RECIPE_SOURCE_TARGETS[3679]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[3679]["Thelsamar Blood Sausages - Loch Modan"]={{m=1432,x=34.83,y=49.28}}
TB.RECIPE_SOURCE_TARGETS[3680]={}
TB.RECIPE_SOURCE_TARGETS[3680]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[3680]["Selling Fish - Redridge Mountains"]={{m=1433,x=22.63,y=47.38}}
TB.RECIPE_SOURCE_TARGETS[3681]={}
TB.RECIPE_SOURCE_TARGETS[3681]["Apprentice's Duties - Wetlands"]={{m=1437,x=8.55,y=55.74}}
TB.RECIPE_SOURCE_TARGETS[3681]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[3682]={}
TB.RECIPE_SOURCE_TARGETS[3682]["Keena - Arathi Highlands"]={{m=1417,x=74.09,y=32.73}}
TB.RECIPE_SOURCE_TARGETS[3682]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[3682]["Nerrist - Stranglethorn Vale"]={{m=1434,x=32.70,y=29.23}}
TB.RECIPE_SOURCE_TARGETS[3682]["Ormer's Revenge - Wetlands"]={{m=1437,x=38.18,y=50.89}}
TB.RECIPE_SOURCE_TARGETS[3683]={}
TB.RECIPE_SOURCE_TARGETS[3683]["Dusky Crab Cakes - Duskwood"]={{m=1431,x=73.75,y=43.48}}
TB.RECIPE_SOURCE_TARGETS[3683]["Kendor Kabonka - Stormwind City"]={{m=1453,x=77.47,y=52.69}}
TB.RECIPE_SOURCE_TARGETS[3734]={}
TB.RECIPE_SOURCE_TARGETS[3734]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[3734]["The Rescue - Hillsbrad Foothills"]={{m=1424,x=63.24,y=20.66}}
TB.RECIPE_SOURCE_TARGETS[3734]["Ulthaan - Ashenvale"]={{m=1440,x=50.01,y=66.64}}
TB.RECIPE_SOURCE_TARGETS[3735]={}
TB.RECIPE_SOURCE_TARGETS[3735]["Elixir of Pain - Hillsbrad Foothills"]={{m=1424,x=61.44,y=19.06}}
TB.RECIPE_SOURCE_TARGETS[3735]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[3735]["Zargh - The Barrens"]={{m=1413,x=52.62,y=29.84}}
TB.RECIPE_SOURCE_TARGETS[3736]={}
TB.RECIPE_SOURCE_TARGETS[3736]["Costly Menace - Hillsbrad Foothills"]={{m=1424,x=52.42,y=55.96}}
TB.RECIPE_SOURCE_TARGETS[3832]={}
TB.RECIPE_SOURCE_TARGETS[3832]["Trash Loot - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[3866]={}
TB.RECIPE_SOURCE_TARGETS[3866]["Trash Loot - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[3867]={}
TB.RECIPE_SOURCE_TARGETS[3867]["Trash Loot - Excavation Site: Wetlands"]={{m=1437,x=24.50,y=73.40}}
TB.RECIPE_SOURCE_TARGETS[3869]={}
TB.RECIPE_SOURCE_TARGETS[3869]["Ward Guardian - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[3870]={}
TB.RECIPE_SOURCE_TARGETS[3870]["Aggem Thorncurse - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[3872]={}
TB.RECIPE_SOURCE_TARGETS[3872]["Haunted Servitor - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[3873]={}
TB.RECIPE_SOURCE_TARGETS[3873]["Interrogator Vishas - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[3874]={}
TB.RECIPE_SOURCE_TARGETS[3874]["Archaedas - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[4293]={}
TB.RECIPE_SOURCE_TARGETS[4293]["Bleak Worg - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[4293]["Defias Pirate - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[4294]={}
TB.RECIPE_SOURCE_TARGETS[4294]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[4294]["Trash Loot - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[4296]={}
TB.RECIPE_SOURCE_TARGETS[4296]["Blackfathom Myrmidon - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[4296]["Trash Loot - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[4297]={}
TB.RECIPE_SOURCE_TARGETS[4297]["Commander Springvale - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[4297]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[4297]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[4299]={}
TB.RECIPE_SOURCE_TARGETS[4299]["Relic Guardian - Excavation Site: Wetlands"]={{m=1437,x=24.50,y=73.40}}
TB.RECIPE_SOURCE_TARGETS[4299]["Trash Loot - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[4300]={}
TB.RECIPE_SOURCE_TARGETS[4300]["Peacekeeper Security Suit - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[4300]["Tuten'kash - Razorfen Downs"]={{m=1413,x=50.91,y=92.88}}
TB.RECIPE_SOURCE_TARGETS[4345]={}
TB.RECIPE_SOURCE_TARGETS[4345]["Deviate Viper - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[4345]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[4345]["Searing Blade Enforcer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[4346]={}
TB.RECIPE_SOURCE_TARGETS[4346]["Jergosh the Invoker - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[4346]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[4347]={}
TB.RECIPE_SOURCE_TARGETS[4347]["Bjork - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[4347]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[4347]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[4348]={}
TB.RECIPE_SOURCE_TARGETS[4348]["Trash Loot - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[4349]={}
TB.RECIPE_SOURCE_TARGETS[4349]["Murkshallow Snapclaw - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[4349]["Shadowfang Moonwalker - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[4349]["Trash Loot - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[4350]={}
TB.RECIPE_SOURCE_TARGETS[4350]["Defias Prisoner - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[4350]["Razorfen Warden - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[4352]={}
TB.RECIPE_SOURCE_TARGETS[4352]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[4352]["Leprous Assistant - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[4354]={}
TB.RECIPE_SOURCE_TARGETS[4354]["Twilight Shadowmage - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[4355]={}
TB.RECIPE_SOURCE_TARGETS[4355]["Ghok'kah - Dustwallow Marsh"]={{m=1445,x=35.15,y=30.83}}
TB.RECIPE_SOURCE_TARGETS[4355]["Micha Yance - Hillsbrad Foothills"]={{m=1424,x=48.94,y=55.03}}
TB.RECIPE_SOURCE_TARGETS[4355]["Shadowforge Surveyor - Badlands"]={{m=1418,x=48.20,y=11.00}}
TB.RECIPE_SOURCE_TARGETS[4408]={}
TB.RECIPE_SOURCE_TARGETS[4408]["Alliance Chest - Hillsbrad Foothills"]={{m=1424,x=30.20,y=43.45},{m=1424,x=31.29,y=56.30},{m=1424,x=36.63,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[4408]["Alliance Chest - Silverpine Forest"]={{m=1421,x=62.85,y=63.31}}
TB.RECIPE_SOURCE_TARGETS[4408]["Battered Chest - Redridge Mountains"]={{m=1433,x=18.20,y=27.02},{m=1433,x=9.92,y=64.12},{m=1433,x=24.61,y=84.56}}
TB.RECIPE_SOURCE_TARGETS[4408]["Battered Chest - Westfall"]={{m=1436,x=48.47,y=60.88},{m=1436,x=45.91,y=19.17},{m=1436,x=29.60,y=47.33}}
TB.RECIPE_SOURCE_TARGETS[4408]["Large Battered Chest - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[4408]["Solid Chest - Wetlands"]={{m=1437,x=13.89,y=34.83},{m=1437,x=38.96,y=34.32},{m=1437,x=48.30,y=74.21}}
TB.RECIPE_SOURCE_TARGETS[4408]["Viktor the Vile - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[4409]={}
TB.RECIPE_SOURCE_TARGETS[4409]["Evolving Ectoplasm - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[4410]={}
TB.RECIPE_SOURCE_TARGETS[4410]["Lady Anacondra - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[4410]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[4410]["Searing Blade Enforcer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[4410]["Undead Dynamiter - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[4411]={}
TB.RECIPE_SOURCE_TARGETS[4411]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[4412]={}
TB.RECIPE_SOURCE_TARGETS[4412]["Captain Greenskin - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[4413]={}
TB.RECIPE_SOURCE_TARGETS[4413]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[4414]={}
TB.RECIPE_SOURCE_TARGETS[4414]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[4415]={}
TB.RECIPE_SOURCE_TARGETS[4415]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[4416]={}
TB.RECIPE_SOURCE_TARGETS[4416]["Archaedas - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[4416]["Trash Loot - Razorfen Downs"]={{m=1413,x=50.91,y=92.88}}
TB.RECIPE_SOURCE_TARGETS[4597]={}
TB.RECIPE_SOURCE_TARGETS[4597]["My First Real Potion - Westfall"]={{m=1436,x=42.83,y=72.76}}
TB.RECIPE_SOURCE_TARGETS[4597]["Wild Eyes - Silverpine Forest"]={{m=1421,x=53.43,y=12.59}}
TB.RECIPE_SOURCE_TARGETS[4597]["Wild Hearts - Silverpine Forest"]={{m=1421,x=53.46,y=13.43}}
TB.RECIPE_SOURCE_TARGETS[4609]={}
TB.RECIPE_SOURCE_TARGETS[4609]["Barbecued Buzzard Wings - Badlands"]={{m=1418,x=42.39,y=52.93}}
TB.RECIPE_SOURCE_TARGETS[4609]["Narj Deepslice - Arathi Highlands"]={{m=1417,x=45.54,y=47.61}}
TB.RECIPE_SOURCE_TARGETS[4609]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[4624]={}
TB.RECIPE_SOURCE_TARGETS[4624]["Liquid Stone - Badlands"]={{m=1418,x=25.82,y=44.24}}
TB.RECIPE_SOURCE_TARGETS[5083]={}
TB.RECIPE_SOURCE_TARGETS[5083]["Kodo Hide Bag - Thunder Bluff"]={{m=1456,x=44.39,y=44.70}}
TB.RECIPE_SOURCE_TARGETS[5482]={}
TB.RECIPE_SOURCE_TARGETS[5482]["Recipe of the Kaldorei - Teldrassil"]={{m=1438,x=57.12,y=61.30}}
TB.RECIPE_SOURCE_TARGETS[5483]={}
TB.RECIPE_SOURCE_TARGETS[5483]["Grimtak - Durotar"]={{m=1411,x=51.13,y=42.63}}
TB.RECIPE_SOURCE_TARGETS[5483]["Naluk - Riverglades"]={{m=2548,x=57.94,y=45.81}}
TB.RECIPE_SOURCE_TARGETS[5484]={}
TB.RECIPE_SOURCE_TARGETS[5484]["Wunna Darkmane - Mulgore"]={{m=1412,x=45.56,y=61.73}}
TB.RECIPE_SOURCE_TARGETS[5485]={}
TB.RECIPE_SOURCE_TARGETS[5485]["Laird - Darkshore"]={{m=1439,x=36.77,y=44.28}}
TB.RECIPE_SOURCE_TARGETS[5486]={}
TB.RECIPE_SOURCE_TARGETS[5486]["Easy Strider Living - Darkshore"]={{m=1439,x=37.69,y=40.66}}
TB.RECIPE_SOURCE_TARGETS[5486]["Tari'qa - The Barrens"]={{m=1413,x=51.68,y=30.04}}
TB.RECIPE_SOURCE_TARGETS[5487]={}
TB.RECIPE_SOURCE_TARGETS[5487]["Dig Rat Stew - The Barrens"]={{m=1413,x=55.31,y=31.79}}
TB.RECIPE_SOURCE_TARGETS[5488]={}
TB.RECIPE_SOURCE_TARGETS[5488]["Tari'qa - The Barrens"]={{m=1413,x=51.68,y=30.04}}
TB.RECIPE_SOURCE_TARGETS[5489]={}
TB.RECIPE_SOURCE_TARGETS[5489]["Ulthaan - Ashenvale"]={{m=1440,x=50.01,y=66.64}}
TB.RECIPE_SOURCE_TARGETS[5489]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[5528]={}
TB.RECIPE_SOURCE_TARGETS[5528]["Heldan Galesong - Darkshore"]={{m=1439,x=36.97,y=56.35}}
TB.RECIPE_SOURCE_TARGETS[5528]["Kriggon Talsone - Westfall"]={{m=1436,x=36.23,y=90.18}}
TB.RECIPE_SOURCE_TARGETS[5543]={}
TB.RECIPE_SOURCE_TARGETS[5543]["Commander Springvale - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[5543]["Evolving Ectoplasm - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[5543]["Fallenroot Hellcaller - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[5543]["Goblin Craftsman - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[5543]["Odo the Blindwatcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[5578]={}
TB.RECIPE_SOURCE_TARGETS[5578]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[5578]["Trash Loot - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[5640]={}
TB.RECIPE_SOURCE_TARGETS[5640]["Defias Profiteer - Westfall"]={{m=1436,x=43.47,y=66.76}}
TB.RECIPE_SOURCE_TARGETS[5640]["Hagrus - Orgrimmar"]={{m=1454,x=45.99,y=45.68}}
TB.RECIPE_SOURCE_TARGETS[5640]["Ranik - The Barrens"]={{m=1413,x=61.93,y=38.70}}
TB.RECIPE_SOURCE_TARGETS[5640]["Xandar Goodbeard - Loch Modan"]={{m=1432,x=82.47,y=63.35}}
TB.RECIPE_SOURCE_TARGETS[5642]={}
TB.RECIPE_SOURCE_TARGETS[5642]["Kor'geld - Orgrimmar"]={{m=1454,x=56.05,y=34.12}}
TB.RECIPE_SOURCE_TARGETS[5642]["Soolie Berryfizz - Ironforge"]={{m=1455,x=66.23,y=54.52}}
TB.RECIPE_SOURCE_TARGETS[5642]["Ulthir - Darnassus"]={{m=1457,x=55.84,y=24.47}}
TB.RECIPE_SOURCE_TARGETS[5642]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[5643]={}
TB.RECIPE_SOURCE_TARGETS[5643]["Hagrus - Orgrimmar"]={{m=1454,x=45.99,y=45.68}}
TB.RECIPE_SOURCE_TARGETS[5643]["Ulthir - Darnassus"]={{m=1457,x=55.84,y=24.47}}
TB.RECIPE_SOURCE_TARGETS[5643]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[5771]={}
TB.RECIPE_SOURCE_TARGETS[5771]["Andrew Hilbert - Silverpine Forest"]={{m=1421,x=43.22,y=40.66}}
TB.RECIPE_SOURCE_TARGETS[5771]["Defias Looter - Westfall"]={{m=1436,x=44.04,y=69.24},{m=1436,x=37.21,y=54.53},{m=1436,x=29.69,y=47.08}}
TB.RECIPE_SOURCE_TARGETS[5771]["Gina MacGregor - Westfall"]={{m=1436,x=57.64,y=54.05}}
TB.RECIPE_SOURCE_TARGETS[5771]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[5771]["Moonrage Tailor - Silverpine Forest"]={{m=1421,x=46.72,y=72.44}}
TB.RECIPE_SOURCE_TARGETS[5771]["Pyrewood Tailor - Silverpine Forest"]={{m=1421,x=46.55,y=72.39}}
TB.RECIPE_SOURCE_TARGETS[5771]["Valdaron - Darkshore"]={{m=1439,x=38.15,y=40.60}}
TB.RECIPE_SOURCE_TARGETS[5772]={}
TB.RECIPE_SOURCE_TARGETS[5772]["Amy Davenport - Redridge Mountains"]={{m=1433,x=24.04,y=47.32}}
TB.RECIPE_SOURCE_TARGETS[5772]["Borya - Orgrimmar"]={{m=1454,x=63.08,y=51.45}}
TB.RECIPE_SOURCE_TARGETS[5772]["Defias Renegade Mage - Westfall"]={{m=1436,x=36.93,y=82.64},{m=1436,x=37.36,y=75.23}}
TB.RECIPE_SOURCE_TARGETS[5772]["Hillsbrad Tailor - Hillsbrad Foothills"]={{m=1424,x=36.76,y=44.48}}
TB.RECIPE_SOURCE_TARGETS[5772]["Jennabink Powerseam - Wetlands"]={{m=1437,x=8.12,y=55.84}}
TB.RECIPE_SOURCE_TARGETS[5772]["Kiknikle - The Barrens"]={{m=1413,x=41.79,y=38.69}}
TB.RECIPE_SOURCE_TARGETS[5772]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[5772]["Millie Gregorian - Undercity"]={{m=1458,x=70.59,y=30.14}}
TB.RECIPE_SOURCE_TARGETS[5772]["Rann Flamespinner - Loch Modan"]={{m=1432,x=35.95,y=45.87}}
TB.RECIPE_SOURCE_TARGETS[5772]["Valdaron - Darkshore"]={{m=1439,x=38.15,y=40.60}}
TB.RECIPE_SOURCE_TARGETS[5772]["Wrahk - The Barrens"]={{m=1413,x=52.25,y=31.69}}
TB.RECIPE_SOURCE_TARGETS[5772]["Yonada - The Barrens"]={{m=1413,x=45.01,y=59.33}}
TB.RECIPE_SOURCE_TARGETS[5772]["Zixil - Hillsbrad Foothills"]={{m=1424,x=55.38,y=34.71}}
TB.RECIPE_SOURCE_TARGETS[5773]={}
TB.RECIPE_SOURCE_TARGETS[5773]["Dark Strand Voidcaller - Darkshore"]={{m=1439,x=56.27,y=25.92}}
TB.RECIPE_SOURCE_TARGETS[5773]["Defias Enchanter - Duskwood"]={{m=1431,x=21.47,y=73.02},{m=1431,x=50.43,y=77.36}}
TB.RECIPE_SOURCE_TARGETS[5773]["Grimtotem Geomancer - Thousand Needles"]={{m=1441,x=35.41,y=30.96},{m=1441,x=34.04,y=37.21}}
TB.RECIPE_SOURCE_TARGETS[5774]={}
TB.RECIPE_SOURCE_TARGETS[5774]["Trash Loot - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[5775]={}
TB.RECIPE_SOURCE_TARGETS[5775]["Shadowy Assassin - Hillsbrad Foothills"]={{m=1424,x=50.06,y=57.91}}
TB.RECIPE_SOURCE_TARGETS[5775]["Syndicate Spy - Alterac Mountains"]={{m=1416,x=60.76,y=43.88}}
TB.RECIPE_SOURCE_TARGETS[5775]["Theramore Infiltrator - Dustwallow Marsh"]={{m=1445,x=39.62,y=23.88},{m=1445,x=40.65,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[5786]={}
TB.RECIPE_SOURCE_TARGETS[5786]["Andrew Hilbert - Silverpine Forest"]={{m=1421,x=43.22,y=40.66}}
TB.RECIPE_SOURCE_TARGETS[5786]["Defias Squallshaper - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[5786]["Gina MacGregor - Westfall"]={{m=1436,x=57.64,y=54.05}}
TB.RECIPE_SOURCE_TARGETS[5786]["Mavralyn - Darkshore"]={{m=1439,x=37.00,y=41.20}}
TB.RECIPE_SOURCE_TARGETS[5786]["Theramore Marine - The Barrens"]={{m=1413,x=61.72,y=54.79}}
TB.RECIPE_SOURCE_TARGETS[5787]={}
TB.RECIPE_SOURCE_TARGETS[5787]["Andrew Hilbert - Silverpine Forest"]={{m=1421,x=43.22,y=40.66}}
TB.RECIPE_SOURCE_TARGETS[5787]["Captain Greenskin - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[5787]["Defias Pirate - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[5787]["Gina MacGregor - Westfall"]={{m=1436,x=57.64,y=54.05}}
TB.RECIPE_SOURCE_TARGETS[5787]["Mavralyn - Darkshore"]={{m=1439,x=37.00,y=41.20}}
TB.RECIPE_SOURCE_TARGETS[5787]["Theramore Preserver - The Barrens"]={{m=1413,x=61.80,y=54.93}}
TB.RECIPE_SOURCE_TARGETS[5788]={}
TB.RECIPE_SOURCE_TARGETS[5788]["Blixrez Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.25,y=77.54}}
TB.RECIPE_SOURCE_TARGETS[5788]["Captain Halyndor - Wetlands"]={{m=1437,x=15.45,y=23.61}}
TB.RECIPE_SOURCE_TARGETS[5788]["Christoph Jeffcoat - Hillsbrad Foothills"]={{m=1424,x=62.29,y=19.04}}
TB.RECIPE_SOURCE_TARGETS[5788]["Kurzen Commando - Stranglethorn Vale"]={{m=1434,x=45.93,y=7.90}}
TB.RECIPE_SOURCE_TARGETS[5788]["Micha Yance - Hillsbrad Foothills"]={{m=1424,x=48.94,y=55.03}}
TB.RECIPE_SOURCE_TARGETS[5789]={}
TB.RECIPE_SOURCE_TARGETS[5789]["Blackwater Deckhand - Arathi Highlands"]={{m=1417,x=32.80,y=81.99}}
TB.RECIPE_SOURCE_TARGETS[5789]["Blixrez Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.25,y=77.54}}
TB.RECIPE_SOURCE_TARGETS[5789]["Bloodsail Raider - Stranglethorn Vale"]={{m=1434,x=27.52,y=69.63},{m=1434,x=32.44,y=73.12}}
TB.RECIPE_SOURCE_TARGETS[5789]["Helenia Olden - Dustwallow Marsh"]={{m=1445,x=66.44,y=51.46}}
TB.RECIPE_SOURCE_TARGETS[5972]={}
TB.RECIPE_SOURCE_TARGETS[5972]["Deviate Shambler - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[5972]["Undead Excavator - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[5973]={}
TB.RECIPE_SOURCE_TARGETS[5973]["Hammon Karwn - Arathi Highlands"]={{m=1417,x=46.49,y=47.41}}
TB.RECIPE_SOURCE_TARGETS[5973]["Jandia - Thousand Needles"]={{m=1441,x=46.21,y=51.51}}
TB.RECIPE_SOURCE_TARGETS[5973]["Keena - Arathi Highlands"]={{m=1417,x=74.09,y=32.73}}
TB.RECIPE_SOURCE_TARGETS[5973]["Lardan - Ashenvale"]={{m=1440,x=34.79,y=49.84}}
TB.RECIPE_SOURCE_TARGETS[5973]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[5974]={}
TB.RECIPE_SOURCE_TARGETS[5974]["Houndmaster Loksey - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[6039]={}
TB.RECIPE_SOURCE_TARGETS[6039]["Kelsey Yance - Stranglethorn Vale"]={{m=1434,x=28.23,y=74.34}}
TB.RECIPE_SOURCE_TARGETS[6044]={}
TB.RECIPE_SOURCE_TARGETS[6044]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[6044]["Blackfathom Myrmidon - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[6044]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[6044]["Fel Ancient - City of Dalaran"]={{m=1421,x=69.60,y=46.10}}
TB.RECIPE_SOURCE_TARGETS[6047]={}
TB.RECIPE_SOURCE_TARGETS[6047]["Krinkle Goodsteel - Tanaris"]={{m=1446,x=51.46,y=28.81}}
TB.RECIPE_SOURCE_TARGETS[6053]={}
TB.RECIPE_SOURCE_TARGETS[6053]["Hula'mahi - The Barrens"]={{m=1413,x=51.39,y=30.20}}
TB.RECIPE_SOURCE_TARGETS[6053]["Kzixx - Duskwood"]={{m=1431,x=81.82,y=19.77}}
TB.RECIPE_SOURCE_TARGETS[6053]["Xandar Goodbeard - Loch Modan"]={{m=1432,x=82.47,y=63.35}}
TB.RECIPE_SOURCE_TARGETS[6054]={}
TB.RECIPE_SOURCE_TARGETS[6054]["Christoph Jeffcoat - Hillsbrad Foothills"]={{m=1424,x=62.29,y=19.04}}
TB.RECIPE_SOURCE_TARGETS[6054]["Harklan Moongrove - Ashenvale"]={{m=1440,x=50.84,y=67.00}}
TB.RECIPE_SOURCE_TARGETS[6055]={}
TB.RECIPE_SOURCE_TARGETS[6055]["Jeeda - Stonetalon Mountains"]={{m=1442,x=47.61,y=61.59}}
TB.RECIPE_SOURCE_TARGETS[6055]["Nandar Branson - Hillsbrad Foothills"]={{m=1424,x=50.93,y=57.10}}
TB.RECIPE_SOURCE_TARGETS[6056]={}
TB.RECIPE_SOURCE_TARGETS[6056]["Drovnar Strongbrew - Arathi Highlands"]={{m=1417,x=46.32,y=47.04}}
TB.RECIPE_SOURCE_TARGETS[6056]["Glyx Brewright - Stranglethorn Vale"]={{m=1434,x=28.14,y=78.11}}
TB.RECIPE_SOURCE_TARGETS[6057]={}
TB.RECIPE_SOURCE_TARGETS[6057]["Alchemist Pestlezugg - Tanaris"]={{m=1446,x=50.89,y=26.96}}
TB.RECIPE_SOURCE_TARGETS[6057]["Bronk - Feralas"]={{m=1444,x=76.06,y=43.28}}
TB.RECIPE_SOURCE_TARGETS[6057]["Glyx Brewright - Stranglethorn Vale"]={{m=1434,x=28.14,y=78.11}}
TB.RECIPE_SOURCE_TARGETS[6057]["Logannas - Feralas"]={{m=1444,x=32.67,y=44.03}}
TB.RECIPE_SOURCE_TARGETS[6068]={}
TB.RECIPE_SOURCE_TARGETS[6068]["Bliztik - Duskwood"]={{m=1431,x=18.04,y=54.36}}
TB.RECIPE_SOURCE_TARGETS[6068]["Montarr - Thousand Needles"]={{m=1441,x=45.15,y=50.79}}
TB.RECIPE_SOURCE_TARGETS[6068]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[6211]={}
TB.RECIPE_SOURCE_TARGETS[6211]["Deviate Guardian - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[6211]["Razorfen Groundshaker - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[6270]={}
TB.RECIPE_SOURCE_TARGETS[6270]["Borya - Orgrimmar"]={{m=1454,x=63.08,y=51.45}}
TB.RECIPE_SOURCE_TARGETS[6270]["Constance Brisboise - Tirisfal Glades"]={{m=1420,x=52.60,y=55.77}}
TB.RECIPE_SOURCE_TARGETS[6270]["Tharynn Bouden - Elwynn Forest"]={{m=1429,x=41.82,y=67.16}}
TB.RECIPE_SOURCE_TARGETS[6270]["Valdaron - Darkshore"]={{m=1439,x=38.15,y=40.60}}
TB.RECIPE_SOURCE_TARGETS[6270]["Wrahk - The Barrens"]={{m=1413,x=52.25,y=31.69}}
TB.RECIPE_SOURCE_TARGETS[6272]={}
TB.RECIPE_SOURCE_TARGETS[6272]["Andrew Hilbert - Silverpine Forest"]={{m=1421,x=43.22,y=40.66}}
TB.RECIPE_SOURCE_TARGETS[6272]["Drake Lindgren - Elwynn Forest"]={{m=1429,x=83.31,y=66.69}}
TB.RECIPE_SOURCE_TARGETS[6272]["Elynna - Darnassus"]={{m=1457,x=64.58,y=21.58}}
TB.RECIPE_SOURCE_TARGETS[6272]["Ranik - The Barrens"]={{m=1413,x=61.93,y=38.70}}
TB.RECIPE_SOURCE_TARGETS[6272]["Wrahk - The Barrens"]={{m=1413,x=52.25,y=31.69}}
TB.RECIPE_SOURCE_TARGETS[6274]={}
TB.RECIPE_SOURCE_TARGETS[6274]["Alexandra Bolero - Stormwind City"]={{m=1453,x=53.14,y=81.76}}
TB.RECIPE_SOURCE_TARGETS[6274]["Borya - Orgrimmar"]={{m=1454,x=63.08,y=51.45}}
TB.RECIPE_SOURCE_TARGETS[6274]["Gina MacGregor - Westfall"]={{m=1436,x=57.64,y=54.05}}
TB.RECIPE_SOURCE_TARGETS[6274]["Mallen Swain - Hillsbrad Foothills"]={{m=1424,x=61.90,y=20.98}}
TB.RECIPE_SOURCE_TARGETS[6274]["Yonada - The Barrens"]={{m=1413,x=45.01,y=59.33}}
TB.RECIPE_SOURCE_TARGETS[6275]={}
TB.RECIPE_SOURCE_TARGETS[6275]["Elynna - Darnassus"]={{m=1457,x=64.58,y=21.58}}
TB.RECIPE_SOURCE_TARGETS[6275]["Jennabink Powerseam - Wetlands"]={{m=1437,x=8.12,y=55.84}}
TB.RECIPE_SOURCE_TARGETS[6275]["Millie Gregorian - Undercity"]={{m=1458,x=70.59,y=30.14}}
TB.RECIPE_SOURCE_TARGETS[6275]["Ranik - The Barrens"]={{m=1413,x=61.93,y=38.70}}
TB.RECIPE_SOURCE_TARGETS[6275]["Rann Flamespinner - Loch Modan"]={{m=1432,x=35.95,y=45.87}}
TB.RECIPE_SOURCE_TARGETS[6275]["Sheri Zipstitch - Duskwood"]={{m=1431,x=75.68,y=45.57}}
TB.RECIPE_SOURCE_TARGETS[6325]={}
TB.RECIPE_SOURCE_TARGETS[6325]["Catherine Leland - Stormwind City"]={{m=1453,x=55.09,y=69.76}}
TB.RECIPE_SOURCE_TARGETS[6325]["Gretta Ganter - Dun Morogh"]={{m=1426,x=31.53,y=44.65}}
TB.RECIPE_SOURCE_TARGETS[6325]["Harn Longcast - Mulgore"]={{m=1412,x=46.67,y=59.13}}
TB.RECIPE_SOURCE_TARGETS[6325]["Khara Deepwater - Loch Modan"]={{m=1432,x=40.28,y=39.28}}
TB.RECIPE_SOURCE_TARGETS[6325]["Lizbeth Cromwell - Undercity"]={{m=1458,x=81.04,y=30.75}}
TB.RECIPE_SOURCE_TARGETS[6325]["Martine Tramblay - Tirisfal Glades"]={{m=1420,x=65.86,y=59.64}}
TB.RECIPE_SOURCE_TARGETS[6325]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.64,y=72.66}}
TB.RECIPE_SOURCE_TARGETS[6325]["Nyoma - Teldrassil"]={{m=1438,x=57.19,y=61.26}}
TB.RECIPE_SOURCE_TARGETS[6325]["Sewa Mistrunner - Thunder Bluff"]={{m=1456,x=55.79,y=47.02}}
TB.RECIPE_SOURCE_TARGETS[6325]["Tharynn Bouden - Elwynn Forest"]={{m=1429,x=41.82,y=67.16}}
TB.RECIPE_SOURCE_TARGETS[6326]={}
TB.RECIPE_SOURCE_TARGETS[6326]["Kriggon Talsone - Westfall"]={{m=1436,x=36.23,y=90.18}}
TB.RECIPE_SOURCE_TARGETS[6326]["Martine Tramblay - Tirisfal Glades"]={{m=1420,x=65.86,y=59.64}}
TB.RECIPE_SOURCE_TARGETS[6326]["Nessa Shadowsong - Teldrassil"]={{m=1438,x=56.26,y=92.44}}
TB.RECIPE_SOURCE_TARGETS[6326]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.64,y=72.66}}
TB.RECIPE_SOURCE_TARGETS[6326]["Tansy Puddlefizz - Ironforge"]={{m=1455,x=48.18,y=6.51}}
TB.RECIPE_SOURCE_TARGETS[6326]["Zansoa - Durotar"]={{m=1411,x=56.06,y=73.39}}
TB.RECIPE_SOURCE_TARGETS[6328]={}
TB.RECIPE_SOURCE_TARGETS[6328]["Harn Longcast - Mulgore"]={{m=1412,x=46.67,y=59.13}}
TB.RECIPE_SOURCE_TARGETS[6328]["Khara Deepwater - Loch Modan"]={{m=1432,x=40.28,y=39.28}}
TB.RECIPE_SOURCE_TARGETS[6328]["Killian Sanatha - Silverpine Forest"]={{m=1421,x=33.00,y=17.85}}
TB.RECIPE_SOURCE_TARGETS[6328]["Lizbeth Cromwell - Undercity"]={{m=1458,x=81.04,y=30.75}}
TB.RECIPE_SOURCE_TARGETS[6328]["Naal Mistrunner - Thunder Bluff"]={{m=1456,x=50.99,y=52.45}}
TB.RECIPE_SOURCE_TARGETS[6328]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.64,y=72.66}}
TB.RECIPE_SOURCE_TARGETS[6328]["Nyoma - Teldrassil"]={{m=1438,x=57.19,y=61.26}}
TB.RECIPE_SOURCE_TARGETS[6328]["Tansy Puddlefizz - Ironforge"]={{m=1455,x=48.18,y=6.51}}
TB.RECIPE_SOURCE_TARGETS[6328]["Tharynn Bouden - Elwynn Forest"]={{m=1429,x=41.82,y=67.16}}
TB.RECIPE_SOURCE_TARGETS[6329]={}
TB.RECIPE_SOURCE_TARGETS[6329]["Khara Deepwater - Loch Modan"]={{m=1432,x=40.28,y=39.28}}
TB.RECIPE_SOURCE_TARGETS[6330]={}
TB.RECIPE_SOURCE_TARGETS[6330]["Catherine Leland - Stormwind City"]={{m=1453,x=55.09,y=69.76}}
TB.RECIPE_SOURCE_TARGETS[6330]["Derak Nightfall - Hillsbrad Foothills"]={{m=1424,x=63.09,y=19.41}}
TB.RECIPE_SOURCE_TARGETS[6330]["Gritta Chumwater - Riverglades"]={{m=2548,x=78.40,y=54.98}}
TB.RECIPE_SOURCE_TARGETS[6330]["Kilxx - The Barrens"]={{m=1413,x=62.77,y=38.24}}
TB.RECIPE_SOURCE_TARGETS[6330]["Lindea Rabonne - Hillsbrad Foothills"]={{m=1424,x=50.01,y=62.71}}
TB.RECIPE_SOURCE_TARGETS[6330]["Naal Mistrunner - Thunder Bluff"]={{m=1456,x=50.99,y=52.45}}
TB.RECIPE_SOURCE_TARGETS[6330]["Ronald Burch - Undercity"]={{m=1458,x=62.31,y=43.09}}
TB.RECIPE_SOURCE_TARGETS[6330]["Sewa Mistrunner - Thunder Bluff"]={{m=1456,x=55.79,y=47.02}}
TB.RECIPE_SOURCE_TARGETS[6342]={}
TB.RECIPE_SOURCE_TARGETS[6342]["Crate of Enchanting Supplies - Redridge Mountains"]={{m=1433,x=11.13,y=71.67}}
TB.RECIPE_SOURCE_TARGETS[6342]["Crate of Enchanting Supplies - The Barrens"]={{m=1413,x=49.69,y=29.74}}
TB.RECIPE_SOURCE_TARGETS[6342]["Eaysaa Brightgust - Zephras Isle"]={{m=2521,x=59.19,y=76.40}}
TB.RECIPE_SOURCE_TARGETS[6342]["Jessara Cordell - Stormwind City"]={{m=1453,x=52.80,y=74.26}}
TB.RECIPE_SOURCE_TARGETS[6342]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[6342]["Kithas - Orgrimmar"]={{m=1454,x=53.88,y=38.02}}
TB.RECIPE_SOURCE_TARGETS[6342]["Leo Sarn - Silverpine Forest"]={{m=1421,x=53.89,y=82.21}}
TB.RECIPE_SOURCE_TARGETS[6342]["Lilly - Silverpine Forest"]={{m=1421,x=43.02,y=50.82}}
TB.RECIPE_SOURCE_TARGETS[6342]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_SOURCE_TARGETS[6342]["Nata Dawnstrider - Thunder Bluff"]={{m=1456,x=44.99,y=38.75}}
TB.RECIPE_SOURCE_TARGETS[6342]["Thaddeus Webb - Undercity"]={{m=1458,x=62.38,y=60.98}}
TB.RECIPE_SOURCE_TARGETS[6342]["Tilli Thistlefuzz - Ironforge"]={{m=1455,x=61.03,y=44.00}}
TB.RECIPE_SOURCE_TARGETS[6342]["Vaean - Darnassus"]={{m=1457,x=58.57,y=14.72}}
TB.RECIPE_SOURCE_TARGETS[6342]["Vance Undergloom - Tirisfal Glades"]={{m=1420,x=61.70,y=51.60}}
TB.RECIPE_SOURCE_TARGETS[6346]={}
TB.RECIPE_SOURCE_TARGETS[6346]["Kithas - Orgrimmar"]={{m=1454,x=53.88,y=38.02}}
TB.RECIPE_SOURCE_TARGETS[6346]["Lilly - Silverpine Forest"]={{m=1421,x=43.02,y=50.82}}
TB.RECIPE_SOURCE_TARGETS[6346]["Wrathtail Sea Witch - Ashenvale"]={{m=1440,x=10.79,y=27.13}}
TB.RECIPE_SOURCE_TARGETS[6347]={}
TB.RECIPE_SOURCE_TARGETS[6347]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[6347]["Infurnus - The Hall of Thanes"]={{m=1455,x=77.10,y=51.30}}
TB.RECIPE_SOURCE_TARGETS[6347]["Ragefire Shaman - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[6347]["Rethilgore - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[6347]["Trash Loot - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[6348]={}
TB.RECIPE_SOURCE_TARGETS[6348]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[6348]["Ragefire Trogg - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[6349]={}
TB.RECIPE_SOURCE_TARGETS[6349]["Kithas - Orgrimmar"]={{m=1454,x=53.88,y=38.02}}
TB.RECIPE_SOURCE_TARGETS[6349]["Leo Sarn - Silverpine Forest"]={{m=1421,x=53.89,y=82.21}}
TB.RECIPE_SOURCE_TARGETS[6349]["Nata Dawnstrider - Thunder Bluff"]={{m=1456,x=44.99,y=38.75}}
TB.RECIPE_SOURCE_TARGETS[6349]["Tilli Thistlefuzz - Ironforge"]={{m=1455,x=61.03,y=44.00}}
TB.RECIPE_SOURCE_TARGETS[6368]={}
TB.RECIPE_SOURCE_TARGETS[6368]["Catherine Leland - Stormwind City"]={{m=1453,x=55.09,y=69.76}}
TB.RECIPE_SOURCE_TARGETS[6368]["Gritta Chumwater - Riverglades"]={{m=2548,x=78.40,y=54.98}}
TB.RECIPE_SOURCE_TARGETS[6368]["Heldan Galesong - Darkshore"]={{m=1439,x=36.97,y=56.35}}
TB.RECIPE_SOURCE_TARGETS[6368]["Killian Sanatha - Silverpine Forest"]={{m=1421,x=33.00,y=17.85}}
TB.RECIPE_SOURCE_TARGETS[6368]["Kilxx - The Barrens"]={{m=1413,x=62.77,y=38.24}}
TB.RECIPE_SOURCE_TARGETS[6368]["Kriggon Talsone - Westfall"]={{m=1436,x=36.23,y=90.18}}
TB.RECIPE_SOURCE_TARGETS[6368]["Nessa Shadowsong - Teldrassil"]={{m=1438,x=56.26,y=92.44}}
TB.RECIPE_SOURCE_TARGETS[6368]["Ronald Burch - Undercity"]={{m=1458,x=62.31,y=43.09}}
TB.RECIPE_SOURCE_TARGETS[6368]["Shankys - Orgrimmar"]={{m=1454,x=69.99,y=29.77}}
TB.RECIPE_SOURCE_TARGETS[6368]["Stuart Fleming - Wetlands"]={{m=1437,x=8.02,y=58.35}}
TB.RECIPE_SOURCE_TARGETS[6368]["Zansoa - Durotar"]={{m=1411,x=56.06,y=73.39}}
TB.RECIPE_SOURCE_TARGETS[6369]={}
TB.RECIPE_SOURCE_TARGETS[6369]["Heldan Galesong - Darkshore"]={{m=1439,x=36.97,y=56.35}}
TB.RECIPE_SOURCE_TARGETS[6369]["Kelsey Yance - Stranglethorn Vale"]={{m=1434,x=28.23,y=74.34}}
TB.RECIPE_SOURCE_TARGETS[6369]["Lindea Rabonne - Hillsbrad Foothills"]={{m=1424,x=50.01,y=62.71}}
TB.RECIPE_SOURCE_TARGETS[6369]["Lizbeth Cromwell - Undercity"]={{m=1458,x=81.04,y=30.75}}
TB.RECIPE_SOURCE_TARGETS[6369]["Shankys - Orgrimmar"]={{m=1454,x=69.99,y=29.77}}
TB.RECIPE_SOURCE_TARGETS[6369]["Stuart Fleming - Wetlands"]={{m=1437,x=8.02,y=58.35}}
TB.RECIPE_SOURCE_TARGETS[6369]["Tansy Puddlefizz - Ironforge"]={{m=1455,x=48.18,y=6.51}}
TB.RECIPE_SOURCE_TARGETS[6369]["Wik'Tar - Ashenvale"]={{m=1440,x=11.71,y=34.10}}
TB.RECIPE_SOURCE_TARGETS[6369]["Wulan - Desolace"]={{m=1443,x=26.17,y=69.65}}
TB.RECIPE_SOURCE_TARGETS[6375]={}
TB.RECIPE_SOURCE_TARGETS[6375]["Defias Squallshaper - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[6375]["Trash Loot - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[6377]={}
TB.RECIPE_SOURCE_TARGETS[6377]["Nata Dawnstrider - Thunder Bluff"]={{m=1456,x=44.99,y=38.75}}
TB.RECIPE_SOURCE_TARGETS[6377]["Zixil - Hillsbrad Foothills"]={{m=1424,x=55.38,y=34.71}}
TB.RECIPE_SOURCE_TARGETS[6390]={}
TB.RECIPE_SOURCE_TARGETS[6390]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[6401]={}
TB.RECIPE_SOURCE_TARGETS[6401]["Mallen Swain - Hillsbrad Foothills"]={{m=1424,x=61.90,y=20.98}}
TB.RECIPE_SOURCE_TARGETS[6401]["Sheri Zipstitch - Duskwood"]={{m=1431,x=75.68,y=45.57}}
TB.RECIPE_SOURCE_TARGETS[6401]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[6454]={}
TB.RECIPE_SOURCE_TARGETS[6454]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[6474]={}
TB.RECIPE_SOURCE_TARGETS[6474]["Kalldan Felmoon - The Barrens"]={{m=1413,x=45.89,y=35.70}}
TB.RECIPE_SOURCE_TARGETS[6475]={}
TB.RECIPE_SOURCE_TARGETS[6475]["Kalldan Felmoon - The Barrens"]={{m=1413,x=45.89,y=35.70}}
TB.RECIPE_SOURCE_TARGETS[6476]={}
TB.RECIPE_SOURCE_TARGETS[6476]["Deviate Eradication - Wailing Caverns"]={{m=1413,x=47.69,y=34.98},{m=1413,x=46.01,y=35.74}}
TB.RECIPE_SOURCE_TARGETS[6672]={}
TB.RECIPE_SOURCE_TARGETS[6672]["Flash Bomb Recipe - Badlands"]={{m=1418,x=42.39,y=52.93}}
TB.RECIPE_SOURCE_TARGETS[6672]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[6710]={}
TB.RECIPE_SOURCE_TARGETS[6710]["Moonglow Vest - Darnassus"]={{m=1457,x=64.40,y=22.22}}
TB.RECIPE_SOURCE_TARGETS[6716]={}
TB.RECIPE_SOURCE_TARGETS[6716]["Defias Pirate - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[6716]["Searing Blade Enforcer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[6716]["The Abandoned - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[6735]={}
TB.RECIPE_SOURCE_TARGETS[6735]["Gearing Redridge - Ironforge"]={{m=1455,x=48.64,y=42.48}}
TB.RECIPE_SOURCE_TARGETS[6892]={}
TB.RECIPE_SOURCE_TARGETS[6892]["Andrew Hilbert - Silverpine Forest"]={{m=1421,x=43.22,y=40.66}}
TB.RECIPE_SOURCE_TARGETS[6892]["Drac Roughcut - Loch Modan"]={{m=1432,x=35.57,y=49.15}}
TB.RECIPE_SOURCE_TARGETS[7085]={}
TB.RECIPE_SOURCE_TARGETS[7085]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[7086]={}
TB.RECIPE_SOURCE_TARGETS[7086]["Archaedas - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[7087]={}
TB.RECIPE_SOURCE_TARGETS[7087]["Norvin Alderman - Alterac Mountains"]={{m=1416,x=15.99,y=65.55}}
TB.RECIPE_SOURCE_TARGETS[7087]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[7087]["Xizk Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.71,y=76.89}}
TB.RECIPE_SOURCE_TARGETS[7088]={}
TB.RECIPE_SOURCE_TARGETS[7088]["Stitch Pinwizzle - Riverglades"]={{m=2548,x=77.29,y=51.41}}
TB.RECIPE_SOURCE_TARGETS[7088]["Vizzklick - Tanaris"]={{m=1446,x=51.01,y=27.36}}
TB.RECIPE_SOURCE_TARGETS[7089]={}
TB.RECIPE_SOURCE_TARGETS[7089]["Brienna Starglow - Feralas"]={{m=1444,x=88.96,y=45.95}}
TB.RECIPE_SOURCE_TARGETS[7089]["Jun'ha - Arathi Highlands"]={{m=1417,x=72.69,y=36.45}}
TB.RECIPE_SOURCE_TARGETS[7089]["Norvin Alderman - Alterac Mountains"]={{m=1416,x=15.99,y=65.55}}
TB.RECIPE_SOURCE_TARGETS[7090]={}
TB.RECIPE_SOURCE_TARGETS[7090]["Fallenroot Shadowstalker - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[7091]={}
TB.RECIPE_SOURCE_TARGETS[7091]["Defias Strip Miner - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[7092]={}
TB.RECIPE_SOURCE_TARGETS[7092]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[7092]["Razorfen Warrior - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[7114]={}
TB.RECIPE_SOURCE_TARGETS[7114]["Kireena - Desolace"]={{m=1443,x=50.98,y=53.55}}
TB.RECIPE_SOURCE_TARGETS[7114]["Wenna Silkbeard - Wetlands"]={{m=1437,x=25.61,y=25.80}}
TB.RECIPE_SOURCE_TARGETS[7192]={}
TB.RECIPE_SOURCE_TARGETS[7192]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[7288]={}
TB.RECIPE_SOURCE_TARGETS[7288]["Skum - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[7289]={}
TB.RECIPE_SOURCE_TARGETS[7289]["Clyde Ranthal - Redridge Mountains"]={{m=1433,x=83.93,y=70.87}}
TB.RECIPE_SOURCE_TARGETS[7289]["Redridge Mongrel - Redridge Mountains"]={{m=1433,x=10.21,y=63.92},{m=1433,x=25.96,y=84.02},{m=1433,x=38.53,y=71.07}}
TB.RECIPE_SOURCE_TARGETS[7290]={}
TB.RECIPE_SOURCE_TARGETS[7290]["Dragonmaw Scout - Wetlands"]={{m=1437,x=49.93,y=76.12}}
TB.RECIPE_SOURCE_TARGETS[7290]["Wenna Silkbeard - Wetlands"]={{m=1437,x=25.61,y=25.80}}
TB.RECIPE_SOURCE_TARGETS[7360]={}
TB.RECIPE_SOURCE_TARGETS[7360]["Slavering Worg - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[7361]={}
TB.RECIPE_SOURCE_TARGETS[7361]["Harlown Darkweave - Ashenvale"]={{m=1440,x=18.23,y=60.04}}
TB.RECIPE_SOURCE_TARGETS[7361]["Shadethicket Raincaller - Ashenvale"]={{m=1440,x=31.36,y=71.58}}
TB.RECIPE_SOURCE_TARGETS[7362]={}
TB.RECIPE_SOURCE_TARGETS[7362]["Zixil - Hillsbrad Foothills"]={{m=1424,x=55.38,y=34.71}}
TB.RECIPE_SOURCE_TARGETS[7363]={}
TB.RECIPE_SOURCE_TARGETS[7363]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[7363]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[7364]={}
TB.RECIPE_SOURCE_TARGETS[7364]["Razormane Raider - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[7449]={}
TB.RECIPE_SOURCE_TARGETS[7449]["Galak Stormer - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[7450]={}
TB.RECIPE_SOURCE_TARGETS[7450]["Gloomrise Soldier - Excavation Site: Wetlands"]={{m=1437,x=24.50,y=73.40}}
TB.RECIPE_SOURCE_TARGETS[7450]["Interrogator Vishas - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[7451]={}
TB.RECIPE_SOURCE_TARGETS[7451]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[7451]["Joseph Moore - Undercity"]={{m=1458,x=70.07,y=58.44}}
TB.RECIPE_SOURCE_TARGETS[7451]["Pratt McGrubben - Feralas"]={{m=1444,x=30.63,y=42.71}}
TB.RECIPE_SOURCE_TARGETS[7451]["Saenorion - Darnassus"]={{m=1457,x=63.69,y=22.28}}
TB.RECIPE_SOURCE_TARGETS[7451]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[7560]={}
TB.RECIPE_SOURCE_TARGETS[7560]["Gearcutter Cogspinner - Ironforge"]={{m=1455,x=67.84,y=42.50}}
TB.RECIPE_SOURCE_TARGETS[7560]["Jinky Twizzlefixxit - Thousand Needles"]={{m=1441,x=77.68,y=77.90}}
TB.RECIPE_SOURCE_TARGETS[7560]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[7561]={}
TB.RECIPE_SOURCE_TARGETS[7561]["Daggerspine Siren - Hillsbrad Foothills"]={{m=1424,x=57.24,y=68.35}}
TB.RECIPE_SOURCE_TARGETS[7561]["Kzixx - Duskwood"]={{m=1431,x=81.82,y=19.77}}
TB.RECIPE_SOURCE_TARGETS[7561]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[7561]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[7561]["Veenix - Stonetalon Mountains"]={{m=1442,x=58.22,y=51.74}}
TB.RECIPE_SOURCE_TARGETS[7561]["Zixil - Hillsbrad Foothills"]={{m=1424,x=55.38,y=34.71}}
TB.RECIPE_SOURCE_TARGETS[7613]={}
TB.RECIPE_SOURCE_TARGETS[7613]["George Candarte - Hillsbrad Foothills"]={{m=1424,x=92.02,y=38.23}}
TB.RECIPE_SOURCE_TARGETS[7613]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[7613]["Wenna Silkbeard - Wetlands"]={{m=1437,x=25.61,y=25.80}}
TB.RECIPE_SOURCE_TARGETS[7742]={}
TB.RECIPE_SOURCE_TARGETS[7742]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[7742]["Zan Shivsproket - Alterac Mountains"]={{m=1416,x=85.95,y=79.96}}
TB.RECIPE_SOURCE_TARGETS[7975]={}
TB.RECIPE_SOURCE_TARGETS[7975]["Archaedas - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[7978]={}
TB.RECIPE_SOURCE_TARGETS[7978]["On Iron Pauldrons - Orgrimmar"]={{m=1454,x=79.24,y=22.40}}
TB.RECIPE_SOURCE_TARGETS[7979]={}
TB.RECIPE_SOURCE_TARGETS[7979]["Barbaric Battlements - Orgrimmar"]={{m=1454,x=79.24,y=22.40}}
TB.RECIPE_SOURCE_TARGETS[7980]={}
TB.RECIPE_SOURCE_TARGETS[7980]["Horns of Frenzy - Orgrimmar"]={{m=1454,x=79.24,y=22.40}}
TB.RECIPE_SOURCE_TARGETS[7981]={}
TB.RECIPE_SOURCE_TARGETS[7981]["Trampled Under Foot - Orgrimmar"]={{m=1454,x=79.24,y=22.40}}
TB.RECIPE_SOURCE_TARGETS[7982]={}
TB.RECIPE_SOURCE_TARGETS[7982]["Joys of Omosh - Orgrimmar"]={{m=1454,x=79.24,y=22.40}}
TB.RECIPE_SOURCE_TARGETS[7983]={}
TB.RECIPE_SOURCE_TARGETS[7983]["Smelt On, Smelt Off - Stranglethorn Vale"]={{m=1434,x=50.62,y=20.48}}
TB.RECIPE_SOURCE_TARGETS[7984]={}
TB.RECIPE_SOURCE_TARGETS[7984]["The Great Silver Deceiver - Stranglethorn Vale"]={{m=1434,x=50.62,y=20.48}}
TB.RECIPE_SOURCE_TARGETS[7985]={}
TB.RECIPE_SOURCE_TARGETS[7985]["The Art of the Imbue - Stranglethorn Vale"]={{m=1434,x=50.62,y=20.48}}
TB.RECIPE_SOURCE_TARGETS[7989]={}
TB.RECIPE_SOURCE_TARGETS[7989]["Monstrous Crawler - Swamp of Sorrows"]={{m=1435,x=95.00,y=55.40}}
TB.RECIPE_SOURCE_TARGETS[7989]["Skullsplitter Beastmaster - Stranglethorn Vale"]={{m=1434,x=44.55,y=41.61}}
TB.RECIPE_SOURCE_TARGETS[7989]["Skullsplitter Spiritchaser - Stranglethorn Vale"]={{m=1434,x=47.52,y=43.69}}
TB.RECIPE_SOURCE_TARGETS[7992]={}
TB.RECIPE_SOURCE_TARGETS[7992]["Archaedas - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[7993]={}
TB.RECIPE_SOURCE_TARGETS[7993]["Antu'sul - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[7993]["Deeprot Tangler - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[7994]={}
TB.RECIPE_SOURCE_TARGETS[7994]["Sumi - Orgrimmar"]={{m=1454,x=82.60,y=23.96}}
TB.RECIPE_SOURCE_TARGETS[7994]["The Old Ways - Orgrimmar"]={{m=1454,x=80.94,y=23.32}}
TB.RECIPE_SOURCE_TARGETS[7995]={}
TB.RECIPE_SOURCE_TARGETS[7995]["Gharash - Swamp of Sorrows"]={{m=1435,x=45.46,y=51.41}}
TB.RECIPE_SOURCE_TARGETS[7995]["Harggan - The Hinterlands"]={{m=1425,x=13.42,y=44.14}}
TB.RECIPE_SOURCE_TARGETS[8028]={}
TB.RECIPE_SOURCE_TARGETS[8028]["Jammal'an the Prophet - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[8028]["Shade of Eranikus - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[8029]={}
TB.RECIPE_SOURCE_TARGETS[8029]["Twilight Corrupter - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[8030]={}
TB.RECIPE_SOURCE_TARGETS[8030]["Magnus Frostwake - Western Plaguelands"]={{m=1422,x=68.12,y=77.57}}
TB.RECIPE_SOURCE_TARGETS[8385]={}
TB.RECIPE_SOURCE_TARGETS[8385]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[8385]["Pratt McGrubben - Feralas"]={{m=1444,x=30.63,y=42.71}}
TB.RECIPE_SOURCE_TARGETS[8388]={}
TB.RECIPE_SOURCE_TARGETS[8388]["Bristleback Nomad - Shen'dralas"]={{m=2652,x=67.92,y=27.41}}
TB.RECIPE_SOURCE_TARGETS[8389]={}
TB.RECIPE_SOURCE_TARGETS[8389]["Anvilrage Overseer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[8389]["Primordial Behemoth - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[8390]={}
TB.RECIPE_SOURCE_TARGETS[8390]["Atal'ai Slave - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[8390]["Stonevault Brawler - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[8395]={}
TB.RECIPE_SOURCE_TARGETS[8395]["Wastewander Bandit - Tanaris"]={{m=1446,x=63.90,y=31.23},{m=1446,x=60.41,y=24.76}}
TB.RECIPE_SOURCE_TARGETS[8397]={}
TB.RECIPE_SOURCE_TARGETS[8397]["Wastewander Shadow Mage - Tanaris"]={{m=1446,x=61.97,y=35.46}}
TB.RECIPE_SOURCE_TARGETS[8398]={}
TB.RECIPE_SOURCE_TARGETS[8398]["Wastewander Thief - Tanaris"]={{m=1446,x=63.76,y=31.40},{m=1446,x=59.96,y=23.42}}
TB.RECIPE_SOURCE_TARGETS[8399]={}
TB.RECIPE_SOURCE_TARGETS[8399]["Wastewander Rogue - Tanaris"]={{m=1446,x=61.71,y=38.21}}
TB.RECIPE_SOURCE_TARGETS[8400]={}
TB.RECIPE_SOURCE_TARGETS[8400]["Andre Firebeard - Tanaris"]={{m=1446,x=73.37,y=47.14}}
TB.RECIPE_SOURCE_TARGETS[8400]["Wastewander Assassin - Tanaris"]={{m=1446,x=60.52,y=38.55}}
TB.RECIPE_SOURCE_TARGETS[8400]["Wastewander Scofflaw - Tanaris"]={{m=1446,x=66.16,y=34.99}}
TB.RECIPE_SOURCE_TARGETS[8401]={}
TB.RECIPE_SOURCE_TARGETS[8401]["Wastewander Rogue - Tanaris"]={{m=1446,x=61.71,y=38.21}}
TB.RECIPE_SOURCE_TARGETS[8402]={}
TB.RECIPE_SOURCE_TARGETS[8402]["Andre Firebeard - Tanaris"]={{m=1446,x=73.37,y=47.14}}
TB.RECIPE_SOURCE_TARGETS[8402]["Wastewander Assassin - Tanaris"]={{m=1446,x=60.52,y=38.55}}
TB.RECIPE_SOURCE_TARGETS[8402]["Wastewander Scofflaw - Tanaris"]={{m=1446,x=66.16,y=34.99}}
TB.RECIPE_SOURCE_TARGETS[8409]={}
TB.RECIPE_SOURCE_TARGETS[8409]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[8409]["Nioma - The Hinterlands"]={{m=1425,x=13.30,y=43.37}}
TB.RECIPE_SOURCE_TARGETS[9295]={}
TB.RECIPE_SOURCE_TARGETS[9295]["Tinkerer Gizlock - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[9296]={}
TB.RECIPE_SOURCE_TARGETS[9296]["Skeletal Flayer - Western Plaguelands"]={{m=1422,x=37.56,y=56.55},{m=1422,x=50.77,y=80.55}}
TB.RECIPE_SOURCE_TARGETS[9296]["Slavering Ghoul - Western Plaguelands"]={{m=1422,x=50.36,y=80.05},{m=1422,x=38.47,y=55.65}}
TB.RECIPE_SOURCE_TARGETS[9298]={}
TB.RECIPE_SOURCE_TARGETS[9298]["Putridus Trickster - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[9300]={}
TB.RECIPE_SOURCE_TARGETS[9300]["Nina Lightbrew - Blasted Lands"]={{m=1419,x=66.87,y=18.24}}
TB.RECIPE_SOURCE_TARGETS[9300]["Rartar - Swamp of Sorrows"]={{m=1435,x=45.39,y=56.87}}
TB.RECIPE_SOURCE_TARGETS[9301]={}
TB.RECIPE_SOURCE_TARGETS[9301]["Algernon - Undercity"]={{m=1458,x=51.71,y=74.67}}
TB.RECIPE_SOURCE_TARGETS[9301]["Maria Lumere - Stormwind City"]={{m=1453,x=55.90,y=85.64}}
TB.RECIPE_SOURCE_TARGETS[9302]={}
TB.RECIPE_SOURCE_TARGETS[9302]["Bronk - Feralas"]={{m=1444,x=76.06,y=43.28}}
TB.RECIPE_SOURCE_TARGETS[9302]["Logannas - Feralas"]={{m=1444,x=32.67,y=44.03}}
TB.RECIPE_SOURCE_TARGETS[9303]={}
TB.RECIPE_SOURCE_TARGETS[9303]["Alchemist Pestlezugg - Tanaris"]={{m=1446,x=50.89,y=26.96}}
TB.RECIPE_SOURCE_TARGETS[9304]={}
TB.RECIPE_SOURCE_TARGETS[9304]["Alchemist Pestlezugg - Tanaris"]={{m=1446,x=50.89,y=26.96}}
TB.RECIPE_SOURCE_TARGETS[9305]={}
TB.RECIPE_SOURCE_TARGETS[9305]["Alchemist Pestlezugg - Tanaris"]={{m=1446,x=50.89,y=26.96}}
TB.RECIPE_SOURCE_TARGETS[9367]={}
TB.RECIPE_SOURCE_TARGETS[9367]["The Origins of Smithing - Stormwind City"]={{m=1453,x=62.85,y=36.81}}
TB.RECIPE_SOURCE_TARGETS[10300]={}
TB.RECIPE_SOURCE_TARGETS[10300]["Scarlet Myrmidon - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[10301]={}
TB.RECIPE_SOURCE_TARGETS[10301]["Scarlet Torturer - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[10302]={}
TB.RECIPE_SOURCE_TARGETS[10302]["Archaedas - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[10311]={}
TB.RECIPE_SOURCE_TARGETS[10311]["Elynna - Darnassus"]={{m=1457,x=64.58,y=21.58}}
TB.RECIPE_SOURCE_TARGETS[10311]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[10312]={}
TB.RECIPE_SOURCE_TARGETS[10312]["Trash Loot - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[10314]={}
TB.RECIPE_SOURCE_TARGETS[10314]["Borya - Orgrimmar"]={{m=1454,x=63.08,y=51.45}}
TB.RECIPE_SOURCE_TARGETS[10314]["Outfitter Eric - Ironforge"]={{m=1455,x=43.37,y=29.31}}
TB.RECIPE_SOURCE_TARGETS[10315]={}
TB.RECIPE_SOURCE_TARGETS[10315]["Glutton - Razorfen Downs"]={{m=1413,x=50.91,y=92.88}}
TB.RECIPE_SOURCE_TARGETS[10316]={}
TB.RECIPE_SOURCE_TARGETS[10316]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[10317]={}
TB.RECIPE_SOURCE_TARGETS[10317]["Borya - Orgrimmar"]={{m=1454,x=63.08,y=51.45}}
TB.RECIPE_SOURCE_TARGETS[10317]["Outfitter Eric - Ironforge"]={{m=1455,x=43.37,y=29.31}}
TB.RECIPE_SOURCE_TARGETS[10318]={}
TB.RECIPE_SOURCE_TARGETS[10318]["Bloodsail Swabby - Stranglethorn Vale"]={{m=1434,x=33.02,y=88.34}}
TB.RECIPE_SOURCE_TARGETS[10318]["Cowardly Crosby - Stranglethorn Vale"]={{m=1434,x=27.00,y=82.48}}
TB.RECIPE_SOURCE_TARGETS[10321]={}
TB.RECIPE_SOURCE_TARGETS[10321]["Millie Gregorian - Undercity"]={{m=1458,x=70.59,y=30.14}}
TB.RECIPE_SOURCE_TARGETS[10321]["Outfitter Eric - Ironforge"]={{m=1455,x=43.37,y=29.31}}
TB.RECIPE_SOURCE_TARGETS[10323]={}
TB.RECIPE_SOURCE_TARGETS[10323]["Millie Gregorian - Undercity"]={{m=1458,x=70.59,y=30.14}}
TB.RECIPE_SOURCE_TARGETS[10323]["Outfitter Eric - Ironforge"]={{m=1455,x=43.37,y=29.31}}
TB.RECIPE_SOURCE_TARGETS[10325]={}
TB.RECIPE_SOURCE_TARGETS[10325]["Alexandra Bolero - Stormwind City"]={{m=1453,x=53.14,y=81.76}}
TB.RECIPE_SOURCE_TARGETS[10325]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[10326]={}
TB.RECIPE_SOURCE_TARGETS[10326]["Millie Gregorian - Undercity"]={{m=1458,x=70.59,y=30.14}}
TB.RECIPE_SOURCE_TARGETS[10326]["Outfitter Eric - Ironforge"]={{m=1455,x=43.37,y=29.31}}
TB.RECIPE_SOURCE_TARGETS[10463]={}
TB.RECIPE_SOURCE_TARGETS[10463]["The Undermarket - Searing Gorge"]={{m=1427,x=40.99,y=74.95}}
TB.RECIPE_SOURCE_TARGETS[10601]={}
TB.RECIPE_SOURCE_TARGETS[10601]["Irradiated Pillager - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[10602]={}
TB.RECIPE_SOURCE_TARGETS[10602]["Knaz Blunderflame - Stranglethorn Vale"]={{m=1434,x=51.05,y=35.23}}
TB.RECIPE_SOURCE_TARGETS[10602]["Yuka Screwspigot - Burning Steppes"]={{m=1428,x=66.06,y=21.95}}
TB.RECIPE_SOURCE_TARGETS[10603]={}
TB.RECIPE_SOURCE_TARGETS[10603]["Scarlet Sorcerer - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[10607]={}
TB.RECIPE_SOURCE_TARGETS[10607]["Jubie Gadgetspring - Azshara"]={{m=1447,x=45.28,y=90.95}}
TB.RECIPE_SOURCE_TARGETS[10609]={}
TB.RECIPE_SOURCE_TARGETS[10609]["Dark Iron Sentry - Searing Gorge"]={{m=1427,x=40.78,y=35.72},{m=1427,x=34.54,y=54.22},{m=1427,x=36.83,y=60.17}}
TB.RECIPE_SOURCE_TARGETS[10609]["Ruppo Zipcoil - The Hinterlands"]={{m=1425,x=34.33,y=37.76}}
TB.RECIPE_SOURCE_TARGETS[10728]={}
TB.RECIPE_SOURCE_TARGETS[10728]["Narkk - Stranglethorn Vale"]={{m=1434,x=28.13,y=74.42}}
TB.RECIPE_SOURCE_TARGETS[10858]={}
TB.RECIPE_SOURCE_TARGETS[10858]["Jannos Ironwill - Arathi Highlands"]={{m=1417,x=45.98,y=47.72}}
TB.RECIPE_SOURCE_TARGETS[10858]["Jazzrik - Badlands"]={{m=1418,x=42.47,y=52.50}}
TB.RECIPE_SOURCE_TARGETS[10858]["Muuran - Desolace"]={{m=1443,x=55.59,y=56.50}}
TB.RECIPE_SOURCE_TARGETS[11038]={}
TB.RECIPE_SOURCE_TARGETS[11038]["Defias Pirate - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[11039]={}
TB.RECIPE_SOURCE_TARGETS[11039]["Dalria - Ashenvale"]={{m=1440,x=35.12,y=52.12}}
TB.RECIPE_SOURCE_TARGETS[11039]["Kulwia - Stonetalon Mountains"]={{m=1442,x=45.39,y=59.33}}
TB.RECIPE_SOURCE_TARGETS[11039]["Searing Blade Warlock - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[11039]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[11039]["Trash Loot - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[11081]={}
TB.RECIPE_SOURCE_TARGETS[11081]["Druid of the Fang - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[11081]["Shadowfang Moonwalker - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[11098]={}
TB.RECIPE_SOURCE_TARGETS[11098]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[11098]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[11101]={}
TB.RECIPE_SOURCE_TARGETS[11101]["Dalria - Ashenvale"]={{m=1440,x=35.12,y=52.12}}
TB.RECIPE_SOURCE_TARGETS[11101]["Kulwia - Stonetalon Mountains"]={{m=1442,x=45.39,y=59.33}}
TB.RECIPE_SOURCE_TARGETS[11150]={}
TB.RECIPE_SOURCE_TARGETS[11150]["Balgaras the Foul - Wetlands"]={{m=1437,x=61.60,y=29.80},{m=1437,x=47.00,y=17.00}}
TB.RECIPE_SOURCE_TARGETS[11150]["Dark Iron Demolitionist - Wetlands"]={{m=1437,x=61.83,y=26.57},{m=1437,x=46.69,y=18.63}}
TB.RECIPE_SOURCE_TARGETS[11150]["Dark Iron Dwarf - Wetlands"]={{m=1437,x=48.01,y=16.61},{m=1437,x=60.45,y=24.86}}
TB.RECIPE_SOURCE_TARGETS[11150]["Dark Iron Saboteur - Wetlands"]={{m=1437,x=47.67,y=16.13},{m=1437,x=61.96,y=26.58}}
TB.RECIPE_SOURCE_TARGETS[11150]["Dark Iron Tunneler - Wetlands"]={{m=1437,x=47.08,y=17.48},{m=1437,x=61.53,y=26.17}}
TB.RECIPE_SOURCE_TARGETS[11151]={}
TB.RECIPE_SOURCE_TARGETS[11151]["Blackened Ancient - Stonetalon Mountains"]={{m=1442,x=30.89,y=64.73}}
TB.RECIPE_SOURCE_TARGETS[11151]["Charred Ancient - Stonetalon Mountains"]={{m=1442,x=34.15,y=67.58}}
TB.RECIPE_SOURCE_TARGETS[11151]["Crazed Ancient - Ashenvale"]={{m=1440,x=60.06,y=38.79}}
TB.RECIPE_SOURCE_TARGETS[11151]["Vengeful Ancient - Stonetalon Mountains"]={{m=1442,x=30.45,y=68.08}}
TB.RECIPE_SOURCE_TARGETS[11151]["Withered Ancient - Ashenvale"]={{m=1440,x=55.07,y=33.12},{m=1440,x=57.70,y=41.76}}
TB.RECIPE_SOURCE_TARGETS[11152]={}
TB.RECIPE_SOURCE_TARGETS[11152]["Scargil - Hillsbrad Foothills"]={{m=1424,x=29.08,y=73.56}}
TB.RECIPE_SOURCE_TARGETS[11152]["Torn Fin Coastrunner - Hillsbrad Foothills"]={{m=1424,x=27.57,y=72.43}}
TB.RECIPE_SOURCE_TARGETS[11152]["Torn Fin Muckdweller - Hillsbrad Foothills"]={{m=1424,x=26.13,y=71.68}}
TB.RECIPE_SOURCE_TARGETS[11152]["Torn Fin Oracle - Hillsbrad Foothills"]={{m=1424,x=42.73,y=69.21}}
TB.RECIPE_SOURCE_TARGETS[11152]["Torn Fin Tidehunter - Hillsbrad Foothills"]={{m=1424,x=43.36,y=68.20}}
TB.RECIPE_SOURCE_TARGETS[11163]={}
TB.RECIPE_SOURCE_TARGETS[11163]["Keena - Arathi Highlands"]={{m=1417,x=74.09,y=32.73}}
TB.RECIPE_SOURCE_TARGETS[11163]["Micha Yance - Hillsbrad Foothills"]={{m=1424,x=48.94,y=55.03}}
TB.RECIPE_SOURCE_TARGETS[11164]={}
TB.RECIPE_SOURCE_TARGETS[11164]["Kraul Bat - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[11164]["Shadowfang Ragetooth - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[11165]={}
TB.RECIPE_SOURCE_TARGETS[11165]["Electrocutioner 6000 - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[11166]={}
TB.RECIPE_SOURCE_TARGETS[11166]["Nimar the Slayer - Arathi Highlands"]={{m=1417,x=69.65,y=66.18}}
TB.RECIPE_SOURCE_TARGETS[11166]["Witherbark Berserker - Arathi Highlands"]={{m=1417,x=24.04,y=65.18}}
TB.RECIPE_SOURCE_TARGETS[11166]["Witherbark Headhunter - Arathi Highlands"]={{m=1417,x=68.55,y=76.41}}
TB.RECIPE_SOURCE_TARGETS[11166]["Witherbark Shadow Hunter - Arathi Highlands"]={{m=1417,x=67.53,y=80.51}}
TB.RECIPE_SOURCE_TARGETS[11166]["Zalas Witherbark - Arathi Highlands"]={{m=1417,x=68.33,y=79.40},{m=1417,x=64.83,y=73.45}}
TB.RECIPE_SOURCE_TARGETS[11167]={}
TB.RECIPE_SOURCE_TARGETS[11167]["Trash Loot - City of Dalaran"]={{m=1421,x=69.60,y=46.10}}
TB.RECIPE_SOURCE_TARGETS[11203]={}
TB.RECIPE_SOURCE_TARGETS[11203]["Venture Co. Strip Miner - Stranglethorn Vale"]={{m=1434,x=41.55,y=43.48}}
TB.RECIPE_SOURCE_TARGETS[11205]={}
TB.RECIPE_SOURCE_TARGETS[11205]["Mire Lord - Swamp of Sorrows"]={{m=1435,x=5.50,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[11205]["Molt Thorn - Swamp of Sorrows"]={{m=1435,x=37.28,y=36.97},{m=1435,x=28.40,y=45.91}}
TB.RECIPE_SOURCE_TARGETS[11205]["Swampwalker - Swamp of Sorrows"]={{m=1435,x=14.92,y=38.73},{m=1435,x=49.28,y=35.27}}
TB.RECIPE_SOURCE_TARGETS[11205]["Swampwalker Elder - Swamp of Sorrows"]={{m=1435,x=12.92,y=32.51}}
TB.RECIPE_SOURCE_TARGETS[11205]["Tangled Horror - Swamp of Sorrows"]={{m=1435,x=58.99,y=45.42},{m=1435,x=76.78,y=73.14},{m=1435,x=8.43,y=34.34}}
TB.RECIPE_SOURCE_TARGETS[11206]={}
TB.RECIPE_SOURCE_TARGETS[11206]["Syndicate Assassin - Alterac Mountains"]={{m=1416,x=40.51,y=16.80}}
TB.RECIPE_SOURCE_TARGETS[11206]["Wastewander Assassin - Tanaris"]={{m=1446,x=60.52,y=38.55}}
TB.RECIPE_SOURCE_TARGETS[11206]["Wastewander Scofflaw - Tanaris"]={{m=1446,x=66.16,y=34.99}}
TB.RECIPE_SOURCE_TARGETS[11207]={}
TB.RECIPE_SOURCE_TARGETS[11207]["Pyromancer Loregrain - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11208]={}
TB.RECIPE_SOURCE_TARGETS[11208]["Vile Larva - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[11223]={}
TB.RECIPE_SOURCE_TARGETS[11223]["Banalash - Swamp of Sorrows"]={{m=1435,x=44.77,y=56.63}}
TB.RECIPE_SOURCE_TARGETS[11223]["Mythrin'dir - Darnassus"]={{m=1457,x=60.96,y=17.67}}
TB.RECIPE_SOURCE_TARGETS[11610]={}
TB.RECIPE_SOURCE_TARGETS[11610]["Grizzle - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11610]["Ring of Law - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11610]["Ring of Law: Grizzle - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11611]={}
TB.RECIPE_SOURCE_TARGETS[11611]["Hammered Patron - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11611]["Ribbly's Crony - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11611]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11612]={}
TB.RECIPE_SOURCE_TARGETS[11612]["Guzzler - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11612]["Ribbly Screwspigot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11614]={}
TB.RECIPE_SOURCE_TARGETS[11614]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11614]["Various sources - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11615]={}
TB.RECIPE_SOURCE_TARGETS[11615]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11615]["Various sources - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11813]={}
TB.RECIPE_SOURCE_TARGETS[11813]["Lord Roccor - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[11827]={}
TB.RECIPE_SOURCE_TARGETS[11827]["Crowd Pummeler 9-60 - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[11827]["Trash Loot - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[11828]={}
TB.RECIPE_SOURCE_TARGETS[11828]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[12162]={}
TB.RECIPE_SOURCE_TARGETS[12162]["Jutak - Stranglethorn Vale"]={{m=1434,x=27.46,y=77.55}}
TB.RECIPE_SOURCE_TARGETS[12162]["Kaita Deepforge - Stormwind City"]={{m=1453,x=63.26,y=37.74}}
TB.RECIPE_SOURCE_TARGETS[12162]["Sumi - Orgrimmar"]={{m=1454,x=82.60,y=23.96}}
TB.RECIPE_SOURCE_TARGETS[12163]={}
TB.RECIPE_SOURCE_TARGETS[12163]["Zarena Cromwind - Stranglethorn Vale"]={{m=1434,x=28.34,y=75.46}}
TB.RECIPE_SOURCE_TARGETS[12164]={}
TB.RECIPE_SOURCE_TARGETS[12164]["Jaquilina Dramet - Stranglethorn Vale"]={{m=1434,x=35.75,y=10.66}}
TB.RECIPE_SOURCE_TARGETS[12164]["Vharr - Stranglethorn Vale"]={{m=1434,x=32.36,y=27.95}}
TB.RECIPE_SOURCE_TARGETS[12226]={}
TB.RECIPE_SOURCE_TARGETS[12226]["Abigail Shiel - Tirisfal Glades"]={{m=1420,x=61.03,y=52.37}}
TB.RECIPE_SOURCE_TARGETS[12227]={}
TB.RECIPE_SOURCE_TARGETS[12227]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[12228]={}
TB.RECIPE_SOURCE_TARGETS[12228]["Corporal Bluth - Stranglethorn Vale"]={{m=1434,x=37.96,y=2.99}}
TB.RECIPE_SOURCE_TARGETS[12228]["Hammon Karwn - Arathi Highlands"]={{m=1417,x=46.49,y=47.41}}
TB.RECIPE_SOURCE_TARGETS[12228]["Helenia Olden - Dustwallow Marsh"]={{m=1445,x=66.44,y=51.46}}
TB.RECIPE_SOURCE_TARGETS[12228]["Keena - Arathi Highlands"]={{m=1417,x=74.09,y=32.73}}
TB.RECIPE_SOURCE_TARGETS[12228]["Nerrist - Stranglethorn Vale"]={{m=1434,x=32.70,y=29.23}}
TB.RECIPE_SOURCE_TARGETS[12228]["Ogg'marr - Dustwallow Marsh"]={{m=1445,x=36.70,y=30.97}}
TB.RECIPE_SOURCE_TARGETS[12228]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[12229]={}
TB.RECIPE_SOURCE_TARGETS[12229]["Sheendra Tallgrass - Feralas"]={{m=1444,x=74.49,y=42.73}}
TB.RECIPE_SOURCE_TARGETS[12229]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[12229]["Vivianna - Feralas"]={{m=1444,x=31.30,y=43.46}}
TB.RECIPE_SOURCE_TARGETS[12231]={}
TB.RECIPE_SOURCE_TARGETS[12231]["Corporal Bluth - Stranglethorn Vale"]={{m=1434,x=37.96,y=2.99}}
TB.RECIPE_SOURCE_TARGETS[12231]["Nerrist - Stranglethorn Vale"]={{m=1434,x=32.70,y=29.23}}
TB.RECIPE_SOURCE_TARGETS[12231]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[12232]={}
TB.RECIPE_SOURCE_TARGETS[12232]["Banalash - Swamp of Sorrows"]={{m=1435,x=44.77,y=56.63}}
TB.RECIPE_SOURCE_TARGETS[12232]["Kireena - Desolace"]={{m=1443,x=50.98,y=53.55}}
TB.RECIPE_SOURCE_TARGETS[12232]["Ogg'marr - Dustwallow Marsh"]={{m=1445,x=36.70,y=30.97}}
TB.RECIPE_SOURCE_TARGETS[12232]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[12233]={}
TB.RECIPE_SOURCE_TARGETS[12233]["Helenia Olden - Dustwallow Marsh"]={{m=1445,x=66.44,y=51.46}}
TB.RECIPE_SOURCE_TARGETS[12233]["Janet Hommers - Desolace"]={{m=1443,x=66.19,y=6.57}}
TB.RECIPE_SOURCE_TARGETS[12233]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[12239]={}
TB.RECIPE_SOURCE_TARGETS[12239]["Helenia Olden - Dustwallow Marsh"]={{m=1445,x=66.44,y=51.46}}
TB.RECIPE_SOURCE_TARGETS[12239]["Ogg'marr - Dustwallow Marsh"]={{m=1445,x=36.70,y=30.97}}
TB.RECIPE_SOURCE_TARGETS[12239]["Searing Hatchling - Dustwallow Marsh"]={{m=1445,x=37.20,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[12239]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[12240]={}
TB.RECIPE_SOURCE_TARGETS[12240]["Janet Hommers - Desolace"]={{m=1443,x=66.19,y=6.57}}
TB.RECIPE_SOURCE_TARGETS[12240]["Kireena - Desolace"]={{m=1443,x=50.98,y=53.55}}
TB.RECIPE_SOURCE_TARGETS[12240]["Vendor-Tron 1000 - Desolace"]={{m=1443,x=60.33,y=38.12}}
TB.RECIPE_SOURCE_TARGETS[12683]={}
TB.RECIPE_SOURCE_TARGETS[12683]["Landslide - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[12687]={}
TB.RECIPE_SOURCE_TARGETS[12687]["Imperial Plate Shoulders - Tanaris"]={{m=1446,x=51.38,y=28.67}}
TB.RECIPE_SOURCE_TARGETS[12688]={}
TB.RECIPE_SOURCE_TARGETS[12688]["Imperial Plate Belt - Tanaris"]={{m=1446,x=51.38,y=28.67}}
TB.RECIPE_SOURCE_TARGETS[12690]={}
TB.RECIPE_SOURCE_TARGETS[12690]["Imperial Plate Bracer - Tanaris"]={{m=1446,x=51.38,y=28.67}}
TB.RECIPE_SOURCE_TARGETS[12691]={}
TB.RECIPE_SOURCE_TARGETS[12691]["Nekrum Gutchewer - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[12692]={}
TB.RECIPE_SOURCE_TARGETS[12692]["Atal'ai Witch Doctor - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[12692]["Shade of Eranikus - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[12696]={}
TB.RECIPE_SOURCE_TARGETS[12696]["Goraluk Anvilcrack - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[12696]["The Demon Forge - Blackrock Spire"]={{m=1428,x=32.99,y=25.17},{m=1452,x=63.79,y=73.76}}
TB.RECIPE_SOURCE_TARGETS[12697]={}
TB.RECIPE_SOURCE_TARGETS[12697]["Anvilrage Medic - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[12697]["Dreamscythe - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[12697]["Jadefire Hellcaller - Felwood"]={{m=1448,x=41.05,y=18.86}}
TB.RECIPE_SOURCE_TARGETS[12698]={}
TB.RECIPE_SOURCE_TARGETS[12698]["Arena Treasure Chest - Stranglethorn Vale"]={{m=1434,x=30.52,y=47.87}}
TB.RECIPE_SOURCE_TARGETS[12698]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[12698]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[12698]["Hive'Zora Tunneler - Silithus"]={{m=1451,x=26.43,y=61.83}}
TB.RECIPE_SOURCE_TARGETS[12698]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[12698]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[12698]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[12698]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[12699]={}
TB.RECIPE_SOURCE_TARGETS[12699]["Fiery Plate Gauntlets - Winterspring"]={{m=1452,x=60.99,y=38.78}}
TB.RECIPE_SOURCE_TARGETS[12700]={}
TB.RECIPE_SOURCE_TARGETS[12700]["Imperial Plate Boots - Tanaris"]={{m=1446,x=51.38,y=28.67}}
TB.RECIPE_SOURCE_TARGETS[12701]={}
TB.RECIPE_SOURCE_TARGETS[12701]["Imperial Plate Helm - Tanaris"]={{m=1446,x=51.38,y=28.67}}
TB.RECIPE_SOURCE_TARGETS[12702]={}
TB.RECIPE_SOURCE_TARGETS[12702]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[12703]={}
TB.RECIPE_SOURCE_TARGETS[12703]["Magnus Frostwake - Western Plaguelands"]={{m=1422,x=68.12,y=77.57}}
TB.RECIPE_SOURCE_TARGETS[12704]={}
TB.RECIPE_SOURCE_TARGETS[12704]["Highlord Omokk - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[12704]["Hydromancer Velratha - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[12705]={}
TB.RECIPE_SOURCE_TARGETS[12705]["Imperial Plate Chest - Tanaris"]={{m=1446,x=51.38,y=28.67}}
TB.RECIPE_SOURCE_TARGETS[12706]={}
TB.RECIPE_SOURCE_TARGETS[12706]["Strashaz Serpent Guard - Dustwallow Marsh"]={{m=1445,x=75.12,y=17.72}}
TB.RECIPE_SOURCE_TARGETS[12707]={}
TB.RECIPE_SOURCE_TARGETS[12707]["Scarlet Cavalier - Western Plaguelands"]={{m=1422,x=41.88,y=14.96}}
TB.RECIPE_SOURCE_TARGETS[12711]={}
TB.RECIPE_SOURCE_TARGETS[12711]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[12711]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[12711]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[12713]={}
TB.RECIPE_SOURCE_TARGETS[12713]["Blackmaw Thrall - Blackmaw Hold"]={{m=1447,x=38.58,y=33.22},{m=1447,x=38.31,y=32.29}}
TB.RECIPE_SOURCE_TARGETS[12713]["Jaedenar Guardian - Felwood"]={{m=1448,x=37.50,y=61.40}}
TB.RECIPE_SOURCE_TARGETS[12713]["Lorekeeper Polkelt - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[12713]["Thuzadin Necromancer - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12713]["Vilebranch Aman'zasi Guard - The Hinterlands"]={{m=1425,x=58.29,y=82.41}}
TB.RECIPE_SOURCE_TARGETS[12714]={}
TB.RECIPE_SOURCE_TARGETS[12714]["Strashaz Warrior - Dustwallow Marsh"]={{m=1445,x=76.96,y=18.43}}
TB.RECIPE_SOURCE_TARGETS[12715]={}
TB.RECIPE_SOURCE_TARGETS[12715]["Imperial Plate Leggings - Tanaris"]={{m=1446,x=51.38,y=28.67}}
TB.RECIPE_SOURCE_TARGETS[12717]={}
TB.RECIPE_SOURCE_TARGETS[12717]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[12717]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[12717]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[12718]={}
TB.RECIPE_SOURCE_TARGETS[12718]["Strashaz Myrmidon - Dustwallow Marsh"]={{m=1445,x=76.41,y=18.43}}
TB.RECIPE_SOURCE_TARGETS[12719]={}
TB.RECIPE_SOURCE_TARGETS[12719]["Scarlet Smith - Western Plaguelands"]={{m=1422,x=44.36,y=13.54}}
TB.RECIPE_SOURCE_TARGETS[12720]={}
TB.RECIPE_SOURCE_TARGETS[12720]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[12720]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[12720]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[12728]={}
TB.RECIPE_SOURCE_TARGETS[12728]["Goraluk Anvilcrack - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[12728]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[12728]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[12728]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[12819]={}
TB.RECIPE_SOURCE_TARGETS[12819]["Magnus Frostwake - Western Plaguelands"]={{m=1422,x=68.12,y=77.57}}
TB.RECIPE_SOURCE_TARGETS[12821]={}
TB.RECIPE_SOURCE_TARGETS[12821]["Snakestone of the Shadow Huntress - Winterspring"]={{m=1452,x=61.30,y=37.07}}
TB.RECIPE_SOURCE_TARGETS[12823]={}
TB.RECIPE_SOURCE_TARGETS[12823]["Magnus Frostwake - Western Plaguelands"]={{m=1422,x=68.12,y=77.57}}
TB.RECIPE_SOURCE_TARGETS[12824]={}
TB.RECIPE_SOURCE_TARGETS[12824]["Sweet Serenity - Winterspring"]={{m=1452,x=61.33,y=37.13}}
TB.RECIPE_SOURCE_TARGETS[12825]={}
TB.RECIPE_SOURCE_TARGETS[12825]["Corruption - Winterspring"]={{m=1452,x=61.33,y=37.19}}
TB.RECIPE_SOURCE_TARGETS[12827]={}
TB.RECIPE_SOURCE_TARGETS[12827]["Blacksmithing Plans - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12827]["Crimson Defender - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12827]["Crimson Gallant - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12827]["Crimson Priest - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12827]["Crimson Sorcerer - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12827]["Skeletal Berserker - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12827]["Skeletal Guardian - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12828]={}
TB.RECIPE_SOURCE_TARGETS[12828]["Volchan - Burning Steppes"]={{m=1428,x=74.30,y=37.82}}
TB.RECIPE_SOURCE_TARGETS[12830]={}
TB.RECIPE_SOURCE_TARGETS[12830]["Various sources - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12833]={}
TB.RECIPE_SOURCE_TARGETS[12833]["Maleki the Pallid - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12834]={}
TB.RECIPE_SOURCE_TARGETS[12834]["Goraluk Anvilcrack - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[12835]={}
TB.RECIPE_SOURCE_TARGETS[12835]["Quartermaster Zigris - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[12836]={}
TB.RECIPE_SOURCE_TARGETS[12836]["Foreman Marcrid - Western Plaguelands"]={{m=1422,x=49.04,y=32.73}}
TB.RECIPE_SOURCE_TARGETS[12837]={}
TB.RECIPE_SOURCE_TARGETS[12837]["Goraluk Anvilcrack - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[12838]={}
TB.RECIPE_SOURCE_TARGETS[12838]["Bannok Grimaxe - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[12839]={}
TB.RECIPE_SOURCE_TARGETS[12839]["Cannon Master Willey - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[12958]={}
TB.RECIPE_SOURCE_TARGETS[12958]["Alchemist Pestlezugg - Tanaris"]={{m=1446,x=50.89,y=26.96}}
TB.RECIPE_SOURCE_TARGETS[13287]={}
TB.RECIPE_SOURCE_TARGETS[13287]["Dragonmaw Centurion - Wetlands"]={{m=1437,x=49.50,y=46.13}}
TB.RECIPE_SOURCE_TARGETS[13287]["Tunkk - Arathi Highlands"]={{m=1417,x=74.84,y=34.59}}
TB.RECIPE_SOURCE_TARGETS[13288]={}
TB.RECIPE_SOURCE_TARGETS[13288]["Androd Fadran - Arathi Highlands"]={{m=1417,x=45.08,y=46.83}}
TB.RECIPE_SOURCE_TARGETS[13288]["Daggerspine Shorestalker - Hillsbrad Foothills"]={{m=1424,x=65.03,y=80.34}}
TB.RECIPE_SOURCE_TARGETS[13308]={}
TB.RECIPE_SOURCE_TARGETS[13308]["Rizz Loosebolt - Alterac Mountains"]={{m=1416,x=47.30,y=35.16}}
TB.RECIPE_SOURCE_TARGETS[13308]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[13309]={}
TB.RECIPE_SOURCE_TARGETS[13309]["Fradd Swiftgear - Wetlands"]={{m=1437,x=26.40,y=25.76}}
TB.RECIPE_SOURCE_TARGETS[13309]["Jinky Twizzlefixxit - Thousand Needles"]={{m=1441,x=77.68,y=77.90}}
TB.RECIPE_SOURCE_TARGETS[13310]={}
TB.RECIPE_SOURCE_TARGETS[13310]["Mazk Snipeshot - Stranglethorn Vale"]={{m=1434,x=28.50,y=75.12}}
TB.RECIPE_SOURCE_TARGETS[13310]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[13311]={}
TB.RECIPE_SOURCE_TARGETS[13311]["Gnaz Blunderflame - Stranglethorn Vale"]={{m=1434,x=50.98,y=35.21}}
TB.RECIPE_SOURCE_TARGETS[13311]["Venture Co. Tinkerer - Stranglethorn Vale"]={{m=1434,x=41.97,y=44.64}}
TB.RECIPE_SOURCE_TARGETS[13476]={}
TB.RECIPE_SOURCE_TARGETS[13476]["Blackrock Slayer - Burning Steppes"]={{m=1428,x=42.39,y=35.71},{m=1428,x=55.29,y=53.96},{m=1428,x=41.20,y=55.26}}
TB.RECIPE_SOURCE_TARGETS[13477]={}
TB.RECIPE_SOURCE_TARGETS[13477]["Algernon - Undercity"]={{m=1458,x=51.71,y=74.67}}
TB.RECIPE_SOURCE_TARGETS[13477]["Ulthir - Darnassus"]={{m=1457,x=55.84,y=24.47}}
TB.RECIPE_SOURCE_TARGETS[13478]={}
TB.RECIPE_SOURCE_TARGETS[13478]["Kor'geld - Orgrimmar"]={{m=1454,x=56.05,y=34.12}}
TB.RECIPE_SOURCE_TARGETS[13478]["Soolie Berryfizz - Ironforge"]={{m=1455,x=66.23,y=54.52}}
TB.RECIPE_SOURCE_TARGETS[13479]={}
TB.RECIPE_SOURCE_TARGETS[13479]["Scarlet Archmage - Eastern Plaguelands"]={{m=1423,x=76.22,y=71.05}}
TB.RECIPE_SOURCE_TARGETS[13479]["Scarlet Cleric - Eastern Plaguelands"]={{m=1423,x=70.73,y=71.47}}
TB.RECIPE_SOURCE_TARGETS[13479]["Scarlet Curate - Eastern Plaguelands"]={{m=1423,x=76.31,y=71.06}}
TB.RECIPE_SOURCE_TARGETS[13479]["Scarlet Enchanter - Eastern Plaguelands"]={{m=1423,x=72.56,y=70.12}}
TB.RECIPE_SOURCE_TARGETS[13481]={}
TB.RECIPE_SOURCE_TARGETS[13481]["Small Brown-wrapped Package - Un'Goro Crater"]={{m=1449,x=43.63,y=7.17}}
TB.RECIPE_SOURCE_TARGETS[13482]={}
TB.RECIPE_SOURCE_TARGETS[13482]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[13482]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[13482]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[13483]={}
TB.RECIPE_SOURCE_TARGETS[13483]["Guzzler - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[13483]["Plugger Spazzring - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[13484]={}
TB.RECIPE_SOURCE_TARGETS[13484]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[13485]={}
TB.RECIPE_SOURCE_TARGETS[13485]["Magnus Frostwake - Western Plaguelands"]={{m=1422,x=68.12,y=77.57}}
TB.RECIPE_SOURCE_TARGETS[13487]={}
TB.RECIPE_SOURCE_TARGETS[13487]["Doomforge Dragoon - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[13490]={}
TB.RECIPE_SOURCE_TARGETS[13490]["Ragereaver Golem - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[13491]={}
TB.RECIPE_SOURCE_TARGETS[13491]["Jadefire Rogue - Felwood"]={{m=1448,x=36.90,y=66.85}}
TB.RECIPE_SOURCE_TARGETS[13491]["Legashi Rogue - Azshara"]={{m=1447,x=66.55,y=17.64},{m=1447,x=61.44,y=24.97},{m=1447,x=52.06,y=19.08}}
TB.RECIPE_SOURCE_TARGETS[13494]={}
TB.RECIPE_SOURCE_TARGETS[13494]["Firebrand Invoker - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[13494]["Firebrand Pyromancer - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[13494]["Trash Loot - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[13495]={}
TB.RECIPE_SOURCE_TARGETS[13495]["Frostmaul Giant - Winterspring"]={{m=1452,x=62.56,y=69.55}}
TB.RECIPE_SOURCE_TARGETS[13496]={}
TB.RECIPE_SOURCE_TARGETS[13496]["Decaying Horror - Western Plaguelands"]={{m=1422,x=61.63,y=36.21}}
TB.RECIPE_SOURCE_TARGETS[13496]["Rotting Behemoth - Western Plaguelands"]={{m=1422,x=62.40,y=35.45}}
TB.RECIPE_SOURCE_TARGETS[13497]={}
TB.RECIPE_SOURCE_TARGETS[13497]["Cobalt Mageweaver - Winterspring"]={{m=1452,x=57.39,y=53.05}}
TB.RECIPE_SOURCE_TARGETS[13499]={}
TB.RECIPE_SOURCE_TARGETS[13499]["Dark Adept - Eastern Plaguelands"]={{m=1423,x=34.29,y=42.49},{m=1423,x=73.57,y=34.08},{m=1423,x=57.72,y=30.18}}
TB.RECIPE_SOURCE_TARGETS[13499]["Shadowmage - Eastern Plaguelands"]={{m=1423,x=34.29,y=42.49},{m=1423,x=73.57,y=34.08},{m=1423,x=57.72,y=30.18}}
TB.RECIPE_SOURCE_TARGETS[13501]={}
TB.RECIPE_SOURCE_TARGETS[13501]["Darkmaster Gandling - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[13501]["Magnus Frostwake - Western Plaguelands"]={{m=1422,x=68.12,y=77.57}}
TB.RECIPE_SOURCE_TARGETS[13517]={}
TB.RECIPE_SOURCE_TARGETS[13517]["Dala Fairmaw - Mount Hyjal"]={{m=2482,x=21.00,y=78.40}}
TB.RECIPE_SOURCE_TARGETS[13519]={}
TB.RECIPE_SOURCE_TARGETS[13519]["General Drakkisath - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[13520]={}
TB.RECIPE_SOURCE_TARGETS[13520]["Balnazzar - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[13520]["Grand Crusader Dathrohan - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[13521]={}
TB.RECIPE_SOURCE_TARGETS[13521]["Ras Frostwhisper - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[13521]["Ras Frostwhisperer - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[13522]={}
TB.RECIPE_SOURCE_TARGETS[13522]["Gyth - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[13939]={}
TB.RECIPE_SOURCE_TARGETS[13939]["Gikkix - Tanaris"]={{m=1446,x=66.64,y=22.08}}
TB.RECIPE_SOURCE_TARGETS[13940]={}
TB.RECIPE_SOURCE_TARGETS[13940]["Kelsey Yance - Stranglethorn Vale"]={{m=1434,x=28.23,y=74.34}}
TB.RECIPE_SOURCE_TARGETS[13941]={}
TB.RECIPE_SOURCE_TARGETS[13941]["Kelsey Yance - Stranglethorn Vale"]={{m=1434,x=28.23,y=74.34}}
TB.RECIPE_SOURCE_TARGETS[13942]={}
TB.RECIPE_SOURCE_TARGETS[13942]["Gikkix - Tanaris"]={{m=1446,x=66.64,y=22.08}}
TB.RECIPE_SOURCE_TARGETS[13943]={}
TB.RECIPE_SOURCE_TARGETS[13943]["Kelsey Yance - Stranglethorn Vale"]={{m=1434,x=28.23,y=74.34}}
TB.RECIPE_SOURCE_TARGETS[13945]={}
TB.RECIPE_SOURCE_TARGETS[13945]["Gikkix - Tanaris"]={{m=1446,x=66.64,y=22.08}}
TB.RECIPE_SOURCE_TARGETS[13946]={}
TB.RECIPE_SOURCE_TARGETS[13946]["Gikkix - Tanaris"]={{m=1446,x=66.64,y=22.08}}
TB.RECIPE_SOURCE_TARGETS[13947]={}
TB.RECIPE_SOURCE_TARGETS[13947]["Sheendra Tallgrass - Feralas"]={{m=1444,x=74.49,y=42.73}}
TB.RECIPE_SOURCE_TARGETS[13947]["Vivianna - Feralas"]={{m=1444,x=31.30,y=43.46}}
TB.RECIPE_SOURCE_TARGETS[13948]={}
TB.RECIPE_SOURCE_TARGETS[13948]["Sheendra Tallgrass - Feralas"]={{m=1444,x=74.49,y=42.73}}
TB.RECIPE_SOURCE_TARGETS[13948]["Vivianna - Feralas"]={{m=1444,x=31.30,y=43.46}}
TB.RECIPE_SOURCE_TARGETS[13949]={}
TB.RECIPE_SOURCE_TARGETS[13949]["Sheendra Tallgrass - Feralas"]={{m=1444,x=74.49,y=42.73}}
TB.RECIPE_SOURCE_TARGETS[13949]["Vivianna - Feralas"]={{m=1444,x=31.30,y=43.46}}
TB.RECIPE_SOURCE_TARGETS[14468]={}
TB.RECIPE_SOURCE_TARGETS[14468]["Ice Thistle Yeti - Winterspring"]={{m=1452,x=52.41,y=32.44}}
TB.RECIPE_SOURCE_TARGETS[14468]["Qia - Winterspring"]={{m=1452,x=61.20,y=37.21},{m=1452,x=61.20,y=37.20}}
TB.RECIPE_SOURCE_TARGETS[14469]={}
TB.RECIPE_SOURCE_TARGETS[14469]["Darnall - Moonglade"]={{m=1450,x=51.47,y=33.25}}
TB.RECIPE_SOURCE_TARGETS[14471]={}
TB.RECIPE_SOURCE_TARGETS[14471]["Twilight Fire Guard - Searing Gorge"]={{m=1427,x=20.81,y=35.85},{m=1427,x=26.08,y=26.13}}
TB.RECIPE_SOURCE_TARGETS[14472]={}
TB.RECIPE_SOURCE_TARGETS[14472]["Darnall - Moonglade"]={{m=1450,x=51.47,y=33.25}}
TB.RECIPE_SOURCE_TARGETS[14473]={}
TB.RECIPE_SOURCE_TARGETS[14473]["Lingering Highborne - Azshara"]={{m=1447,x=39.38,y=50.33}}
TB.RECIPE_SOURCE_TARGETS[14474]={}
TB.RECIPE_SOURCE_TARGETS[14474]["Constrictor Vine - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[14476]={}
TB.RECIPE_SOURCE_TARGETS[14476]["Twilight Fire Guard - Searing Gorge"]={{m=1427,x=20.81,y=35.85},{m=1427,x=26.08,y=26.13}}
TB.RECIPE_SOURCE_TARGETS[14477]={}
TB.RECIPE_SOURCE_TARGETS[14477]["Lingering Highborne - Azshara"]={{m=1447,x=39.38,y=50.33}}
TB.RECIPE_SOURCE_TARGETS[14477]["Unseen Servant - Eastern Plaguelands"]={{m=1423,x=52.90,y=55.80}}
TB.RECIPE_SOURCE_TARGETS[14478]={}
TB.RECIPE_SOURCE_TARGETS[14478]["Anvilrage Guardsman - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[14479]={}
TB.RECIPE_SOURCE_TARGETS[14479]["General Angerforge - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[14480]={}
TB.RECIPE_SOURCE_TARGETS[14480]["Unseen Servant - Eastern Plaguelands"]={{m=1423,x=52.90,y=55.80}}
TB.RECIPE_SOURCE_TARGETS[14481]={}
TB.RECIPE_SOURCE_TARGETS[14481]["Qia - Winterspring"]={{m=1452,x=61.20,y=37.21},{m=1452,x=61.20,y=37.20}}
TB.RECIPE_SOURCE_TARGETS[14482]={}
TB.RECIPE_SOURCE_TARGETS[14482]["Thaurissan Firewalker - Burning Steppes"]={{m=1428,x=63.92,y=40.91}}
TB.RECIPE_SOURCE_TARGETS[14483]={}
TB.RECIPE_SOURCE_TARGETS[14483]["Lorelae Wintersong - Moonglade"]={{m=1450,x=48.24,y=40.14}}
TB.RECIPE_SOURCE_TARGETS[14485]={}
TB.RECIPE_SOURCE_TARGETS[14485]["Dark Summoner - Eastern Plaguelands"]={{m=1423,x=52.68,y=60.08},{m=1423,x=22.69,y=29.18},{m=1423,x=27.91,y=17.66}}
TB.RECIPE_SOURCE_TARGETS[14486]={}
TB.RECIPE_SOURCE_TARGETS[14486]["Overmaster Pyron - Blackrock Mountain"]={{m=1427,x=25.40,y=80.10}}
TB.RECIPE_SOURCE_TARGETS[14488]={}
TB.RECIPE_SOURCE_TARGETS[14488]["Darnall - Moonglade"]={{m=1450,x=51.47,y=33.25}}
TB.RECIPE_SOURCE_TARGETS[14489]={}
TB.RECIPE_SOURCE_TARGETS[14489]["Doctor Theolen Krastinov - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[14490]={}
TB.RECIPE_SOURCE_TARGETS[14490]["Thaurissan Firewalker - Burning Steppes"]={{m=1428,x=63.92,y=40.91}}
TB.RECIPE_SOURCE_TARGETS[14491]={}
TB.RECIPE_SOURCE_TARGETS[14491]["Phalanx - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[14493]={}
TB.RECIPE_SOURCE_TARGETS[14493]["Cobalt Mageweaver - Winterspring"]={{m=1452,x=57.39,y=53.05}}
TB.RECIPE_SOURCE_TARGETS[14495]={}
TB.RECIPE_SOURCE_TARGETS[14495]["Spectral Citizen - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[14495]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[14496]={}
TB.RECIPE_SOURCE_TARGETS[14496]["Balnazzar - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[14499]={}
TB.RECIPE_SOURCE_TARGETS[14499]["Rage Talon Dragonspawn - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[14500]={}
TB.RECIPE_SOURCE_TARGETS[14500]["Dark Caster - Eastern Plaguelands"]={{m=1423,x=51.62,y=57.60}}
TB.RECIPE_SOURCE_TARGETS[14501]={}
TB.RECIPE_SOURCE_TARGETS[14501]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[14501]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[14501]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[14504]={}
TB.RECIPE_SOURCE_TARGETS[14504]["Blazing Fireguard - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[14504]["Crimson Guardsman - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[14504]["Firebrand Grunt - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[14505]={}
TB.RECIPE_SOURCE_TARGETS[14505]["Dark Caster - Eastern Plaguelands"]={{m=1423,x=51.62,y=57.60}}
TB.RECIPE_SOURCE_TARGETS[14506]={}
TB.RECIPE_SOURCE_TARGETS[14506]["Ghoul Ravener - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[14508]={}
TB.RECIPE_SOURCE_TARGETS[14508]["Thuzadin Acolyte - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[14509]={}
TB.RECIPE_SOURCE_TARGETS[14509]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[14509]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[14509]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[14510]={}
TB.RECIPE_SOURCE_TARGETS[14510]["Rage Talon Flamescale - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[14511]={}
TB.RECIPE_SOURCE_TARGETS[14511]["Blackhand Assassin - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[14511]["Blackhand Iron Guard - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[14511]["Blackwing Warlock - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[14511]["Firelord - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[14511]["Gurubashi Bat Rider - Zul'Gurub"]={{m=1434,x=53.99,y=17.57}}
TB.RECIPE_SOURCE_TARGETS[14511]["Lava Surger - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[14511]["Molten Destroyer - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[14511]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[14511]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[14511]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[14511]["Tomb Horror - Naxxramas"]={{m=1423,x=34.25,y=19.45}}
TB.RECIPE_SOURCE_TARGETS[14512]={}
TB.RECIPE_SOURCE_TARGETS[14512]["Balnazzar - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[14512]["Grand Crusader Dathrohan - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[14513]={}
TB.RECIPE_SOURCE_TARGETS[14513]["Firebrand Pyromancer - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[14513]["Trash Loot - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[14514]={}
TB.RECIPE_SOURCE_TARGETS[14514]["Darkmaster Gandling - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[14526]={}
TB.RECIPE_SOURCE_TARGETS[14526]["Qia - Winterspring"]={{m=1452,x=61.20,y=37.21},{m=1452,x=61.20,y=37.20}}
TB.RECIPE_SOURCE_TARGETS[14627]={}
TB.RECIPE_SOURCE_TARGETS[14627]["Danielle Zipstitch - Duskwood"]={{m=1431,x=75.87,y=45.56}}
TB.RECIPE_SOURCE_TARGETS[14630]={}
TB.RECIPE_SOURCE_TARGETS[14630]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[14630]["Xizk Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.71,y=76.89}}
TB.RECIPE_SOURCE_TARGETS[14634]={}
TB.RECIPE_SOURCE_TARGETS[14634]["Bro'kin - Alterac Mountains"]={{m=1416,x=38.24,y=38.87}}
TB.RECIPE_SOURCE_TARGETS[14635]={}
TB.RECIPE_SOURCE_TARGETS[14635]["Haunting Phantasm - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[14635]["Rikqiz - Stranglethorn Vale"]={{m=1434,x=28.49,y=76.05}}
TB.RECIPE_SOURCE_TARGETS[14639]={}
TB.RECIPE_SOURCE_TARGETS[14639]["Black Ooze - Wetlands"]={{m=1437,x=58.89,y=28.89}}
TB.RECIPE_SOURCE_TARGETS[14639]["Fradd Swiftgear - Wetlands"]={{m=1437,x=26.40,y=25.76}}
TB.RECIPE_SOURCE_TARGETS[14639]["Gagsprocket - The Barrens"]={{m=1413,x=62.64,y=36.27}}
TB.RECIPE_SOURCE_TARGETS[14639]["Namdo Bizzfizzle - Dun Morogh"]={{m=1426,x=21.86,y=31.86}}
TB.RECIPE_SOURCE_TARGETS[14639]["Tar Ooze - Excavation Site: Wetlands"]={{m=1437,x=24.50,y=73.40}}
TB.RECIPE_SOURCE_TARGETS[15724]={}
TB.RECIPE_SOURCE_TARGETS[15724]["Zannok Hidepiercer - Silithus"]={{m=1451,x=82.00,y=17.74}}
TB.RECIPE_SOURCE_TARGETS[15725]={}
TB.RECIPE_SOURCE_TARGETS[15725]["Leonard Porter - Western Plaguelands"]={{m=1422,x=43.08,y=84.31}}
TB.RECIPE_SOURCE_TARGETS[15725]["Werg Thickblade - Tirisfal Glades"]={{m=1420,x=83.30,y=69.72}}
TB.RECIPE_SOURCE_TARGETS[15726]={}
TB.RECIPE_SOURCE_TARGETS[15726]["Atal'ai Witch Doctor - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[15726]["Masat T'andr - Swamp of Sorrows"]={{m=1435,x=26.46,y=31.47}}
TB.RECIPE_SOURCE_TARGETS[15727]={}
TB.RECIPE_SOURCE_TARGETS[15727]["Portal Seeker - Blasted Lands"]={{m=1419,x=44.31,y=33.60},{m=1419,x=55.25,y=44.07}}
TB.RECIPE_SOURCE_TARGETS[15727]["Shadowsworn Thug - Blasted Lands"]={{m=1419,x=65.15,y=34.04}}
TB.RECIPE_SOURCE_TARGETS[15728]={}
TB.RECIPE_SOURCE_TARGETS[15728]["Legashi Rogue - Azshara"]={{m=1447,x=66.55,y=17.64},{m=1447,x=61.44,y=24.97},{m=1447,x=52.06,y=19.08}}
TB.RECIPE_SOURCE_TARGETS[15729]={}
TB.RECIPE_SOURCE_TARGETS[15729]["Blimo Gadgetspring - Azshara"]={{m=1447,x=45.21,y=90.85}}
TB.RECIPE_SOURCE_TARGETS[15730]={}
TB.RECIPE_SOURCE_TARGETS[15730]["General Drakkisath - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[15731]={}
TB.RECIPE_SOURCE_TARGETS[15731]["Ancient Stone Keeper - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[15732]={}
TB.RECIPE_SOURCE_TARGETS[15732]["Firegut Brute - Burning Steppes"]={{m=1428,x=81.88,y=42.05}}
TB.RECIPE_SOURCE_TARGETS[15733]={}
TB.RECIPE_SOURCE_TARGETS[15733]["Murk Worm - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[15733]["Trash Loot - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[15734]={}
TB.RECIPE_SOURCE_TARGETS[15734]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[15734]["Pratt McGrubben - Feralas"]={{m=1444,x=30.63,y=42.71}}
TB.RECIPE_SOURCE_TARGETS[15735]={}
TB.RECIPE_SOURCE_TARGETS[15735]["Gigget Zipcoil - The Hinterlands"]={{m=1425,x=34.46,y=38.59}}
TB.RECIPE_SOURCE_TARGETS[15735]["Vilebranch Hideskinner - The Hinterlands"]={{m=1425,x=63.55,y=73.13}}
TB.RECIPE_SOURCE_TARGETS[15738]={}
TB.RECIPE_SOURCE_TARGETS[15738]["Blackrock Soldier - Burning Steppes"]={{m=1428,x=45.02,y=56.80}}
TB.RECIPE_SOURCE_TARGETS[15739]={}
TB.RECIPE_SOURCE_TARGETS[15739]["Jaedenar Cultist - Felwood"]={{m=1448,x=37.72,y=61.33}}
TB.RECIPE_SOURCE_TARGETS[15740]={}
TB.RECIPE_SOURCE_TARGETS[15740]["Qia - Winterspring"]={{m=1452,x=61.20,y=37.21},{m=1452,x=61.20,y=37.20}}
TB.RECIPE_SOURCE_TARGETS[15741]={}
TB.RECIPE_SOURCE_TARGETS[15741]["Leonard Porter - Western Plaguelands"]={{m=1422,x=43.08,y=84.31}}
TB.RECIPE_SOURCE_TARGETS[15741]["Werg Thickblade - Tirisfal Glades"]={{m=1420,x=83.30,y=69.72}}
TB.RECIPE_SOURCE_TARGETS[15742]={}
TB.RECIPE_SOURCE_TARGETS[15742]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[15744]={}
TB.RECIPE_SOURCE_TARGETS[15744]["Jadefire Trickster - Felwood"]={{m=1448,x=42.81,y=16.94}}
TB.RECIPE_SOURCE_TARGETS[15747]={}
TB.RECIPE_SOURCE_TARGETS[15747]["Winterfall Den Watcher - Winterspring"]={{m=1452,x=66.97,y=34.49},{m=1452,x=30.34,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[15748]={}
TB.RECIPE_SOURCE_TARGETS[15748]["Blackrock Slayer - Burning Steppes"]={{m=1428,x=42.39,y=35.71},{m=1428,x=55.29,y=53.96},{m=1428,x=41.20,y=55.26}}
TB.RECIPE_SOURCE_TARGETS[15749]={}
TB.RECIPE_SOURCE_TARGETS[15749]["Firebrand Grunt - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[15749]["Trash Loot - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[15751]={}
TB.RECIPE_SOURCE_TARGETS[15751]["Blimo Gadgetspring - Azshara"]={{m=1447,x=45.21,y=90.85}}
TB.RECIPE_SOURCE_TARGETS[15751]["Cliff Walker - Azshara"]={{m=1447,x=16.82,y=53.81}}
TB.RECIPE_SOURCE_TARGETS[15752]={}
TB.RECIPE_SOURCE_TARGETS[15752]["Deadwood Shaman - Felwood"]={{m=1448,x=62.33,y=9.25}}
TB.RECIPE_SOURCE_TARGETS[15753]={}
TB.RECIPE_SOURCE_TARGETS[15753]["Arkkoran Oracle - Azshara"]={{m=1447,x=77.17,y=42.60}}
TB.RECIPE_SOURCE_TARGETS[15756]={}
TB.RECIPE_SOURCE_TARGETS[15756]["Jase Farlane - Eastern Plaguelands"]={{m=1423,x=70.86,y=48.06}}
TB.RECIPE_SOURCE_TARGETS[15758]={}
TB.RECIPE_SOURCE_TARGETS[15758]["Devilsaur - Un'Goro Crater"]={{m=1449,x=34.60,y=22.37}}
TB.RECIPE_SOURCE_TARGETS[15758]["Nergal - Un'Goro Crater"]={{m=1449,x=43.27,y=7.73}}
TB.RECIPE_SOURCE_TARGETS[15759]={}
TB.RECIPE_SOURCE_TARGETS[15759]["Guzzler - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[15759]["Plugger Spazzring - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[15760]={}
TB.RECIPE_SOURCE_TARGETS[15760]["Vilebranch Hideskinner - The Hinterlands"]={{m=1425,x=63.55,y=73.13}}
TB.RECIPE_SOURCE_TARGETS[15761]={}
TB.RECIPE_SOURCE_TARGETS[15761]["Winterfall Totemic - Winterspring"]={{m=1452,x=40.07,y=43.41},{m=1452,x=32.41,y=37.65}}
TB.RECIPE_SOURCE_TARGETS[15762]={}
TB.RECIPE_SOURCE_TARGETS[15762]["Zannok Hidepiercer - Silithus"]={{m=1451,x=82.00,y=17.74}}
TB.RECIPE_SOURCE_TARGETS[15763]={}
TB.RECIPE_SOURCE_TARGETS[15763]["Cliff Breaker - Azshara"]={{m=1447,x=52.40,y=81.73},{m=1447,x=75.65,y=16.23}}
TB.RECIPE_SOURCE_TARGETS[15764]={}
TB.RECIPE_SOURCE_TARGETS[15764]["Son of Arkkoroc - Azshara"]={{m=1447,x=56.45,y=57.82}}
TB.RECIPE_SOURCE_TARGETS[15765]={}
TB.RECIPE_SOURCE_TARGETS[15765]["Blackhand Incarcerator - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[15768]={}
TB.RECIPE_SOURCE_TARGETS[15768]["Ghoul Ravener - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[15768]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[15770]={}
TB.RECIPE_SOURCE_TARGETS[15770]["Anvilrage Marshal - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[15770]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[15771]={}
TB.RECIPE_SOURCE_TARGETS[15771]["Decaying Horror - Western Plaguelands"]={{m=1422,x=61.63,y=36.21}}
TB.RECIPE_SOURCE_TARGETS[15772]={}
TB.RECIPE_SOURCE_TARGETS[15772]["Cloned Ooze - Un'Goro Crater"]={{m=1449,x=59.39,y=60.37},{m=1449,x=45.44,y=66.04},{m=1449,x=46.45,y=25.45}}
TB.RECIPE_SOURCE_TARGETS[15772]["Glutinous Ooze - Un'Goro Crater"]={{m=1449,x=36.72,y=40.45},{m=1449,x=33.15,y=62.24},{m=1449,x=34.13,y=75.79}}
TB.RECIPE_SOURCE_TARGETS[15772]["Muculent Ooze - Un'Goro Crater"]={{m=1449,x=67.90,y=36.37}}
TB.RECIPE_SOURCE_TARGETS[15772]["Primal Ooze - Un'Goro Crater"]={{m=1449,x=51.39,y=66.60},{m=1449,x=58.22,y=45.48}}
TB.RECIPE_SOURCE_TARGETS[15773]={}
TB.RECIPE_SOURCE_TARGETS[15773]["Spectral Researcher - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[15773]["Trash Loot - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[15774]={}
TB.RECIPE_SOURCE_TARGETS[15774]["Blackrock Battlemaster - Burning Steppes"]={{m=1428,x=40.04,y=33.84}}
TB.RECIPE_SOURCE_TARGETS[15775]={}
TB.RECIPE_SOURCE_TARGETS[15775]["Firebrand Legionnaire - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[15775]["Trash Loot - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[15776]={}
TB.RECIPE_SOURCE_TARGETS[15776]["Scholomance Dark Summoner - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[15776]["Trash Loot - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[15777]={}
TB.RECIPE_SOURCE_TARGETS[15777]["Crimson Battle Mage - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[15777]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[15779]={}
TB.RECIPE_SOURCE_TARGETS[15779]["Winterfall Ursa - Winterspring"]={{m=1452,x=66.64,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[15781]={}
TB.RECIPE_SOURCE_TARGETS[15781]["Anvilrage Captain - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[15781]["Magmus - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[15781]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[16041]={}
TB.RECIPE_SOURCE_TARGETS[16041]["Gearcutter Cogspinner - Ironforge"]={{m=1455,x=67.84,y=42.50}}
TB.RECIPE_SOURCE_TARGETS[16041]["Sovik - Orgrimmar"]={{m=1454,x=75.49,y=25.36}}
TB.RECIPE_SOURCE_TARGETS[16042]={}
TB.RECIPE_SOURCE_TARGETS[16042]["Gearcutter Cogspinner - Ironforge"]={{m=1455,x=67.84,y=42.50}}
TB.RECIPE_SOURCE_TARGETS[16042]["Sovik - Orgrimmar"]={{m=1454,x=75.49,y=25.36}}
TB.RECIPE_SOURCE_TARGETS[16043]={}
TB.RECIPE_SOURCE_TARGETS[16043]["Trash Loot - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[16045]={}
TB.RECIPE_SOURCE_TARGETS[16045]["Spitelash Siren - Azshara"]={{m=1447,x=44.37,y=53.93}}
TB.RECIPE_SOURCE_TARGETS[16046]={}
TB.RECIPE_SOURCE_TARGETS[16046]["Kor'gar - Riverglades"]={{m=2548,x=77.62,y=50.92}}
TB.RECIPE_SOURCE_TARGETS[16046]["Xizzer Fizzbolt - Winterspring"]={{m=1452,x=60.80,y=38.60}}
TB.RECIPE_SOURCE_TARGETS[16047]={}
TB.RECIPE_SOURCE_TARGETS[16047]["Kor'gar - Riverglades"]={{m=2548,x=77.62,y=50.92}}
TB.RECIPE_SOURCE_TARGETS[16047]["Xizzer Fizzbolt - Winterspring"]={{m=1452,x=60.80,y=38.60}}
TB.RECIPE_SOURCE_TARGETS[16048]={}
TB.RECIPE_SOURCE_TARGETS[16048]["Doomforge Craftsman - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[16048]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[16049]={}
TB.RECIPE_SOURCE_TARGETS[16049]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[16049]["Weapon Technician - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[16050]={}
TB.RECIPE_SOURCE_TARGETS[16050]["Xizzer Fizzbolt - Winterspring"]={{m=1452,x=60.80,y=38.60}}
TB.RECIPE_SOURCE_TARGETS[16052]={}
TB.RECIPE_SOURCE_TARGETS[16052]["Crimson Inquisitor - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[16052]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[16053]={}
TB.RECIPE_SOURCE_TARGETS[16053]["Doomforge Arcanasmith - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[16053]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[16054]={}
TB.RECIPE_SOURCE_TARGETS[16054]["Cobalt Mageweaver - Winterspring"]={{m=1452,x=57.39,y=53.05}}
TB.RECIPE_SOURCE_TARGETS[16055]={}
TB.RECIPE_SOURCE_TARGETS[16055]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[16056]={}
TB.RECIPE_SOURCE_TARGETS[16056]["Mossflayer Shadowhunter - Eastern Plaguelands"]={{m=1423,x=62.31,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[16110]={}
TB.RECIPE_SOURCE_TARGETS[16110]["Bale - Felwood"]={{m=1448,x=34.75,y=53.23}}
TB.RECIPE_SOURCE_TARGETS[16110]["Himmik - Winterspring"]={{m=1452,x=61.33,y=39.16}}
TB.RECIPE_SOURCE_TARGETS[16110]["Malygen - Felwood"]={{m=1448,x=62.32,y=25.64}}
TB.RECIPE_SOURCE_TARGETS[16111]={}
TB.RECIPE_SOURCE_TARGETS[16111]["Banalash - Swamp of Sorrows"]={{m=1435,x=44.77,y=56.63}}
TB.RECIPE_SOURCE_TARGETS[16111]["Kriggon Talsone - Westfall"]={{m=1436,x=36.23,y=90.18}}
TB.RECIPE_SOURCE_TARGETS[16111]["Uthok - Stranglethorn Vale"]={{m=1434,x=31.55,y=27.95}}
TB.RECIPE_SOURCE_TARGETS[16112]={}
TB.RECIPE_SOURCE_TARGETS[16112]["Balai Lok'Wein - Dustwallow Marsh"]={{m=1445,x=36.49,y=30.36}}
TB.RECIPE_SOURCE_TARGETS[16112]["Deneb Walker - Arathi Highlands"]={{m=1417,x=26.97,y=58.83}}
TB.RECIPE_SOURCE_TARGETS[16113]={}
TB.RECIPE_SOURCE_TARGETS[16113]["Balai Lok'Wein - Dustwallow Marsh"]={{m=1445,x=36.49,y=30.36}}
TB.RECIPE_SOURCE_TARGETS[16113]["Deneb Walker - Arathi Highlands"]={{m=1417,x=26.97,y=58.83}}
TB.RECIPE_SOURCE_TARGETS[16214]={}
TB.RECIPE_SOURCE_TARGETS[16214]["Vilebranch Shadowcaster - The Hinterlands"]={{m=1425,x=64.97,y=71.30}}
TB.RECIPE_SOURCE_TARGETS[16215]={}
TB.RECIPE_SOURCE_TARGETS[16215]["Rotgrip - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[16216]={}
TB.RECIPE_SOURCE_TARGETS[16216]["Atal'ai Witch Doctor - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[16216]["Trash Loot - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[16217]={}
TB.RECIPE_SOURCE_TARGETS[16217]["Daniel Bartlett - Undercity"]={{m=1458,x=64.05,y=37.37}}
TB.RECIPE_SOURCE_TARGETS[16217]["Mythrin'dir - Darnassus"]={{m=1457,x=60.96,y=17.67}}
TB.RECIPE_SOURCE_TARGETS[16219]={}
TB.RECIPE_SOURCE_TARGETS[16219]["Legashi Rogue - Azshara"]={{m=1447,x=66.55,y=17.64},{m=1447,x=61.44,y=24.97},{m=1447,x=52.06,y=19.08}}
TB.RECIPE_SOURCE_TARGETS[16221]={}
TB.RECIPE_SOURCE_TARGETS[16221]["Blackrock Sorcerer - Burning Steppes"]={{m=1428,x=49.80,y=54.05}}
TB.RECIPE_SOURCE_TARGETS[16221]["Qia - Winterspring"]={{m=1452,x=61.20,y=37.21},{m=1452,x=61.20,y=37.20}}
TB.RECIPE_SOURCE_TARGETS[16222]={}
TB.RECIPE_SOURCE_TARGETS[16222]["Scarlet Warder - Eastern Plaguelands"]={{m=1423,x=71.34,y=71.01},{m=1423,x=59.52,y=70.47}}
TB.RECIPE_SOURCE_TARGETS[16223]={}
TB.RECIPE_SOURCE_TARGETS[16223]["Anguished Highborne - Winterspring"]={{m=1452,x=52.15,y=44.67}}
TB.RECIPE_SOURCE_TARGETS[16224]={}
TB.RECIPE_SOURCE_TARGETS[16224]["Gordok Mage-Lord - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[16224]["Lorelae Wintersong - Moonglade"]={{m=1450,x=48.24,y=40.14}}
TB.RECIPE_SOURCE_TARGETS[16242]={}
TB.RECIPE_SOURCE_TARGETS[16242]["Scarlet Enchanter - Eastern Plaguelands"]={{m=1423,x=72.56,y=70.12}}
TB.RECIPE_SOURCE_TARGETS[16243]={}
TB.RECIPE_SOURCE_TARGETS[16243]["Lorelae Wintersong - Moonglade"]={{m=1450,x=48.24,y=40.14}}
TB.RECIPE_SOURCE_TARGETS[16244]={}
TB.RECIPE_SOURCE_TARGETS[16244]["Spirestone Mystic - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16244]["Trash Loot - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16245]={}
TB.RECIPE_SOURCE_TARGETS[16245]["Maleki the Pallid - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[16246]={}
TB.RECIPE_SOURCE_TARGETS[16246]["Deadwind Warlock - Deadwind Pass"]={{m=1430,x=63.32,y=75.30},{m=1430,x=60.51,y=61.69}}
TB.RECIPE_SOURCE_TARGETS[16247]={}
TB.RECIPE_SOURCE_TARGETS[16247]["Blackhand Elite - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16247]["Trash Loot - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16248]={}
TB.RECIPE_SOURCE_TARGETS[16248]["Thuzadin Shadowcaster - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[16248]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[16249]={}
TB.RECIPE_SOURCE_TARGETS[16249]["Crimson Sorcerer - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[16249]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[16250]={}
TB.RECIPE_SOURCE_TARGETS[16250]["Highlord Omokk - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16250]["Shadow Hunter Vosh'gajin - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16250]["Spirestone Warlord - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16250]["Trash Loot - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16250]["Various sources - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16250]["War Master Voone - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16251]={}
TB.RECIPE_SOURCE_TARGETS[16251]["Atal'ai High Priest - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[16251]["Hearthsinger Forresten - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[16251]["Magistrate Barthilas - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[16251]["Spirestone Warlord - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[16252]={}
TB.RECIPE_SOURCE_TARGETS[16252]["Scarlet Archmage - Eastern Plaguelands"]={{m=1423,x=76.22,y=71.05}}
TB.RECIPE_SOURCE_TARGETS[16252]["Scarlet Spellbinder - Western Plaguelands"]={{m=1422,x=54.94,y=23.25},{m=1422,x=55.40,y=34.34}}
TB.RECIPE_SOURCE_TARGETS[16253]={}
TB.RECIPE_SOURCE_TARGETS[16253]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[16254]={}
TB.RECIPE_SOURCE_TARGETS[16254]["Spectral Researcher - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[16254]["Trash Loot - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[16255]={}
TB.RECIPE_SOURCE_TARGETS[16255]["Scholomance Adept - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[16255]["Trash Loot - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[16767]={}
TB.RECIPE_SOURCE_TARGETS[16767]["Grizzek - Riverglades"]={{m=2548,x=76.65,y=53.16}}
TB.RECIPE_SOURCE_TARGETS[16767]["Jabbey - Tanaris"]={{m=1446,x=67.01,y=21.99}}
TB.RECIPE_SOURCE_TARGETS[17017]={}
TB.RECIPE_SOURCE_TARGETS[17017]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17018]={}
TB.RECIPE_SOURCE_TARGETS[17018]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17022]={}
TB.RECIPE_SOURCE_TARGETS[17022]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17023]={}
TB.RECIPE_SOURCE_TARGETS[17023]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17025]={}
TB.RECIPE_SOURCE_TARGETS[17025]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17049]={}
TB.RECIPE_SOURCE_TARGETS[17049]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17051]={}
TB.RECIPE_SOURCE_TARGETS[17051]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17052]={}
TB.RECIPE_SOURCE_TARGETS[17052]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17053]={}
TB.RECIPE_SOURCE_TARGETS[17053]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17059]={}
TB.RECIPE_SOURCE_TARGETS[17059]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17060]={}
TB.RECIPE_SOURCE_TARGETS[17060]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[17062]={}
TB.RECIPE_SOURCE_TARGETS[17062]["Heldan Galesong - Darkshore"]={{m=1439,x=36.97,y=56.35}}
TB.RECIPE_SOURCE_TARGETS[17062]["Kelsey Yance - Stranglethorn Vale"]={{m=1434,x=28.23,y=74.34}}
TB.RECIPE_SOURCE_TARGETS[17062]["Lindea Rabonne - Hillsbrad Foothills"]={{m=1424,x=50.01,y=62.71}}
TB.RECIPE_SOURCE_TARGETS[17062]["Lizbeth Cromwell - Undercity"]={{m=1458,x=81.04,y=30.75}}
TB.RECIPE_SOURCE_TARGETS[17062]["Shankys - Orgrimmar"]={{m=1454,x=69.99,y=29.77}}
TB.RECIPE_SOURCE_TARGETS[17062]["Stuart Fleming - Wetlands"]={{m=1437,x=8.02,y=58.35}}
TB.RECIPE_SOURCE_TARGETS[17062]["Tansy Puddlefizz - Ironforge"]={{m=1455,x=48.18,y=6.51}}
TB.RECIPE_SOURCE_TARGETS[17062]["Wik'Tar - Ashenvale"]={{m=1440,x=11.71,y=34.10}}
TB.RECIPE_SOURCE_TARGETS[17062]["Wulan - Desolace"]={{m=1443,x=26.17,y=69.65}}
TB.RECIPE_SOURCE_TARGETS[17200]={}
TB.RECIPE_SOURCE_TARGETS[17200]["Khole Jinglepocket - Stormwind City"]={{m=1453,x=62.24,y=70.29}}
TB.RECIPE_SOURCE_TARGETS[17200]["Nardstrum Copperpinch - Undercity"]={{m=1458,x=68.24,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[17200]["Penney Copperpinch - Orgrimmar"]={{m=1454,x=53.21,y=65.89}}
TB.RECIPE_SOURCE_TARGETS[17200]["Seersa Copperpinch - Thunder Bluff"]={{m=1456,x=43.69,y=59.19}}
TB.RECIPE_SOURCE_TARGETS[17200]["Wulmort Jinglepocket - Ironforge"]={{m=1455,x=33.70,y=67.23}}
TB.RECIPE_SOURCE_TARGETS[17201]={}
TB.RECIPE_SOURCE_TARGETS[17201]["Khole Jinglepocket - Stormwind City"]={{m=1453,x=62.24,y=70.29}}
TB.RECIPE_SOURCE_TARGETS[17201]["Nardstrum Copperpinch - Undercity"]={{m=1458,x=68.24,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[17201]["Penney Copperpinch - Orgrimmar"]={{m=1454,x=53.21,y=65.89}}
TB.RECIPE_SOURCE_TARGETS[17201]["Seersa Copperpinch - Thunder Bluff"]={{m=1456,x=43.69,y=59.19}}
TB.RECIPE_SOURCE_TARGETS[17201]["Wulmort Jinglepocket - Ironforge"]={{m=1455,x=33.70,y=67.23}}
TB.RECIPE_SOURCE_TARGETS[17706]={}
TB.RECIPE_SOURCE_TARGETS[17706]["Redridge Alpha - Redridge Mountains"]={{m=1433,x=22.34,y=21.75}}
TB.RECIPE_SOURCE_TARGETS[17709]={}
TB.RECIPE_SOURCE_TARGETS[17709]["Frenzied Plaguehound - Eastern Plaguelands"]={{m=1423,x=50.68,y=27.48},{m=1423,x=27.40,y=32.90},{m=1423,x=16.61,y=18.43}}
TB.RECIPE_SOURCE_TARGETS[17722]={}
TB.RECIPE_SOURCE_TARGETS[17722]["Southsea Freebooter - Tanaris"]={{m=1446,x=73.39,y=46.53}}
TB.RECIPE_SOURCE_TARGETS[18046]={}
TB.RECIPE_SOURCE_TARGETS[18046]["Dirge Quikcleave - Tanaris"]={{m=1446,x=52.63,y=28.11}}
TB.RECIPE_SOURCE_TARGETS[18046]["Innkeeper Fizzgrimble - Tanaris"]={{m=1446,x=52.51,y=27.91}}
TB.RECIPE_SOURCE_TARGETS[18046]["Innkeeper Zizplink - Riverglades"]={{m=2548,x=78.77,y=53.98}}
TB.RECIPE_SOURCE_TARGETS[18046]["Truk Wildbeard - The Hinterlands"]={{m=1425,x=14.36,y=42.31}}
TB.RECIPE_SOURCE_TARGETS[18160]={}
TB.RECIPE_SOURCE_TARGETS[18160]["Smudge Thunderwood - Alterac Mountains"]={{m=1416,x=86.12,y=79.58}}
TB.RECIPE_SOURCE_TARGETS[18235]={}
TB.RECIPE_SOURCE_TARGETS[18235]["Schematic: Field Repair Bot 74A - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18239]={}
TB.RECIPE_SOURCE_TARGETS[18239]["Argus Shadow Mage - Alterac Mountains"]={{m=1416,x=58.70,y=30.52}}
TB.RECIPE_SOURCE_TARGETS[18239]["Rikqiz - Stranglethorn Vale"]={{m=1434,x=28.49,y=76.05}}
TB.RECIPE_SOURCE_TARGETS[18252]={}
TB.RECIPE_SOURCE_TARGETS[18252]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18252]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18252]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18252]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18252]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18252]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18252]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18252]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18257]={}
TB.RECIPE_SOURCE_TARGETS[18257]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18257]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18257]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18257]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18257]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18257]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18257]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18257]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18259]={}
TB.RECIPE_SOURCE_TARGETS[18259]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18259]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18259]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18259]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18259]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18259]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18259]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18259]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18260]={}
TB.RECIPE_SOURCE_TARGETS[18260]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18260]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18260]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18260]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18260]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18260]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18260]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18260]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18264]={}
TB.RECIPE_SOURCE_TARGETS[18264]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18264]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18264]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18264]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18264]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18264]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18264]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18264]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18265]={}
TB.RECIPE_SOURCE_TARGETS[18265]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18265]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18265]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18265]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18265]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18265]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18265]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18265]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18267]={}
TB.RECIPE_SOURCE_TARGETS[18267]["Pusillin - Dire Maul East"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18290]={}
TB.RECIPE_SOURCE_TARGETS[18290]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18290]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18290]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18290]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18290]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18290]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18290]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18290]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18291]={}
TB.RECIPE_SOURCE_TARGETS[18291]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18291]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18291]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18291]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18291]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18291]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18291]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18291]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18292]={}
TB.RECIPE_SOURCE_TARGETS[18292]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18292]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18292]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18292]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18292]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18292]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18292]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18292]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[18414]={}
TB.RECIPE_SOURCE_TARGETS[18414]["Gordok Reaver - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18414]["Gordok Warlock - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18414]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18415]={}
TB.RECIPE_SOURCE_TARGETS[18415]["Gordok Reaver - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18415]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18416]={}
TB.RECIPE_SOURCE_TARGETS[18416]["Gordok Reaver - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18416]["Gordok Warlock - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18416]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18417]={}
TB.RECIPE_SOURCE_TARGETS[18417]["Gordok Bushwacker - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18417]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18418]={}
TB.RECIPE_SOURCE_TARGETS[18418]["Gordok Reaver - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18418]["Gordok Warlock - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18418]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18487]={}
TB.RECIPE_SOURCE_TARGETS[18487]["Shen'dralar Provisioner - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18487]["Wildspawn Hellcaller - Dire Maul East"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18514]={}
TB.RECIPE_SOURCE_TARGETS[18514]["Gordok Warlock - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18514]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18515]={}
TB.RECIPE_SOURCE_TARGETS[18515]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18516]={}
TB.RECIPE_SOURCE_TARGETS[18516]["Gordok Bushwacker - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18516]["Gordok Reaver - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18516]["Gordok Warlock - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18516]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18517]={}
TB.RECIPE_SOURCE_TARGETS[18517]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18518]={}
TB.RECIPE_SOURCE_TARGETS[18518]["Gordok Warlock - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18518]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18519]={}
TB.RECIPE_SOURCE_TARGETS[18519]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18592]={}
TB.RECIPE_SOURCE_TARGETS[18592]["A Binding Contract - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18592]["Guzzler - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18647]={}
TB.RECIPE_SOURCE_TARGETS[18647]["Sovik - Orgrimmar"]={{m=1454,x=75.49,y=25.36}}
TB.RECIPE_SOURCE_TARGETS[18648]={}
TB.RECIPE_SOURCE_TARGETS[18648]["Crazk Sparks - Stranglethorn Vale"]={{m=1434,x=28.36,y=76.66}}
TB.RECIPE_SOURCE_TARGETS[18648]["Gagsprocket - The Barrens"]={{m=1413,x=62.64,y=36.27}}
TB.RECIPE_SOURCE_TARGETS[18649]={}
TB.RECIPE_SOURCE_TARGETS[18649]["Darian Singh - Stormwind City"]={{m=1453,x=42.44,y=76.92}}
TB.RECIPE_SOURCE_TARGETS[18649]["Gearcutter Cogspinner - Ironforge"]={{m=1455,x=67.84,y=42.50}}
TB.RECIPE_SOURCE_TARGETS[18650]={}
TB.RECIPE_SOURCE_TARGETS[18650]["Blizrik Buckshot - Tanaris"]={{m=1446,x=50.74,y=27.53}}
TB.RECIPE_SOURCE_TARGETS[18650]["Fizzix Boomshot - Riverglades"]={{m=2548,x=78.60,y=53.60}}
TB.RECIPE_SOURCE_TARGETS[18651]={}
TB.RECIPE_SOURCE_TARGETS[18651]["Mazk Snipeshot - Stranglethorn Vale"]={{m=1434,x=28.50,y=75.12}}
TB.RECIPE_SOURCE_TARGETS[18652]={}
TB.RECIPE_SOURCE_TARGETS[18652]["Xizzer Fizzbolt - Winterspring"]={{m=1452,x=60.80,y=38.60}}
TB.RECIPE_SOURCE_TARGETS[18653]={}
TB.RECIPE_SOURCE_TARGETS[18653]["Guzzler - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18653]["Plugger Spazzring - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18654]={}
TB.RECIPE_SOURCE_TARGETS[18654]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18654]["Weapon Technician - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18655]={}
TB.RECIPE_SOURCE_TARGETS[18655]["Tribute - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[18656]={}
TB.RECIPE_SOURCE_TARGETS[18656]["Scarlet Sentinel - Western Plaguelands"]={{m=1422,x=44.99,y=16.40}}
TB.RECIPE_SOURCE_TARGETS[18656]["Xizzer Fizzbolt - Winterspring"]={{m=1452,x=60.80,y=38.60}}
TB.RECIPE_SOURCE_TARGETS[18657]={}
TB.RECIPE_SOURCE_TARGETS[18657]["Solakar Flamewreath - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[18658]={}
TB.RECIPE_SOURCE_TARGETS[18658]["Crimson Inquisitor - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[18658]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[18661]={}
TB.RECIPE_SOURCE_TARGETS[18661]["General Angerforge - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18661]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18661]["Weapon Technician - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[18731]={}
TB.RECIPE_SOURCE_TARGETS[18731]["Bombus Finespindle - Ironforge"]={{m=1455,x=39.62,y=34.49}}
TB.RECIPE_SOURCE_TARGETS[18731]["Tamar - Orgrimmar"]={{m=1454,x=63.05,y=45.53}}
TB.RECIPE_SOURCE_TARGETS[18949]={}
TB.RECIPE_SOURCE_TARGETS[18949]["Joseph Moore - Undercity"]={{m=1458,x=70.07,y=58.44}}
TB.RECIPE_SOURCE_TARGETS[18949]["Saenorion - Darnassus"]={{m=1457,x=63.69,y=22.28}}
TB.RECIPE_SOURCE_TARGETS[18949]["Withered Ancient - Ashenvale"]={{m=1440,x=55.07,y=33.12},{m=1440,x=57.70,y=41.76}}
TB.RECIPE_SOURCE_TARGETS[19027]={}
TB.RECIPE_SOURCE_TARGETS[19027]["Zorbin Fandazzle - Feralas"]={{m=1444,x=44.81,y=43.42}}
TB.RECIPE_SOURCE_TARGETS[19202]={}
TB.RECIPE_SOURCE_TARGETS[19202]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[19203]={}
TB.RECIPE_SOURCE_TARGETS[19203]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[19203]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[19203]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[19204]={}
TB.RECIPE_SOURCE_TARGETS[19204]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[19205]={}
TB.RECIPE_SOURCE_TARGETS[19205]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[19205]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[19205]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[19206]={}
TB.RECIPE_SOURCE_TARGETS[19206]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19207]={}
TB.RECIPE_SOURCE_TARGETS[19207]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19208]={}
TB.RECIPE_SOURCE_TARGETS[19208]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19209]={}
TB.RECIPE_SOURCE_TARGETS[19209]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19210]={}
TB.RECIPE_SOURCE_TARGETS[19210]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19211]={}
TB.RECIPE_SOURCE_TARGETS[19211]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19212]={}
TB.RECIPE_SOURCE_TARGETS[19212]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19215]={}
TB.RECIPE_SOURCE_TARGETS[19215]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[19216]={}
TB.RECIPE_SOURCE_TARGETS[19216]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[19216]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[19216]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[19217]={}
TB.RECIPE_SOURCE_TARGETS[19217]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[19217]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[19217]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[19218]={}
TB.RECIPE_SOURCE_TARGETS[19218]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[19219]={}
TB.RECIPE_SOURCE_TARGETS[19219]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19220]={}
TB.RECIPE_SOURCE_TARGETS[19220]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19326]={}
TB.RECIPE_SOURCE_TARGETS[19326]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[19327]={}
TB.RECIPE_SOURCE_TARGETS[19327]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[19328]={}
TB.RECIPE_SOURCE_TARGETS[19328]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[19328]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[19328]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[19329]={}
TB.RECIPE_SOURCE_TARGETS[19329]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[19329]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[19329]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[19330]={}
TB.RECIPE_SOURCE_TARGETS[19330]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19331]={}
TB.RECIPE_SOURCE_TARGETS[19331]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19332]={}
TB.RECIPE_SOURCE_TARGETS[19332]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19333]={}
TB.RECIPE_SOURCE_TARGETS[19333]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19442]={}
TB.RECIPE_SOURCE_TARGETS[19442]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[19442]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[19442]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[19444]={}
TB.RECIPE_SOURCE_TARGETS[19444]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19445]={}
TB.RECIPE_SOURCE_TARGETS[19445]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[19446]={}
TB.RECIPE_SOURCE_TARGETS[19446]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[19446]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[19446]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[19447]={}
TB.RECIPE_SOURCE_TARGETS[19447]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[19447]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[19447]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[19448]={}
TB.RECIPE_SOURCE_TARGETS[19448]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19449]={}
TB.RECIPE_SOURCE_TARGETS[19449]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[19764]={}
TB.RECIPE_SOURCE_TARGETS[19764]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19765]={}
TB.RECIPE_SOURCE_TARGETS[19765]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19766]={}
TB.RECIPE_SOURCE_TARGETS[19766]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19769]={}
TB.RECIPE_SOURCE_TARGETS[19769]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19770]={}
TB.RECIPE_SOURCE_TARGETS[19770]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19771]={}
TB.RECIPE_SOURCE_TARGETS[19771]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19772]={}
TB.RECIPE_SOURCE_TARGETS[19772]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19773]={}
TB.RECIPE_SOURCE_TARGETS[19773]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19776]={}
TB.RECIPE_SOURCE_TARGETS[19776]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19777]={}
TB.RECIPE_SOURCE_TARGETS[19777]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19778]={}
TB.RECIPE_SOURCE_TARGETS[19778]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19779]={}
TB.RECIPE_SOURCE_TARGETS[19779]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19780]={}
TB.RECIPE_SOURCE_TARGETS[19780]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[19781]={}
TB.RECIPE_SOURCE_TARGETS[19781]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[20000]={}
TB.RECIPE_SOURCE_TARGETS[20000]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[20001]={}
TB.RECIPE_SOURCE_TARGETS[20001]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[20011]={}
TB.RECIPE_SOURCE_TARGETS[20011]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[20012]={}
TB.RECIPE_SOURCE_TARGETS[20012]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[20013]={}
TB.RECIPE_SOURCE_TARGETS[20013]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[20014]={}
TB.RECIPE_SOURCE_TARGETS[20014]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[20040]={}
TB.RECIPE_SOURCE_TARGETS[20040]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[20075]={}
TB.RECIPE_SOURCE_TARGETS[20075]["Ogg'marr - Dustwallow Marsh"]={{m=1445,x=36.70,y=30.97}}
TB.RECIPE_SOURCE_TARGETS[20254]={}
TB.RECIPE_SOURCE_TARGETS[20254]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[20546]={}
TB.RECIPE_SOURCE_TARGETS[20546]["Twilight Geolord - Silithus"]={{m=1451,x=26.36,y=34.05},{m=1451,x=39.55,y=42.86},{m=1451,x=18.60,y=85.83}}
TB.RECIPE_SOURCE_TARGETS[20576]={}
TB.RECIPE_SOURCE_TARGETS[20576]["Amy Davenport - Redridge Mountains"]={{m=1433,x=24.04,y=47.32}}
TB.RECIPE_SOURCE_TARGETS[20576]["Black Dragon Whelp - Redridge Mountains"]={{m=1433,x=29.76,y=68.44},{m=1433,x=55.46,y=75.18},{m=1433,x=46.69,y=74.68}}
TB.RECIPE_SOURCE_TARGETS[20726]={}
TB.RECIPE_SOURCE_TARGETS[20726]["Emperor Vek'nilash - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20726]["Twin Emperors - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20727]={}
TB.RECIPE_SOURCE_TARGETS[20727]["Ahn'Qiraj enchants - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[20727]["Ahn'Qiraj enchants - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20727]["Battleguard Sartura - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20727]["Fankriss the Unyielding - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20727]["Ouro - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20727]["Princess Huhuran - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20727]["The Prophet Skeram - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20727]["Viscidus - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20728]={}
TB.RECIPE_SOURCE_TARGETS[20728]["Ahn'Qiraj enchants - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[20728]["Ahn'Qiraj enchants - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20728]["Battleguard Sartura - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20728]["Fankriss the Unyielding - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20728]["Ouro - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20728]["Princess Huhuran - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20728]["The Prophet Skeram - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20728]["Viscidus - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20729]={}
TB.RECIPE_SOURCE_TARGETS[20729]["Ahn'Qiraj enchants - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[20729]["Ahn'Qiraj enchants - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20729]["Battleguard Sartura - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20729]["Fankriss the Unyielding - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20729]["Ouro - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20729]["Princess Huhuran - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20729]["The Prophet Skeram - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20729]["Viscidus - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20730]={}
TB.RECIPE_SOURCE_TARGETS[20730]["Ahn'Qiraj enchants - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[20730]["Ahn'Qiraj enchants - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20730]["Battleguard Sartura - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20730]["Fankriss the Unyielding - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20730]["Ouro - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20730]["Princess Huhuran - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20730]["The Prophet Skeram - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20730]["Viscidus - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20731]={}
TB.RECIPE_SOURCE_TARGETS[20731]["Ahn'Qiraj enchants - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[20731]["Ahn'Qiraj enchants - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20731]["Battleguard Sartura - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20731]["Fankriss the Unyielding - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20731]["Ouro - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20731]["Princess Huhuran - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20731]["The Prophet Skeram - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20731]["Viscidus - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20732]={}
TB.RECIPE_SOURCE_TARGETS[20732]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[20733]={}
TB.RECIPE_SOURCE_TARGETS[20733]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[20734]={}
TB.RECIPE_SOURCE_TARGETS[20734]["Ahn'Qiraj enchants - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[20734]["Ahn'Qiraj enchants - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20734]["Battleguard Sartura - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20734]["Fankriss the Unyielding - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20734]["Ouro - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20734]["Princess Huhuran - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20734]["The Prophet Skeram - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20734]["Viscidus - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20735]={}
TB.RECIPE_SOURCE_TARGETS[20735]["Emperor Vek'lor - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20735]["Twin Emperors - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20736]={}
TB.RECIPE_SOURCE_TARGETS[20736]["Ahn'Qiraj enchants - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[20736]["Ahn'Qiraj enchants - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20736]["Battleguard Sartura - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20736]["Fankriss the Unyielding - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20736]["Ouro - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20736]["Princess Huhuran - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20736]["The Prophet Skeram - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20736]["Viscidus - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[20752]={}
TB.RECIPE_SOURCE_TARGETS[20752]["Crate of Enchanting Supplies - Redridge Mountains"]={{m=1433,x=11.13,y=71.67}}
TB.RECIPE_SOURCE_TARGETS[20752]["Crate of Enchanting Supplies - The Barrens"]={{m=1413,x=49.69,y=29.74}}
TB.RECIPE_SOURCE_TARGETS[20752]["Jessara Cordell - Stormwind City"]={{m=1453,x=52.80,y=74.26}}
TB.RECIPE_SOURCE_TARGETS[20752]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[20752]["Kithas - Orgrimmar"]={{m=1454,x=53.88,y=38.02}}
TB.RECIPE_SOURCE_TARGETS[20752]["Leo Sarn - Silverpine Forest"]={{m=1421,x=53.89,y=82.21}}
TB.RECIPE_SOURCE_TARGETS[20752]["Lilly - Silverpine Forest"]={{m=1421,x=43.02,y=50.82}}
TB.RECIPE_SOURCE_TARGETS[20752]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_SOURCE_TARGETS[20752]["Nata Dawnstrider - Thunder Bluff"]={{m=1456,x=44.99,y=38.75}}
TB.RECIPE_SOURCE_TARGETS[20752]["Thaddeus Webb - Undercity"]={{m=1458,x=62.38,y=60.98}}
TB.RECIPE_SOURCE_TARGETS[20752]["Tilli Thistlefuzz - Ironforge"]={{m=1455,x=61.03,y=44.00}}
TB.RECIPE_SOURCE_TARGETS[20752]["Vaean - Darnassus"]={{m=1457,x=58.57,y=14.72}}
TB.RECIPE_SOURCE_TARGETS[20753]={}
TB.RECIPE_SOURCE_TARGETS[20753]["Crate of Enchanting Supplies - Redridge Mountains"]={{m=1433,x=11.13,y=71.67}}
TB.RECIPE_SOURCE_TARGETS[20753]["Crate of Enchanting Supplies - The Barrens"]={{m=1413,x=49.69,y=29.74}}
TB.RECIPE_SOURCE_TARGETS[20753]["Jessara Cordell - Stormwind City"]={{m=1453,x=52.80,y=74.26}}
TB.RECIPE_SOURCE_TARGETS[20753]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[20753]["Kithas - Orgrimmar"]={{m=1454,x=53.88,y=38.02}}
TB.RECIPE_SOURCE_TARGETS[20753]["Leo Sarn - Silverpine Forest"]={{m=1421,x=53.89,y=82.21}}
TB.RECIPE_SOURCE_TARGETS[20753]["Lilly - Silverpine Forest"]={{m=1421,x=43.02,y=50.82}}
TB.RECIPE_SOURCE_TARGETS[20753]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_SOURCE_TARGETS[20753]["Nata Dawnstrider - Thunder Bluff"]={{m=1456,x=44.99,y=38.75}}
TB.RECIPE_SOURCE_TARGETS[20753]["Thaddeus Webb - Undercity"]={{m=1458,x=62.38,y=60.98}}
TB.RECIPE_SOURCE_TARGETS[20753]["Tilli Thistlefuzz - Ironforge"]={{m=1455,x=61.03,y=44.00}}
TB.RECIPE_SOURCE_TARGETS[20753]["Vaean - Darnassus"]={{m=1457,x=58.57,y=14.72}}
TB.RECIPE_SOURCE_TARGETS[20754]={}
TB.RECIPE_SOURCE_TARGETS[20754]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[20755]={}
TB.RECIPE_SOURCE_TARGETS[20755]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[20756]={}
TB.RECIPE_SOURCE_TARGETS[20756]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[20757]={}
TB.RECIPE_SOURCE_TARGETS[20757]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[20758]={}
TB.RECIPE_SOURCE_TARGETS[20758]["Crate of Enchanting Supplies - Redridge Mountains"]={{m=1433,x=11.13,y=71.67}}
TB.RECIPE_SOURCE_TARGETS[20758]["Crate of Enchanting Supplies - The Barrens"]={{m=1413,x=49.69,y=29.74}}
TB.RECIPE_SOURCE_TARGETS[20758]["Jessara Cordell - Stormwind City"]={{m=1453,x=52.80,y=74.26}}
TB.RECIPE_SOURCE_TARGETS[20758]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[20758]["Kithas - Orgrimmar"]={{m=1454,x=53.88,y=38.02}}
TB.RECIPE_SOURCE_TARGETS[20758]["Leo Sarn - Silverpine Forest"]={{m=1421,x=53.89,y=82.21}}
TB.RECIPE_SOURCE_TARGETS[20758]["Lilly - Silverpine Forest"]={{m=1421,x=43.02,y=50.82}}
TB.RECIPE_SOURCE_TARGETS[20758]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_SOURCE_TARGETS[20758]["Nata Dawnstrider - Thunder Bluff"]={{m=1456,x=44.99,y=38.75}}
TB.RECIPE_SOURCE_TARGETS[20758]["Thaddeus Webb - Undercity"]={{m=1458,x=62.38,y=60.98}}
TB.RECIPE_SOURCE_TARGETS[20758]["Tilli Thistlefuzz - Ironforge"]={{m=1455,x=61.03,y=44.00}}
TB.RECIPE_SOURCE_TARGETS[20758]["Vaean - Darnassus"]={{m=1457,x=58.57,y=14.72}}
TB.RECIPE_SOURCE_TARGETS[20761]={}
TB.RECIPE_SOURCE_TARGETS[20761]["Lokhtos Darkbargainer - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[21025]={}
TB.RECIPE_SOURCE_TARGETS[21025]["Dirge's Kickin' Chimaerok Chops - Tanaris"]={{m=1446,x=52.63,y=28.11}}
TB.RECIPE_SOURCE_TARGETS[21099]={}
TB.RECIPE_SOURCE_TARGETS[21099]["Aza'bek - The Barrens"]={{m=1413,x=49.74,y=29.36}}
TB.RECIPE_SOURCE_TARGETS[21099]["Derak Nightfall - Hillsbrad Foothills"]={{m=1424,x=63.09,y=19.41}}
TB.RECIPE_SOURCE_TARGETS[21099]["Derek Odds - Alterac Mountains"]={{m=1416,x=12.49,y=65.95}}
TB.RECIPE_SOURCE_TARGETS[21099]["Emrul Riknussun - Ironforge"]={{m=1455,x=59.88,y=37.37}}
TB.RECIPE_SOURCE_TARGETS[21099]["Erika Tate - Stormwind City"]={{m=1453,x=78.53,y=52.88}}
TB.RECIPE_SOURCE_TARGETS[21099]["Fimbo Greasemitz - Riverglades"]={{m=2548,x=79.02,y=54.20}}
TB.RECIPE_SOURCE_TARGETS[21099]["Fyldan - Darnassus"]={{m=1457,x=48.53,y=21.60}}
TB.RECIPE_SOURCE_TARGETS[21099]["Gloria Femmel - Redridge Mountains"]={{m=1433,x=21.55,y=43.48}}
TB.RECIPE_SOURCE_TARGETS[21099]["Kalsey Sanden - Redridge Mountains"]={{m=1433,x=10.78,y=72.71}}
TB.RECIPE_SOURCE_TARGETS[21099]["Kelsey Yance - Stranglethorn Vale"]={{m=1434,x=28.23,y=74.34}}
TB.RECIPE_SOURCE_TARGETS[21099]["Micha Yance - Hillsbrad Foothills"]={{m=1424,x=48.94,y=55.03}}
TB.RECIPE_SOURCE_TARGETS[21099]["Miranda Turner - Riverglades"]={{m=2548,x=63.49,y=82.45}}
TB.RECIPE_SOURCE_TARGETS[21099]["Naal Mistrunner - Thunder Bluff"]={{m=1456,x=50.99,y=52.45}}
TB.RECIPE_SOURCE_TARGETS[21099]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.64,y=72.66}}
TB.RECIPE_SOURCE_TARGETS[21099]["Nyoma - Teldrassil"]={{m=1438,x=57.19,y=61.26}}
TB.RECIPE_SOURCE_TARGETS[21099]["Otho Moji'ko - The Hinterlands"]={{m=1425,x=79.38,y=79.08}}
TB.RECIPE_SOURCE_TARGETS[21099]["Paige - Alterac Mountains"]={{m=1416,x=20.82,y=74.69}}
TB.RECIPE_SOURCE_TARGETS[21099]["Qujo - The Hinterlands"]={{m=1425,x=77.95,y=77.83}}
TB.RECIPE_SOURCE_TARGETS[21099]["Ronald Burch - Undercity"]={{m=1458,x=62.31,y=43.09}}
TB.RECIPE_SOURCE_TARGETS[21099]["Tarban Hearthgrain - The Barrens"]={{m=1413,x=55.16,y=32.08}}
TB.RECIPE_SOURCE_TARGETS[21099]["Wulan - Desolace"]={{m=1443,x=26.17,y=69.65}}
TB.RECIPE_SOURCE_TARGETS[21099]["Xen'to - Orgrimmar"]={{m=1454,x=57.57,y=52.90}}
TB.RECIPE_SOURCE_TARGETS[21099]["Zerril Softbreeze - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_SOURCE_TARGETS[21219]={}
TB.RECIPE_SOURCE_TARGETS[21219]["Aza'bek - The Barrens"]={{m=1413,x=49.74,y=29.36}}
TB.RECIPE_SOURCE_TARGETS[21219]["Derak Nightfall - Hillsbrad Foothills"]={{m=1424,x=63.09,y=19.41}}
TB.RECIPE_SOURCE_TARGETS[21219]["Derek Odds - Alterac Mountains"]={{m=1416,x=12.49,y=65.95}}
TB.RECIPE_SOURCE_TARGETS[21219]["Emrul Riknussun - Ironforge"]={{m=1455,x=59.88,y=37.37}}
TB.RECIPE_SOURCE_TARGETS[21219]["Erika Tate - Stormwind City"]={{m=1453,x=78.53,y=52.88}}
TB.RECIPE_SOURCE_TARGETS[21219]["Fimbo Greasemitz - Riverglades"]={{m=2548,x=79.02,y=54.20}}
TB.RECIPE_SOURCE_TARGETS[21219]["Fyldan - Darnassus"]={{m=1457,x=48.53,y=21.60}}
TB.RECIPE_SOURCE_TARGETS[21219]["Gloria Femmel - Redridge Mountains"]={{m=1433,x=21.55,y=43.48}}
TB.RECIPE_SOURCE_TARGETS[21219]["Kalsey Sanden - Redridge Mountains"]={{m=1433,x=10.78,y=72.71}}
TB.RECIPE_SOURCE_TARGETS[21219]["Kelsey Yance - Stranglethorn Vale"]={{m=1434,x=28.23,y=74.34}}
TB.RECIPE_SOURCE_TARGETS[21219]["Micha Yance - Hillsbrad Foothills"]={{m=1424,x=48.94,y=55.03}}
TB.RECIPE_SOURCE_TARGETS[21219]["Miranda Turner - Riverglades"]={{m=2548,x=63.49,y=82.45}}
TB.RECIPE_SOURCE_TARGETS[21219]["Naal Mistrunner - Thunder Bluff"]={{m=1456,x=50.99,y=52.45}}
TB.RECIPE_SOURCE_TARGETS[21219]["Nyalah Brightfire - Zephras Isle"]={{m=2521,x=60.64,y=72.66}}
TB.RECIPE_SOURCE_TARGETS[21219]["Nyoma - Teldrassil"]={{m=1438,x=57.19,y=61.26}}
TB.RECIPE_SOURCE_TARGETS[21219]["Otho Moji'ko - The Hinterlands"]={{m=1425,x=79.38,y=79.08}}
TB.RECIPE_SOURCE_TARGETS[21219]["Paige - Alterac Mountains"]={{m=1416,x=20.82,y=74.69}}
TB.RECIPE_SOURCE_TARGETS[21219]["Qujo - The Hinterlands"]={{m=1425,x=77.95,y=77.83}}
TB.RECIPE_SOURCE_TARGETS[21219]["Ronald Burch - Undercity"]={{m=1458,x=62.31,y=43.09}}
TB.RECIPE_SOURCE_TARGETS[21219]["Tarban Hearthgrain - The Barrens"]={{m=1413,x=55.16,y=32.08}}
TB.RECIPE_SOURCE_TARGETS[21219]["Wulan - Desolace"]={{m=1443,x=26.17,y=69.65}}
TB.RECIPE_SOURCE_TARGETS[21219]["Xen'to - Orgrimmar"]={{m=1454,x=57.57,y=52.90}}
TB.RECIPE_SOURCE_TARGETS[21219]["Zerril Softbreeze - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_SOURCE_TARGETS[21358]={}
TB.RECIPE_SOURCE_TARGETS[21358]["Stitch Pinwizzle - Riverglades"]={{m=2548,x=77.29,y=51.41}}
TB.RECIPE_SOURCE_TARGETS[21358]["Vizzklick - Tanaris"]={{m=1446,x=51.01,y=27.36}}
TB.RECIPE_SOURCE_TARGETS[21371]={}
TB.RECIPE_SOURCE_TARGETS[21371]["Baron Geddon - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[21371]["Boss Loot - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[21371]["Garr - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[21371]["Gehennas - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[21371]["Golemagg the Incinerator - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[21371]["Lucifron - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[21371]["Magmadar - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[21371]["Shazzrah - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[21547]={}
TB.RECIPE_SOURCE_TARGETS[21547]["Dark Iron Slaver - Searing Gorge"]={{m=1427,x=40.52,y=51.14},{m=1427,x=43.28,y=31.10}}
TB.RECIPE_SOURCE_TARGETS[21547]["Dark Iron Taskmaster - Searing Gorge"]={{m=1427,x=43.12,y=40.37}}
TB.RECIPE_SOURCE_TARGETS[21547]["Dark Iron Watchman - Searing Gorge"]={{m=1427,x=63.06,y=58.66}}
TB.RECIPE_SOURCE_TARGETS[21548]={}
TB.RECIPE_SOURCE_TARGETS[21548]["Princess Tempestria - Winterspring"]={{m=1452,x=54.96,y=41.58}}
TB.RECIPE_SOURCE_TARGETS[21548]["The Windreaver - Silithus"]={{m=1451,x=28.66,y=26.85}}
TB.RECIPE_SOURCE_TARGETS[21722]={}
TB.RECIPE_SOURCE_TARGETS[21722]["Festive Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21723]={}
TB.RECIPE_SOURCE_TARGETS[21723]["Festive Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21724]={}
TB.RECIPE_SOURCE_TARGETS[21724]["Small Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21725]={}
TB.RECIPE_SOURCE_TARGETS[21725]["Small Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21726]={}
TB.RECIPE_SOURCE_TARGETS[21726]["Small Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21727]={}
TB.RECIPE_SOURCE_TARGETS[21727]["Large Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21728]={}
TB.RECIPE_SOURCE_TARGETS[21728]["Large Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21729]={}
TB.RECIPE_SOURCE_TARGETS[21729]["Large Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21730]={}
TB.RECIPE_SOURCE_TARGETS[21730]["Cluster Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21731]={}
TB.RECIPE_SOURCE_TARGETS[21731]["Cluster Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21732]={}
TB.RECIPE_SOURCE_TARGETS[21732]["Cluster Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21733]={}
TB.RECIPE_SOURCE_TARGETS[21733]["Large Cluster Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21734]={}
TB.RECIPE_SOURCE_TARGETS[21734]["Large Cluster Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21735]={}
TB.RECIPE_SOURCE_TARGETS[21735]["Large Cluster Rocket Recipes - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21737]={}
TB.RECIPE_SOURCE_TARGETS[21737]["Cluster Launcher - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[21738]={}
TB.RECIPE_SOURCE_TARGETS[21738]["Firework Launcher - Moonglade"]={{m=1450,x=53.79,y=35.32}}
TB.RECIPE_SOURCE_TARGETS[22219]={}
TB.RECIPE_SOURCE_TARGETS[22219]["Lieutenant General Andorov - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[22220]={}
TB.RECIPE_SOURCE_TARGETS[22220]["Moam - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[22221]={}
TB.RECIPE_SOURCE_TARGETS[22221]["Lieutenant General Andorov - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[22222]={}
TB.RECIPE_SOURCE_TARGETS[22222]["The Prophet Skeram - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[22307]={}
TB.RECIPE_SOURCE_TARGETS[22307]["Crate of Enchanting Supplies - Redridge Mountains"]={{m=1433,x=11.13,y=71.67}}
TB.RECIPE_SOURCE_TARGETS[22307]["Crate of Enchanting Supplies - The Barrens"]={{m=1413,x=49.69,y=29.74}}
TB.RECIPE_SOURCE_TARGETS[22307]["Jessara Cordell - Stormwind City"]={{m=1453,x=52.80,y=74.26}}
TB.RECIPE_SOURCE_TARGETS[22307]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[22307]["Kithas - Orgrimmar"]={{m=1454,x=53.88,y=38.02}}
TB.RECIPE_SOURCE_TARGETS[22307]["Leo Sarn - Silverpine Forest"]={{m=1421,x=53.89,y=82.21}}
TB.RECIPE_SOURCE_TARGETS[22307]["Lilly - Silverpine Forest"]={{m=1421,x=43.02,y=50.82}}
TB.RECIPE_SOURCE_TARGETS[22307]["Nasalanna Windsinger - Zephras Isle"]={{m=2521,x=43.24,y=43.15}}
TB.RECIPE_SOURCE_TARGETS[22307]["Nata Dawnstrider - Thunder Bluff"]={{m=1456,x=44.99,y=38.75}}
TB.RECIPE_SOURCE_TARGETS[22307]["Thaddeus Webb - Undercity"]={{m=1458,x=62.38,y=60.98}}
TB.RECIPE_SOURCE_TARGETS[22307]["Tilli Thistlefuzz - Ironforge"]={{m=1455,x=61.03,y=44.00}}
TB.RECIPE_SOURCE_TARGETS[22307]["Vaean - Darnassus"]={{m=1457,x=58.57,y=14.72}}
TB.RECIPE_SOURCE_TARGETS[22308]={}
TB.RECIPE_SOURCE_TARGETS[22308]["Kania - Silithus"]={{m=1451,x=51.97,y=39.70}}
TB.RECIPE_SOURCE_TARGETS[22309]={}
TB.RECIPE_SOURCE_TARGETS[22309]["Magister Kalendris - Dire Maul West"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[22310]={}
TB.RECIPE_SOURCE_TARGETS[22310]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[22312]={}
TB.RECIPE_SOURCE_TARGETS[22312]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[22388]={}
TB.RECIPE_SOURCE_TARGETS[22388]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[22388]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[22388]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[22389]={}
TB.RECIPE_SOURCE_TARGETS[22389]["Ancient Core Hound - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[22389]["Anubisath Defender - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[22389]["Anubisath Sentinel - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[22389]["Firelord - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[22389]["Hive'Zara Wasp - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[22389]["Lava Elemental - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[22389]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[22389]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[22389]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[22389]["Razzashi Broodwidow - Zul'Gurub"]={{m=1434,x=53.99,y=17.57}}
TB.RECIPE_SOURCE_TARGETS[22389]["Risen Deathknight - Naxxramas"]={{m=1423,x=34.25,y=19.45}}
TB.RECIPE_SOURCE_TARGETS[22390]={}
TB.RECIPE_SOURCE_TARGETS[22390]["Ancient Core Hound - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[22390]["Anubisath Defender - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[22390]["Bony Construct - Naxxramas"]={{m=1423,x=34.25,y=19.45}}
TB.RECIPE_SOURCE_TARGETS[22390]["Carrion Spinner - Naxxramas"]={{m=1423,x=34.25,y=19.45}}
TB.RECIPE_SOURCE_TARGETS[22390]["Gurubashi Berserker - Zul'Gurub"]={{m=1434,x=53.99,y=17.57}}
TB.RECIPE_SOURCE_TARGETS[22390]["Hive'Zara Wasp - Ruins of Ahn'Qiraj"]={{m=1451,x=29.03,y=92.82}}
TB.RECIPE_SOURCE_TARGETS[22390]["Mad Servant - Zul'Gurub"]={{m=1434,x=53.99,y=17.57}}
TB.RECIPE_SOURCE_TARGETS[22390]["Nefarian - Blackwing Lair"]={{m=1428,x=32.50,y=32.38}}
TB.RECIPE_SOURCE_TARGETS[22390]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[22390]["Ragnaros - Molten Core"]={{m=1428,x=26.29,y=24.55}}
TB.RECIPE_SOURCE_TARGETS[22390]["Vekniss Guardian - Temple of Ahn'Qiraj"]={{m=1451,x=28.60,y=92.30}}
TB.RECIPE_SOURCE_TARGETS[22392]={}
TB.RECIPE_SOURCE_TARGETS[22392]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[22683]={}
TB.RECIPE_SOURCE_TARGETS[22683]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[22703]={}
TB.RECIPE_SOURCE_TARGETS[22703]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[22703]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[22703]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[22704]={}
TB.RECIPE_SOURCE_TARGETS[22704]["Argent Quartermaster Hasana - Tirisfal Glades"]={{m=1420,x=83.26,y=68.14}}
TB.RECIPE_SOURCE_TARGETS[22704]["Argent Quartermaster Lightspark - Western Plaguelands"]={{m=1422,x=42.84,y=83.72}}
TB.RECIPE_SOURCE_TARGETS[22704]["Quartermaster Miranda Breechlock - Eastern Plaguelands"]={{m=1423,x=71.79,y=50.25}}
TB.RECIPE_SOURCE_TARGETS[22705]={}
TB.RECIPE_SOURCE_TARGETS[22705]["Duke Hydraxis - Azshara"]={{m=1447,x=79.28,y=73.70}}
TB.RECIPE_SOURCE_TARGETS[22729]={}
TB.RECIPE_SOURCE_TARGETS[22729]["Gelvas Grimegate - Elwynn Forest"]={{m=1429,x=41.50,y=69.00}}
TB.RECIPE_SOURCE_TARGETS[22772]={}
TB.RECIPE_SOURCE_TARGETS[22772]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[22773]={}
TB.RECIPE_SOURCE_TARGETS[22773]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[22774]={}
TB.RECIPE_SOURCE_TARGETS[22774]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[210178]={}
TB.RECIPE_SOURCE_TARGETS[210178]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[210709]={}
TB.RECIPE_SOURCE_TARGETS[210709]["Kzixx - Duskwood"]={{m=1431,x=81.82,y=19.77}}
TB.RECIPE_SOURCE_TARGETS[210709]["Zixil - Hillsbrad Foothills"]={{m=1424,x=55.38,y=34.71}}
TB.RECIPE_SOURCE_TARGETS[210779]={}
TB.RECIPE_SOURCE_TARGETS[210779]["Dokimi - Thunder Bluff"]={{m=1456,x=39.40,y=53.40}}
TB.RECIPE_SOURCE_TARGETS[210779]["Gishah - Undercity"]={{m=1458,x=64.40,y=38.40}}
TB.RECIPE_SOURCE_TARGETS[210779]["Jornah - Orgrimmar"]={{m=1454,x=51.40,y=63.80}}
TB.RECIPE_SOURCE_TARGETS[210779]["Marcy Baker - Darnassus"]={{m=1457,x=59.20,y=56.60}}
TB.RECIPE_SOURCE_TARGETS[210779]["Tamelyn Aldridge - Ironforge"]={{m=1455,x=24.40,y=67.40}}
TB.RECIPE_SOURCE_TARGETS[211247]={}
TB.RECIPE_SOURCE_TARGETS[211247]["Burning Blade Augur - Desolace"]={{m=1443,x=55.95,y=27.40}}
TB.RECIPE_SOURCE_TARGETS[211247]["Dokimi - Thunder Bluff"]={{m=1456,x=39.40,y=53.40}}
TB.RECIPE_SOURCE_TARGETS[211247]["Gishah - Undercity"]={{m=1458,x=64.40,y=38.40}}
TB.RECIPE_SOURCE_TARGETS[211247]["Jornah - Orgrimmar"]={{m=1454,x=51.40,y=63.80}}
TB.RECIPE_SOURCE_TARGETS[211247]["Marcy Baker - Darnassus"]={{m=1457,x=59.20,y=56.60}}
TB.RECIPE_SOURCE_TARGETS[211247]["Tamelyn Aldridge - Ironforge"]={{m=1455,x=24.40,y=67.40}}
TB.RECIPE_SOURCE_TARGETS[212230]={}
TB.RECIPE_SOURCE_TARGETS[212230]["Dokimi - Thunder Bluff"]={{m=1456,x=39.40,y=53.40}}
TB.RECIPE_SOURCE_TARGETS[212230]["Gishah - Undercity"]={{m=1458,x=64.40,y=38.40}}
TB.RECIPE_SOURCE_TARGETS[212230]["Jornah - Orgrimmar"]={{m=1454,x=51.40,y=63.80}}
TB.RECIPE_SOURCE_TARGETS[212230]["Marcy Baker - Darnassus"]={{m=1457,x=59.20,y=56.60}}
TB.RECIPE_SOURCE_TARGETS[212230]["Tamelyn Aldridge - Ironforge"]={{m=1455,x=24.40,y=67.40}}
TB.RECIPE_SOURCE_TARGETS[215129]={}
TB.RECIPE_SOURCE_TARGETS[215129]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215138]={}
TB.RECIPE_SOURCE_TARGETS[215138]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215141]={}
TB.RECIPE_SOURCE_TARGETS[215141]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215149]={}
TB.RECIPE_SOURCE_TARGETS[215149]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215152]={}
TB.RECIPE_SOURCE_TARGETS[215152]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215153]={}
TB.RECIPE_SOURCE_TARGETS[215153]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215155]={}
TB.RECIPE_SOURCE_TARGETS[215155]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215156]={}
TB.RECIPE_SOURCE_TARGETS[215156]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215163]={}
TB.RECIPE_SOURCE_TARGETS[215163]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215367]={}
TB.RECIPE_SOURCE_TARGETS[215367]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215368]={}
TB.RECIPE_SOURCE_TARGETS[215368]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215369]={}
TB.RECIPE_SOURCE_TARGETS[215369]["Borya - Orgrimmar"]={{m=1454,x=63.08,y=51.45}}
TB.RECIPE_SOURCE_TARGETS[215369]["Elynna - Darnassus"]={{m=1457,x=64.58,y=21.58}}
TB.RECIPE_SOURCE_TARGETS[215369]["Skeletal Fiend - Duskwood"]={{m=1431,x=20.65,y=46.40}}
TB.RECIPE_SOURCE_TARGETS[215370]={}
TB.RECIPE_SOURCE_TARGETS[215370]["Borya - Orgrimmar"]={{m=1454,x=63.08,y=51.45}}
TB.RECIPE_SOURCE_TARGETS[215370]["Elynna - Darnassus"]={{m=1457,x=64.58,y=21.58}}
TB.RECIPE_SOURCE_TARGETS[215370]["Shadowhide Darkweaver - Redridge Mountains"]={{m=1433,x=75.20,y=49.48},{m=1433,x=71.15,y=34.67}}
TB.RECIPE_SOURCE_TARGETS[215383]={}
TB.RECIPE_SOURCE_TARGETS[215383]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215384]={}
TB.RECIPE_SOURCE_TARGETS[215384]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215422]={}
TB.RECIPE_SOURCE_TARGETS[215422]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215423]={}
TB.RECIPE_SOURCE_TARGETS[215423]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215424]={}
TB.RECIPE_SOURCE_TARGETS[215424]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215429]={}
TB.RECIPE_SOURCE_TARGETS[215429]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215431]={}
TB.RECIPE_SOURCE_TARGETS[215431]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215432]={}
TB.RECIPE_SOURCE_TARGETS[215432]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[215433]={}
TB.RECIPE_SOURCE_TARGETS[215433]["Ziri \"The Wrench\" Littlesprocket - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[217244]={}
TB.RECIPE_SOURCE_TARGETS[217244]["Vizzklick - Tanaris"]={{m=1446,x=51.01,y=27.36}}
TB.RECIPE_SOURCE_TARGETS[217258]={}
TB.RECIPE_SOURCE_TARGETS[217258]["Super-Seller 680 - Desolace"]={{m=1443,x=40.48,y=79.27}}
TB.RECIPE_SOURCE_TARGETS[217258]["Xizk Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.71,y=76.89}}
TB.RECIPE_SOURCE_TARGETS[217266]={}
TB.RECIPE_SOURCE_TARGETS[217266]["Large Solid Chest - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[217271]={}
TB.RECIPE_SOURCE_TARGETS[217271]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[217271]["Pratt McGrubben - Feralas"]={{m=1444,x=30.63,y=42.71}}
TB.RECIPE_SOURCE_TARGETS[217274]={}
TB.RECIPE_SOURCE_TARGETS[217274]["The Origins of Smithing - Stormwind City"]={{m=1453,x=62.85,y=36.81}}
TB.RECIPE_SOURCE_TARGETS[217276]={}
TB.RECIPE_SOURCE_TARGETS[217276]["Scarlet Protector - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[217280]={}
TB.RECIPE_SOURCE_TARGETS[217280]["Krinkle Goodsteel - Tanaris"]={{m=1446,x=51.46,y=28.81}}
TB.RECIPE_SOURCE_TARGETS[217282]={}
TB.RECIPE_SOURCE_TARGETS[217282]["Zarena Cromwind - Stranglethorn Vale"]={{m=1434,x=28.34,y=75.46}}
TB.RECIPE_SOURCE_TARGETS[217399]={}
TB.RECIPE_SOURCE_TARGETS[217399]["Dokimi - Thunder Bluff"]={{m=1456,x=39.40,y=53.40}}
TB.RECIPE_SOURCE_TARGETS[217399]["Gishah - Undercity"]={{m=1458,x=64.40,y=38.40}}
TB.RECIPE_SOURCE_TARGETS[217399]["Jornah - Orgrimmar"]={{m=1454,x=51.40,y=63.80}}
TB.RECIPE_SOURCE_TARGETS[217399]["Marcy Baker - Darnassus"]={{m=1457,x=59.20,y=56.60}}
TB.RECIPE_SOURCE_TARGETS[217399]["Tamelyn Aldridge - Ironforge"]={{m=1455,x=24.40,y=67.40}}
TB.RECIPE_SOURCE_TARGETS[221336]={}
TB.RECIPE_SOURCE_TARGETS[221336]["Maximillian \"The Greaser\" - Thousand Needles"]={{m=1441,x=79.80,y=77.20}}
TB.RECIPE_SOURCE_TARGETS[223163]={}
TB.RECIPE_SOURCE_TARGETS[223163]["Fel Interloper - Burning Steppes"]={{m=1428,x=22.40,y=52.60},{m=1428,x=72.00,y=30.20},{m=1428,x=36.00,y=61.60}}
TB.RECIPE_SOURCE_TARGETS[227898]={}
TB.RECIPE_SOURCE_TARGETS[227898]["Blimo Gadgetspring - Azshara"]={{m=1447,x=45.21,y=90.85}}
TB.RECIPE_SOURCE_TARGETS[227899]={}
TB.RECIPE_SOURCE_TARGETS[227899]["Cliff Breaker - Azshara"]={{m=1447,x=52.40,y=81.73},{m=1447,x=75.65,y=16.23}}
TB.RECIPE_SOURCE_TARGETS[227901]={}
TB.RECIPE_SOURCE_TARGETS[227901]["Ribbly Screwspigot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[227902]={}
TB.RECIPE_SOURCE_TARGETS[227902]["Plugger Spazzring - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[227903]={}
TB.RECIPE_SOURCE_TARGETS[227903]["Anvilrage Captain - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[227904]={}
TB.RECIPE_SOURCE_TARGETS[227904]["Anvilrage Marshal - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[227905]={}
TB.RECIPE_SOURCE_TARGETS[227905]["Azuregos - Azshara"]={{m=1447,x=53.26,y=80.43}}
TB.RECIPE_SOURCE_TARGETS[227905]["Baron Rivendare - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[227905]["Darkmaster Gandling - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[227905]["General Drakkisath - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[227905]["Lord Kazzak - The Tainted Scar"]={{m=1419,x=45.30,y=55.00}}
TB.RECIPE_SOURCE_TARGETS[227905]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[227906]={}
TB.RECIPE_SOURCE_TARGETS[227906]["Firebrand Grunt - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[227907]={}
TB.RECIPE_SOURCE_TARGETS[227907]["Firebrand Legionnaire - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[227908]={}
TB.RECIPE_SOURCE_TARGETS[227908]["Firegut Brute - Burning Steppes"]={{m=1428,x=81.88,y=42.05}}
TB.RECIPE_SOURCE_TARGETS[227910]={}
TB.RECIPE_SOURCE_TARGETS[227910]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[228114]={}
TB.RECIPE_SOURCE_TARGETS[228114]["Azuregos - Azshara"]={{m=1447,x=53.26,y=80.43}}
TB.RECIPE_SOURCE_TARGETS[228114]["Baron Rivendare - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[228114]["Darkmaster Gandling - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[228114]["General Drakkisath - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[228114]["Lord Kazzak - The Tainted Scar"]={{m=1419,x=45.30,y=55.00}}
TB.RECIPE_SOURCE_TARGETS[228114]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[228117]={}
TB.RECIPE_SOURCE_TARGETS[228117]["Azuregos - Azshara"]={{m=1447,x=53.26,y=80.43}}
TB.RECIPE_SOURCE_TARGETS[228117]["Baron Rivendare - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[228117]["Darkmaster Gandling - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[228117]["General Drakkisath - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[228117]["Lord Kazzak - The Tainted Scar"]={{m=1419,x=45.30,y=55.00}}
TB.RECIPE_SOURCE_TARGETS[228117]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[228119]={}
TB.RECIPE_SOURCE_TARGETS[228119]["King Mosh - Un'Goro Crater"]={{m=1449,x=35.30,y=35.99}}
TB.RECIPE_SOURCE_TARGETS[228120]={}
TB.RECIPE_SOURCE_TARGETS[228120]["King Mosh - Un'Goro Crater"]={{m=1449,x=35.30,y=35.99}}
TB.RECIPE_SOURCE_TARGETS[228121]={}
TB.RECIPE_SOURCE_TARGETS[228121]["Pix Xizzix - Stranglethorn Vale"]={{m=1434,x=28.52,y=75.86}}
TB.RECIPE_SOURCE_TARGETS[228276]={}
TB.RECIPE_SOURCE_TARGETS[228276]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[228301]={}
TB.RECIPE_SOURCE_TARGETS[228301]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[228303]={}
TB.RECIPE_SOURCE_TARGETS[228303]["Shen'dralar Provisioner - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[228309]={}
TB.RECIPE_SOURCE_TARGETS[228309]["Masat T'andr - Swamp of Sorrows"]={{m=1435,x=26.46,y=31.47}}
TB.RECIPE_SOURCE_TARGETS[228310]={}
TB.RECIPE_SOURCE_TARGETS[228310]["Azuregos - Azshara"]={{m=1447,x=53.26,y=80.43}}
TB.RECIPE_SOURCE_TARGETS[228310]["Baron Rivendare - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[228310]["Darkmaster Gandling - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[228310]["General Drakkisath - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[228310]["Lord Kazzak - The Tainted Scar"]={{m=1419,x=45.30,y=55.00}}
TB.RECIPE_SOURCE_TARGETS[228310]["Onyxia - Onyxia's Lair"]={{m=1445,x=52.90,y=77.71}}
TB.RECIPE_SOURCE_TARGETS[228312]={}
TB.RECIPE_SOURCE_TARGETS[228312]["Goraluk Anvilcrack - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[228313]={}
TB.RECIPE_SOURCE_TARGETS[228313]["Magnus Frostwake - Western Plaguelands"]={{m=1422,x=68.12,y=77.57}}
TB.RECIPE_SOURCE_TARGETS[228319]={}
TB.RECIPE_SOURCE_TARGETS[228319]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[228477]={}
TB.RECIPE_SOURCE_TARGETS[228477]["Knot Thimblejack's Cache - Dire Maul North"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[228979]={}
TB.RECIPE_SOURCE_TARGETS[228979]["Duke Hydraxis - Azshara"]={{m=1447,x=79.28,y=73.70}}
TB.RECIPE_SOURCE_TARGETS[228982]={}
TB.RECIPE_SOURCE_TARGETS[228982]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[232434]={}
TB.RECIPE_SOURCE_TARGETS[232434]["Apothecary Quinard - Silithus"]={{m=1451,x=50.75,y=69.67}}
TB.RECIPE_SOURCE_TARGETS[232434]["Chief Expeditionary Requisitioner Enkles - Silithus"]={{m=1451,x=33.33,y=51.08}}
TB.RECIPE_SOURCE_TARGETS[232437]={}
TB.RECIPE_SOURCE_TARGETS[232437]["Apothecary Quinard - Silithus"]={{m=1451,x=50.75,y=69.67}}
TB.RECIPE_SOURCE_TARGETS[232437]["Chief Expeditionary Requisitioner Enkles - Silithus"]={{m=1451,x=33.33,y=51.08}}
TB.RECIPE_SOURCE_TARGETS[232443]={}
TB.RECIPE_SOURCE_TARGETS[232443]["Apothecary Quinard - Silithus"]={{m=1451,x=50.75,y=69.67}}
TB.RECIPE_SOURCE_TARGETS[232443]["Chief Expeditionary Requisitioner Enkles - Silithus"]={{m=1451,x=33.33,y=51.08}}
TB.RECIPE_SOURCE_TARGETS[232610]={}
TB.RECIPE_SOURCE_TARGETS[232610]["Rin'wosho the Trader - Stranglethorn Vale"]={{m=1434,x=15.07,y=16.00}}
TB.RECIPE_SOURCE_TARGETS[236754]={}
TB.RECIPE_SOURCE_TARGETS[236754]["Gorn One Eye - Felwood"]={{m=1448,x=65.20,y=2.70}}
TB.RECIPE_SOURCE_TARGETS[236754]["Running Firewater - Azshara"]={{m=1447,x=57.70,y=21.02}}
TB.RECIPE_SOURCE_TARGETS[238298]={}
TB.RECIPE_SOURCE_TARGETS[238298]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238299]={}
TB.RECIPE_SOURCE_TARGETS[238299]["Alexei the Beastlord - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238299]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238300]={}
TB.RECIPE_SOURCE_TARGETS[238300]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238300]["High Commander Beatrix - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238306]={}
TB.RECIPE_SOURCE_TARGETS[238306]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238307]={}
TB.RECIPE_SOURCE_TARGETS[238307]["Alexei the Beastlord - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238307]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238308]={}
TB.RECIPE_SOURCE_TARGETS[238308]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238308]["High Commander Beatrix - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238314]={}
TB.RECIPE_SOURCE_TARGETS[238314]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238315]={}
TB.RECIPE_SOURCE_TARGETS[238315]["Alexei the Beastlord - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238315]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238316]={}
TB.RECIPE_SOURCE_TARGETS[238316]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238316]["High Commander Beatrix - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238322]={}
TB.RECIPE_SOURCE_TARGETS[238322]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238323]={}
TB.RECIPE_SOURCE_TARGETS[238323]["Alexei the Beastlord - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238323]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238324]={}
TB.RECIPE_SOURCE_TARGETS[238324]["Grand Crusader Caldoran - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[238324]["High Commander Beatrix - Scarlet Enclave"]={{m=1423,x=60.14,y=75.32}}
TB.RECIPE_SOURCE_TARGETS[249474]={}
TB.RECIPE_SOURCE_TARGETS[249474]["Coastal Frenzy - Darkshore"]={{m=1439,x=32.94,y=67.63},{m=1439,x=40.59,y=19.66}}
TB.RECIPE_SOURCE_TARGETS[249474]["Vile Fin Tidehunter - Silverpine Forest"]={{m=1421,x=60.89,y=16.40},{m=1421,x=56.21,y=27.50}}
TB.RECIPE_SOURCE_TARGETS[249475]={}
TB.RECIPE_SOURCE_TARGETS[249475]["Dark Strand Cultist - Ashenvale"]={{m=1440,x=31.11,y=30.25}}
TB.RECIPE_SOURCE_TARGETS[249476]={}
TB.RECIPE_SOURCE_TARGETS[249476]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249476]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249477]={}
TB.RECIPE_SOURCE_TARGETS[249477]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249477]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249478]={}
TB.RECIPE_SOURCE_TARGETS[249478]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249478]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249479]={}
TB.RECIPE_SOURCE_TARGETS[249479]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249479]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249480]={}
TB.RECIPE_SOURCE_TARGETS[249480]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249480]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249481]={}
TB.RECIPE_SOURCE_TARGETS[249481]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249481]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249482]={}
TB.RECIPE_SOURCE_TARGETS[249482]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249482]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249483]={}
TB.RECIPE_SOURCE_TARGETS[249483]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249483]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249484]={}
TB.RECIPE_SOURCE_TARGETS[249484]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249484]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249485]={}
TB.RECIPE_SOURCE_TARGETS[249485]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249485]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249486]={}
TB.RECIPE_SOURCE_TARGETS[249486]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[249486]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[249486]["Mysterious Mysticism - Desolace"]={{m=1443,x=35.46,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[249487]={}
TB.RECIPE_SOURCE_TARGETS[249487]["Boulderfist Magus - Arathi Highlands"]={{m=1417,x=52.96,y=77.02}}
TB.RECIPE_SOURCE_TARGETS[249488]={}
TB.RECIPE_SOURCE_TARGETS[249488]["Mage Hunter - Desolace"]={{m=1443,x=56.88,y=75.49}}
TB.RECIPE_SOURCE_TARGETS[249489]={}
TB.RECIPE_SOURCE_TARGETS[249489]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[249489]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[249489]["Mysterious Mysticism - Desolace"]={{m=1443,x=35.46,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[249493]={}
TB.RECIPE_SOURCE_TARGETS[249493]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249493]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249494]={}
TB.RECIPE_SOURCE_TARGETS[249494]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249494]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249495]={}
TB.RECIPE_SOURCE_TARGETS[249495]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249495]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249496]={}
TB.RECIPE_SOURCE_TARGETS[249496]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249496]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249502]={}
TB.RECIPE_SOURCE_TARGETS[249502]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249502]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249503]={}
TB.RECIPE_SOURCE_TARGETS[249503]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249503]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249504]={}
TB.RECIPE_SOURCE_TARGETS[249504]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249504]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249505]={}
TB.RECIPE_SOURCE_TARGETS[249505]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249505]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249506]={}
TB.RECIPE_SOURCE_TARGETS[249506]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249506]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249507]={}
TB.RECIPE_SOURCE_TARGETS[249507]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249507]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249508]={}
TB.RECIPE_SOURCE_TARGETS[249508]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249508]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249509]={}
TB.RECIPE_SOURCE_TARGETS[249509]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249509]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249510]={}
TB.RECIPE_SOURCE_TARGETS[249510]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249510]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249511]={}
TB.RECIPE_SOURCE_TARGETS[249511]["Firemane Scout - Dustwallow Marsh"]={{m=1445,x=42.60,y=68.60}}
TB.RECIPE_SOURCE_TARGETS[249512]={}
TB.RECIPE_SOURCE_TARGETS[249512]["Dustbelcher Ogre Mage - Badlands"]={{m=1418,x=7.66,y=89.53}}
TB.RECIPE_SOURCE_TARGETS[249513]={}
TB.RECIPE_SOURCE_TARGETS[249513]["Hatecrest Sorceress - Feralas"]={{m=1444,x=25.85,y=66.99}}
TB.RECIPE_SOURCE_TARGETS[249514]={}
TB.RECIPE_SOURCE_TARGETS[249514]["Deadwood Gardener - Felwood"]={{m=1448,x=48.42,y=89.84}}
TB.RECIPE_SOURCE_TARGETS[249515]={}
TB.RECIPE_SOURCE_TARGETS[249515]["Muculent Ooze - Un'Goro Crater"]={{m=1449,x=67.90,y=36.37}}
TB.RECIPE_SOURCE_TARGETS[249516]={}
TB.RECIPE_SOURCE_TARGETS[249516]["Spitelash Myrmidon - Azshara"]={{m=1447,x=46.13,y=53.03}}
TB.RECIPE_SOURCE_TARGETS[249519]={}
TB.RECIPE_SOURCE_TARGETS[249519]["Mor Grayhoof - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[249520]={}
TB.RECIPE_SOURCE_TARGETS[249520]["Pyroguard Emberseer - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[249521]={}
TB.RECIPE_SOURCE_TARGETS[249521]["Mother Smolderweb - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[249522]={}
TB.RECIPE_SOURCE_TARGETS[249522]["Flamekin Torcher - Burning Steppes"]={{m=1428,x=36.85,y=60.66},{m=1428,x=50.97,y=34.96},{m=1428,x=65.30,y=29.30}}
TB.RECIPE_SOURCE_TARGETS[249523]={}
TB.RECIPE_SOURCE_TARGETS[249523]["Spectral Tutor - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[249523]["Trash Loot - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[249524]={}
TB.RECIPE_SOURCE_TARGETS[249524]["Maleki the Pallid - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[249524]["Nerub'enkan - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[249524]["Thuzadin Acolyte - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[249524]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[249525]={}
TB.RECIPE_SOURCE_TARGETS[249525]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249525]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249526]={}
TB.RECIPE_SOURCE_TARGETS[249526]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249526]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249529]={}
TB.RECIPE_SOURCE_TARGETS[249529]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249529]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249530]={}
TB.RECIPE_SOURCE_TARGETS[249530]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249530]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249532]={}
TB.RECIPE_SOURCE_TARGETS[249532]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249532]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249534]={}
TB.RECIPE_SOURCE_TARGETS[249534]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249534]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249535]={}
TB.RECIPE_SOURCE_TARGETS[249535]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249535]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249536]={}
TB.RECIPE_SOURCE_TARGETS[249536]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249536]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249537]={}
TB.RECIPE_SOURCE_TARGETS[249537]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249537]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249538]={}
TB.RECIPE_SOURCE_TARGETS[249538]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249538]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249539]={}
TB.RECIPE_SOURCE_TARGETS[249539]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[249539]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[249879]={}
TB.RECIPE_SOURCE_TARGETS[249879]["Frostmane Seer - Dun Morogh"]={{m=1426,x=41.76,y=35.23},{m=1426,x=41.39,y=44.38}}
TB.RECIPE_SOURCE_TARGETS[249880]={}
TB.RECIPE_SOURCE_TARGETS[249880]["Windshear Geomancer - Stonetalon Mountains"]={{m=1442,x=74.11,y=59.48}}
TB.RECIPE_SOURCE_TARGETS[249881]={}
TB.RECIPE_SOURCE_TARGETS[249881]["Torn Fin Oracle - Hillsbrad Foothills"]={{m=1424,x=42.73,y=69.21}}
TB.RECIPE_SOURCE_TARGETS[249882]={}
TB.RECIPE_SOURCE_TARGETS[249882]["Woodpaw Mystic - Feralas"]={{m=1444,x=70.88,y=56.64}}
TB.RECIPE_SOURCE_TARGETS[249883]={}
TB.RECIPE_SOURCE_TARGETS[249883]["Marsh Oracle - Swamp of Sorrows"]={{m=1435,x=61.41,y=84.34},{m=1435,x=94.86,y=61.00}}
TB.RECIPE_SOURCE_TARGETS[249884]={}
TB.RECIPE_SOURCE_TARGETS[249884]["Deadwind Ogre Mage - Deadwind Pass"]={{m=1430,x=52.41,y=57.04},{m=1430,x=59.53,y=73.06},{m=1430,x=58.31,y=60.15}}
TB.RECIPE_SOURCE_TARGETS[249885]={}
TB.RECIPE_SOURCE_TARGETS[249885]["Aza'bek - The Barrens"]={{m=1413,x=49.74,y=29.36}}
TB.RECIPE_SOURCE_TARGETS[249885]["Kalsey Sanden - Redridge Mountains"]={{m=1433,x=10.78,y=72.71}}
TB.RECIPE_SOURCE_TARGETS[249886]={}
TB.RECIPE_SOURCE_TARGETS[249886]["Aza'bek - The Barrens"]={{m=1413,x=49.74,y=29.36}}
TB.RECIPE_SOURCE_TARGETS[249886]["Kalsey Sanden - Redridge Mountains"]={{m=1433,x=10.78,y=72.71}}
TB.RECIPE_SOURCE_TARGETS[249887]={}
TB.RECIPE_SOURCE_TARGETS[249887]["Aza'bek - The Barrens"]={{m=1413,x=49.74,y=29.36}}
TB.RECIPE_SOURCE_TARGETS[249887]["Kalsey Sanden - Redridge Mountains"]={{m=1433,x=10.78,y=72.71}}
TB.RECIPE_SOURCE_TARGETS[249888]={}
TB.RECIPE_SOURCE_TARGETS[249888]["Aza'bek - The Barrens"]={{m=1413,x=49.74,y=29.36}}
TB.RECIPE_SOURCE_TARGETS[249888]["Kalsey Sanden - Redridge Mountains"]={{m=1433,x=10.78,y=72.71}}
TB.RECIPE_SOURCE_TARGETS[249889]={}
TB.RECIPE_SOURCE_TARGETS[249889]["Aza'bek - The Barrens"]={{m=1413,x=49.74,y=29.36}}
TB.RECIPE_SOURCE_TARGETS[249889]["Kalsey Sanden - Redridge Mountains"]={{m=1433,x=10.78,y=72.71}}
TB.RECIPE_SOURCE_TARGETS[249890]={}
TB.RECIPE_SOURCE_TARGETS[249890]["Aza'bek - The Barrens"]={{m=1413,x=49.74,y=29.36}}
TB.RECIPE_SOURCE_TARGETS[249890]["Kalsey Sanden - Redridge Mountains"]={{m=1433,x=10.78,y=72.71}}
TB.RECIPE_SOURCE_TARGETS[250173]={}
TB.RECIPE_SOURCE_TARGETS[250173]["Qia - Winterspring"]={{m=1452,x=61.20,y=37.21},{m=1452,x=61.20,y=37.20}}
TB.RECIPE_SOURCE_TARGETS[250175]={}
TB.RECIPE_SOURCE_TARGETS[250175]["Monstrous Plaguebat - Eastern Plaguelands"]={{m=1423,x=52.92,y=27.01},{m=1423,x=15.88,y=21.46},{m=1423,x=26.18,y=31.67}}
TB.RECIPE_SOURCE_TARGETS[250176]={}
TB.RECIPE_SOURCE_TARGETS[250176]["Child of Tortolla - Mount Hyjal"]={{m=2482,x=34.28,y=45.76}}
TB.RECIPE_SOURCE_TARGETS[250177]={}
TB.RECIPE_SOURCE_TARGETS[250177]["Ghostfang Alpha - Mount Hyjal"]={{m=2482,x=27.22,y=43.60}}
TB.RECIPE_SOURCE_TARGETS[250178]={}
TB.RECIPE_SOURCE_TARGETS[250178]["Rabid Shardtooth - Winterspring"]={{m=1452,x=58.37,y=71.84},{m=1452,x=67.08,y=69.76}}
TB.RECIPE_SOURCE_TARGETS[250180]={}
TB.RECIPE_SOURCE_TARGETS[250180]["Frostsaber Pride Watcher - Winterspring"]={{m=1452,x=50.69,y=8.78}}
TB.RECIPE_SOURCE_TARGETS[250181]={}
TB.RECIPE_SOURCE_TARGETS[250181]["Venomhide Ravasaur - Un'Goro Crater"]={{m=1449,x=67.47,y=52.81}}
TB.RECIPE_SOURCE_TARGETS[250182]={}
TB.RECIPE_SOURCE_TARGETS[250182]["Ashenvale Bear - Ashenvale"]={{m=1440,x=44.95,y=57.97},{m=1440,x=66.76,y=83.87},{m=1440,x=31.55,y=40.68}}
TB.RECIPE_SOURCE_TARGETS[250183]={}
TB.RECIPE_SOURCE_TARGETS[250183]["Various sources - The Shaper's Terrace"]={{m=1449,x=48.00,y=6.03}}
TB.RECIPE_SOURCE_TARGETS[250184]={}
TB.RECIPE_SOURCE_TARGETS[250184]["Bloodfen Lashtail - Dustwallow Marsh"]={{m=1445,x=33.11,y=65.74}}
TB.RECIPE_SOURCE_TARGETS[250185]={}
TB.RECIPE_SOURCE_TARGETS[250185]["Changing Tastes - Excavation Site: Wetlands"]={{m=1437,x=24.50,y=73.40},{m=1454,x=57.20,y=53.32}}
TB.RECIPE_SOURCE_TARGETS[250185]["Young Stranglethorn Raptor - Stranglethorn Vale"]={{m=1434,x=24.16,y=16.26}}
TB.RECIPE_SOURCE_TARGETS[250186]={}
TB.RECIPE_SOURCE_TARGETS[250186]["Lost One Cook - Swamp of Sorrows"]={{m=1435,x=62.50,y=23.31}}
TB.RECIPE_SOURCE_TARGETS[250187]={}
TB.RECIPE_SOURCE_TARGETS[250187]["Mottled Raptor - Wetlands"]={{m=1437,x=25.22,y=49.77}}
TB.RECIPE_SOURCE_TARGETS[250187]["Sunscale Screecher - The Barrens"]={{m=1413,x=55.99,y=33.56},{m=1413,x=42.46,y=30.46}}
TB.RECIPE_SOURCE_TARGETS[250188]={}
TB.RECIPE_SOURCE_TARGETS[250188]["Dire Condor - Redridge Mountains"]={{m=1433,x=47.32,y=38.79},{m=1433,x=54.70,y=76.07}}
TB.RECIPE_SOURCE_TARGETS[250189]={}
TB.RECIPE_SOURCE_TARGETS[250189]["Spitelash Enchantress - Azshara"]={{m=1447,x=69.82,y=84.39}}
TB.RECIPE_SOURCE_TARGETS[250363]={}
TB.RECIPE_SOURCE_TARGETS[250363]["Nether Sorceress - Desolace"]={{m=1443,x=52.02,y=83.96}}
TB.RECIPE_SOURCE_TARGETS[250364]={}
TB.RECIPE_SOURCE_TARGETS[250364]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250364]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250365]={}
TB.RECIPE_SOURCE_TARGETS[250365]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250365]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250366]={}
TB.RECIPE_SOURCE_TARGETS[250366]["Elder Finseer - Elwynn Forest"]={{m=1429,x=79.10,y=53.53}}
TB.RECIPE_SOURCE_TARGETS[250366]["Murloc Forager - Elwynn Forest"]={{m=1429,x=79.46,y=48.20},{m=1429,x=63.36,y=82.80},{m=1429,x=76.60,y=85.57}}
TB.RECIPE_SOURCE_TARGETS[250366]["Vile Fin Attacker - Tirisfal Glades"]={{m=1420,x=16.37,y=57.10},{m=1420,x=26.49,y=45.39}}
TB.RECIPE_SOURCE_TARGETS[250366]["Vile Fin Muckdweller - Tirisfal Glades"]={{m=1420,x=70.42,y=27.12},{m=1420,x=36.53,y=38.39},{m=1420,x=26.00,y=48.35}}
TB.RECIPE_SOURCE_TARGETS[250367]={}
TB.RECIPE_SOURCE_TARGETS[250367]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250367]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250368]={}
TB.RECIPE_SOURCE_TARGETS[250368]["Xavian Hellcaller - Ashenvale"]={{m=1440,x=78.23,y=44.80}}
TB.RECIPE_SOURCE_TARGETS[250369]={}
TB.RECIPE_SOURCE_TARGETS[250369]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250369]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250370]={}
TB.RECIPE_SOURCE_TARGETS[250370]["Kolkar Centaur - Desolace"]={{m=1443,x=69.35,y=46.87}}
TB.RECIPE_SOURCE_TARGETS[250371]={}
TB.RECIPE_SOURCE_TARGETS[250371]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250371]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250372]={}
TB.RECIPE_SOURCE_TARGETS[250372]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250372]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250373]={}
TB.RECIPE_SOURCE_TARGETS[250373]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250373]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250374]={}
TB.RECIPE_SOURCE_TARGETS[250374]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250374]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250375]={}
TB.RECIPE_SOURCE_TARGETS[250375]["Venture Co. Hireling - Mulgore"]={{m=1412,x=51.71,y=68.52}}
TB.RECIPE_SOURCE_TARGETS[250375]["Young Wendigo - Dun Morogh"]={{m=1426,x=42.49,y=54.97}}
TB.RECIPE_SOURCE_TARGETS[250376]={}
TB.RECIPE_SOURCE_TARGETS[250376]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250376]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250377]={}
TB.RECIPE_SOURCE_TARGETS[250377]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250377]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250378]={}
TB.RECIPE_SOURCE_TARGETS[250378]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250378]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250379]={}
TB.RECIPE_SOURCE_TARGETS[250379]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250379]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250380]={}
TB.RECIPE_SOURCE_TARGETS[250380]["Gnarlpine Gardener - Teldrassil"]={{m=1438,x=66.07,y=60.40}}
TB.RECIPE_SOURCE_TARGETS[250380]["Kul Tiras Sailor - Durotar"]={{m=1411,x=57.39,y=56.76}}
TB.RECIPE_SOURCE_TARGETS[250381]={}
TB.RECIPE_SOURCE_TARGETS[250381]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250381]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250382]={}
TB.RECIPE_SOURCE_TARGETS[250382]["Bloodfury Harpy - Stonetalon Mountains"]={{m=1442,x=32.84,y=64.18}}
TB.RECIPE_SOURCE_TARGETS[250383]={}
TB.RECIPE_SOURCE_TARGETS[250383]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250383]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250384]={}
TB.RECIPE_SOURCE_TARGETS[250384]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250384]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250385]={}
TB.RECIPE_SOURCE_TARGETS[250385]["Shadethicket Oracle - Ashenvale"]={{m=1440,x=66.66,y=82.17}}
TB.RECIPE_SOURCE_TARGETS[250386]={}
TB.RECIPE_SOURCE_TARGETS[250386]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250386]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250387]={}
TB.RECIPE_SOURCE_TARGETS[250387]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250387]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250388]={}
TB.RECIPE_SOURCE_TARGETS[250388]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250388]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250389]={}
TB.RECIPE_SOURCE_TARGETS[250389]["Galak Mauler - Thousand Needles"]={{m=1441,x=43.12,y=33.33},{m=1441,x=17.83,y=21.65}}
TB.RECIPE_SOURCE_TARGETS[250976]={}
TB.RECIPE_SOURCE_TARGETS[250976]["Dustwind Harpy - Durotar"]={{m=1411,x=47.74,y=31.12}}
TB.RECIPE_SOURCE_TARGETS[250976]["Kobold Geomancer - Elwynn Forest"]={{m=1429,x=62.20,y=55.74}}
TB.RECIPE_SOURCE_TARGETS[250977]={}
TB.RECIPE_SOURCE_TARGETS[250977]["Blackwood Totemic - Darkshore"]={{m=1439,x=51.93,y=33.57},{m=1439,x=44.52,y=89.01},{m=1439,x=40.64,y=77.99}}
TB.RECIPE_SOURCE_TARGETS[250977]["Witchwing Windcaller - The Barrens"]={{m=1413,x=38.84,y=13.93}}
TB.RECIPE_SOURCE_TARGETS[250978]={}
TB.RECIPE_SOURCE_TARGETS[250978]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250978]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250979]={}
TB.RECIPE_SOURCE_TARGETS[250979]["A New Need for Shadow Protection - Desolace"]={{m=1443,x=70.47,y=70.42}}
TB.RECIPE_SOURCE_TARGETS[250979]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[250979]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[250980]={}
TB.RECIPE_SOURCE_TARGETS[250980]["Spitelash Screamer - Azshara"]={{m=1447,x=31.67,y=53.74}}
TB.RECIPE_SOURCE_TARGETS[250981]={}
TB.RECIPE_SOURCE_TARGETS[250981]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250981]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250982]={}
TB.RECIPE_SOURCE_TARGETS[250982]["Bloodfeather Harpy - Teldrassil"]={{m=1438,x=36.75,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[250982]["Hatescreech - Teldrassil"]={{m=1438,x=35.05,y=39.29}}
TB.RECIPE_SOURCE_TARGETS[250982]["Windfury Wind Witch - Mulgore"]={{m=1412,x=61.73,y=71.98},{m=1412,x=34.62,y=48.38}}
TB.RECIPE_SOURCE_TARGETS[250982]["Windmistress Gaedress - Teldrassil"]={{m=1438,x=33.18,y=36.13}}
TB.RECIPE_SOURCE_TARGETS[250983]={}
TB.RECIPE_SOURCE_TARGETS[250983]["Raging Rot Hide - Silverpine Forest"]={{m=1421,x=65.89,y=23.86}}
TB.RECIPE_SOURCE_TARGETS[250984]={}
TB.RECIPE_SOURCE_TARGETS[250984]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250984]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250985]={}
TB.RECIPE_SOURCE_TARGETS[250985]["A New Need for Shadow Protection - Desolace"]={{m=1443,x=70.47,y=70.42}}
TB.RECIPE_SOURCE_TARGETS[250985]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[250985]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[250986]={}
TB.RECIPE_SOURCE_TARGETS[250986]["Northspring Roguefeather - Feralas"]={{m=1444,x=38.18,y=12.08}}
TB.RECIPE_SOURCE_TARGETS[250987]={}
TB.RECIPE_SOURCE_TARGETS[250987]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250987]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250988]={}
TB.RECIPE_SOURCE_TARGETS[250988]["Gnarlpine Mystic - Teldrassil"]={{m=1438,x=68.63,y=52.85}}
TB.RECIPE_SOURCE_TARGETS[250988]["Tirisfal Farmer - Tirisfal Glades"]={{m=1420,x=37.49,y=51.63}}
TB.RECIPE_SOURCE_TARGETS[250989]={}
TB.RECIPE_SOURCE_TARGETS[250989]["Stormscale Siren - Darkshore"]={{m=1439,x=55.72,y=35.23}}
TB.RECIPE_SOURCE_TARGETS[250989]["Theramore Preserver - The Barrens"]={{m=1413,x=61.80,y=54.93}}
TB.RECIPE_SOURCE_TARGETS[250990]={}
TB.RECIPE_SOURCE_TARGETS[250990]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250990]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250992]={}
TB.RECIPE_SOURCE_TARGETS[250992]["Vilebranch Witch Doctor - The Hinterlands"]={{m=1425,x=67.35,y=68.72},{m=1425,x=63.75,y=59.94}}
TB.RECIPE_SOURCE_TARGETS[250993]={}
TB.RECIPE_SOURCE_TARGETS[250993]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250993]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250994]={}
TB.RECIPE_SOURCE_TARGETS[250994]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250994]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250995]={}
TB.RECIPE_SOURCE_TARGETS[250995]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250995]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250997]={}
TB.RECIPE_SOURCE_TARGETS[250997]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250997]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250998]={}
TB.RECIPE_SOURCE_TARGETS[250998]["Apothecary Durelle - The Barrens"]={{m=1413,x=49.91,y=29.54}}
TB.RECIPE_SOURCE_TARGETS[250998]["Nina Surefire - Redridge Mountains"]={{m=1433,x=10.82,y=72.47}}
TB.RECIPE_SOURCE_TARGETS[250999]={}
TB.RECIPE_SOURCE_TARGETS[250999]["Algernon - Undercity"]={{m=1458,x=51.71,y=74.67}}
TB.RECIPE_SOURCE_TARGETS[250999]["Maria Lumere - Stormwind City"]={{m=1453,x=55.90,y=85.64}}
TB.RECIPE_SOURCE_TARGETS[251335]={}
TB.RECIPE_SOURCE_TARGETS[251335]["Syndicate Watchman - Hillsbrad Foothills"]={{m=1424,x=79.71,y=43.17},{m=1424,x=67.07,y=47.70}}
TB.RECIPE_SOURCE_TARGETS[251336]={}
TB.RECIPE_SOURCE_TARGETS[251336]["Skeletal Warrior - Duskwood"]={{m=1431,x=78.96,y=69.68}}
TB.RECIPE_SOURCE_TARGETS[251337]={}
TB.RECIPE_SOURCE_TARGETS[251337]["Wrathtail Myrmidon - Ashenvale"]={{m=1440,x=7.18,y=13.74}}
TB.RECIPE_SOURCE_TARGETS[251338]={}
TB.RECIPE_SOURCE_TARGETS[251338]["Shadowhide Gnoll - Redridge Mountains"]={{m=1433,x=69.16,y=49.17}}
TB.RECIPE_SOURCE_TARGETS[251339]={}
TB.RECIPE_SOURCE_TARGETS[251339]["Grimtotem Bandit - Thousand Needles"]={{m=1441,x=37.91,y=35.16},{m=1441,x=33.21,y=38.11},{m=1441,x=33.35,y=27.43}}
TB.RECIPE_SOURCE_TARGETS[251340]={}
TB.RECIPE_SOURCE_TARGETS[251340]["Bazzalan - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251340]["Fel Steed - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251340]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251340]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251340]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251340]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251341]={}
TB.RECIPE_SOURCE_TARGETS[251341]["Captain Greenskin - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251341]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251341]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251341]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251342]={}
TB.RECIPE_SOURCE_TARGETS[251342]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251342]["Oggleflint - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251343]={}
TB.RECIPE_SOURCE_TARGETS[251343]["Bazzalan - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251343]["Captain Greenskin - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251343]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251344]={}
TB.RECIPE_SOURCE_TARGETS[251344]["Bazzalan - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251344]["Jergosh the Invoker - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251344]["Taragaman the Hungerer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251345]={}
TB.RECIPE_SOURCE_TARGETS[251345]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251345]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251345]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251345]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251346]={}
TB.RECIPE_SOURCE_TARGETS[251346]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251346]["Skum - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251346]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251347]={}
TB.RECIPE_SOURCE_TARGETS[251347]["Archmage Arugal - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251347]["Odo the Blindwatcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251347]["Razorclaw the Butcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251347]["Skum - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251348]={}
TB.RECIPE_SOURCE_TARGETS[251348]["Commander Springvale - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251348]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251348]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251348]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251348]["Razorclaw the Butcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251348]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251348]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251348]["Wolf Master Nandos - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251349]={}
TB.RECIPE_SOURCE_TARGETS[251349]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251349]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251349]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251349]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251350]={}
TB.RECIPE_SOURCE_TARGETS[251350]["Dextren Ward - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251350]["Hamhock - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251350]["Interrogator Vishas - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[251350]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[251350]["Roogug - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251351]={}
TB.RECIPE_SOURCE_TARGETS[251351]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251351]["Bloodmage Thalnos - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[251351]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[251351]["Old Serra'kis - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251351]["Overlord Ramtusk - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251351]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251351]["Viscous Fallout - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[251352]={}
TB.RECIPE_SOURCE_TARGETS[251352]["Aggem Thorncurse - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251352]["Houndmaster Loksey - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[251352]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251352]["Viscous Fallout - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[251353]={}
TB.RECIPE_SOURCE_TARGETS[251353]["Aggem Thorncurse - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251353]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251353]["Crowd Pummeler 9-60 - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[251353]["Houndmaster Loksey - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[251353]["Interrogator Vishas - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[251353]["Lorgus Jett - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251353]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251354]={}
TB.RECIPE_SOURCE_TARGETS[251354]["Agathelos the Raging - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251354]["Death Speaker Jargba - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251354]["Lorgus Jett - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251354]["Mekgineer Thermaplugg - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[251354]["Overlord Ramtusk - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251355]={}
TB.RECIPE_SOURCE_TARGETS[251355]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251355]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251356]={}
TB.RECIPE_SOURCE_TARGETS[251356]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251356]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251357]={}
TB.RECIPE_SOURCE_TARGETS[251357]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251357]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251358]={}
TB.RECIPE_SOURCE_TARGETS[251358]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251358]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251359]={}
TB.RECIPE_SOURCE_TARGETS[251359]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251359]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251360]={}
TB.RECIPE_SOURCE_TARGETS[251360]["Bazzalan - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251360]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251360]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251360]["Jergosh the Invoker - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251360]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251360]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251360]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251360]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251360]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251361]={}
TB.RECIPE_SOURCE_TARGETS[251361]["Fel Steed - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251361]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251361]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251361]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251361]["Taragaman the Hungerer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251362]={}
TB.RECIPE_SOURCE_TARGETS[251362]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251362]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251362]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251362]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251362]["Oggleflint - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251362]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251362]["Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251362]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251362]["Taragaman the Hungerer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251363]={}
TB.RECIPE_SOURCE_TARGETS[251363]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251363]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251363]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251363]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251363]["Taragaman the Hungerer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251364]={}
TB.RECIPE_SOURCE_TARGETS[251364]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251364]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251364]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251364]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251364]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251364]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[251364]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251364]["Taragaman the Hungerer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[251365]={}
TB.RECIPE_SOURCE_TARGETS[251365]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251365]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251366]={}
TB.RECIPE_SOURCE_TARGETS[251366]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251366]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251367]={}
TB.RECIPE_SOURCE_TARGETS[251367]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251367]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251368]={}
TB.RECIPE_SOURCE_TARGETS[251368]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251368]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251369]={}
TB.RECIPE_SOURCE_TARGETS[251369]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251369]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251370]={}
TB.RECIPE_SOURCE_TARGETS[251370]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251370]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251371]={}
TB.RECIPE_SOURCE_TARGETS[251371]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251371]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251372]={}
TB.RECIPE_SOURCE_TARGETS[251372]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251372]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251373]={}
TB.RECIPE_SOURCE_TARGETS[251373]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251373]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251374]={}
TB.RECIPE_SOURCE_TARGETS[251374]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251374]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251375]={}
TB.RECIPE_SOURCE_TARGETS[251375]["Dextren Ward - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251375]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251375]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251375]["Old Serra'kis - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251375]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251376]={}
TB.RECIPE_SOURCE_TARGETS[251376]["Aggem Thorncurse - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251376]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251376]["Dextren Ward - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251376]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251376]["Lorgus Jett - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251376]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251377]={}
TB.RECIPE_SOURCE_TARGETS[251377]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251377]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251377]["Hamhock - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251377]["Lorgus Jett - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251377]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251378]={}
TB.RECIPE_SOURCE_TARGETS[251378]["Agathelos the Raging - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251378]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251378]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251378]["Old Serra'kis - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251378]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251379]={}
TB.RECIPE_SOURCE_TARGETS[251379]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251379]["Kam Deepfury - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251379]["Overlord Ramtusk - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[251379]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251379]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251380]={}
TB.RECIPE_SOURCE_TARGETS[251380]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251380]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251380]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251380]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251380]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251380]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251381]={}
TB.RECIPE_SOURCE_TARGETS[251381]["Baron Silverlaine - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251381]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251381]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251381]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251381]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251381]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251382]={}
TB.RECIPE_SOURCE_TARGETS[251382]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251382]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251382]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251382]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251382]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251382]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251382]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[251382]["Wolf Master Nandos - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251383]={}
TB.RECIPE_SOURCE_TARGETS[251383]["Commander Springvale - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[251383]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251383]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[251383]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251384]={}
TB.RECIPE_SOURCE_TARGETS[251384]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251384]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251384]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[251385]={}
TB.RECIPE_SOURCE_TARGETS[251385]["Screeching Roguefeather - Thousand Needles"]={{m=1441,x=27.35,y=51.00}}
TB.RECIPE_SOURCE_TARGETS[251386]={}
TB.RECIPE_SOURCE_TARGETS[251386]["Syndicate Highwayman - Arathi Highlands"]={{m=1417,x=30.97,y=29.79}}
TB.RECIPE_SOURCE_TARGETS[251386]["Syndicate Smuggler - Arathi Highlands"]={{m=1417,x=15.56,y=42.96}}
TB.RECIPE_SOURCE_TARGETS[251387]={}
TB.RECIPE_SOURCE_TARGETS[251387]["Slitherblade Naga - Desolace"]={{m=1443,x=37.00,y=21.91}}
TB.RECIPE_SOURCE_TARGETS[251388]={}
TB.RECIPE_SOURCE_TARGETS[251388]["Kurzen Jungle Fighter - Stranglethorn Vale"]={{m=1434,x=44.64,y=9.98}}
TB.RECIPE_SOURCE_TARGETS[251389]={}
TB.RECIPE_SOURCE_TARGETS[251389]["Dustbelcher Warrior - Badlands"]={{m=1418,x=65.66,y=23.49}}
TB.RECIPE_SOURCE_TARGETS[251390]={}
TB.RECIPE_SOURCE_TARGETS[251390]["Big, No, MASSIVE Iron Axes - Desolace"]={{m=1443,x=69.83,y=77.92}}
TB.RECIPE_SOURCE_TARGETS[251390]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[251390]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[251391]={}
TB.RECIPE_SOURCE_TARGETS[251391]["Crushridge Ogre - Alterac Mountains"]={{m=1416,x=48.90,y=43.25}}
TB.RECIPE_SOURCE_TARGETS[251392]={}
TB.RECIPE_SOURCE_TARGETS[251392]["Magram Necromancer - Shen'dralas"]={{m=2652,x=41.58,y=28.84},{m=2652,x=59.25,y=52.74},{m=2652,x=58.00,y=68.94}}
TB.RECIPE_SOURCE_TARGETS[251392]["Outcast Necromancer - Desolace"]={{m=1443,x=63.44,y=89.38}}
TB.RECIPE_SOURCE_TARGETS[251393]={}
TB.RECIPE_SOURCE_TARGETS[251393]["Daggerspine Sorceress - Arathi Highlands"]={{m=1417,x=20.65,y=85.00}}
TB.RECIPE_SOURCE_TARGETS[251394]={}
TB.RECIPE_SOURCE_TARGETS[251394]["Stonevault Shaman - Badlands"]={{m=1418,x=49.89,y=68.38}}
TB.RECIPE_SOURCE_TARGETS[251395]={}
TB.RECIPE_SOURCE_TARGETS[251395]["Naga Explorer - Stranglethorn Vale"]={{m=1434,x=26.20,y=62.42}}
TB.RECIPE_SOURCE_TARGETS[251396]={}
TB.RECIPE_SOURCE_TARGETS[251396]["Witherbark Sadist - The Hinterlands"]={{m=1425,x=36.62,y=71.46}}
TB.RECIPE_SOURCE_TARGETS[251397]={}
TB.RECIPE_SOURCE_TARGETS[251397]["Southsea Pirate - Tanaris"]={{m=1446,x=71.97,y=45.81}}
TB.RECIPE_SOURCE_TARGETS[251399]={}
TB.RECIPE_SOURCE_TARGETS[251399]["Arcanist Doan - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[251399]["Sergeant Bly - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[251401]={}
TB.RECIPE_SOURCE_TARGETS[251401]["Arcanist Doan - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[251401]["Sergeant Bly - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[251402]={}
TB.RECIPE_SOURCE_TARGETS[251402]["High Inquisitor Whitemane - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[251403]={}
TB.RECIPE_SOURCE_TARGETS[251403]["Atal'alarion - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[251403]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[251403]["Princess Theradras - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[251404]={}
TB.RECIPE_SOURCE_TARGETS[251404]["Lord Roccor - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[251404]["Morphaz - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[251404]["Razorlash - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[251404]["Witch Doctor Zum'rah - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[251405]={}
TB.RECIPE_SOURCE_TARGETS[251405]["Noxxion - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[251406]={}
TB.RECIPE_SOURCE_TARGETS[251406]["Archaedas - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[251406]["Plugger Spazzring - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[251406]["Shadowpriest Sezz'ziz - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[251406]["Tinkerer Gizlock - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[251407]={}
TB.RECIPE_SOURCE_TARGETS[251407]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[251407]["High Interrogator Gerstahn - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[251407]["Houndmaster Grebmar - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[251407]["Landslide - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[251407]["Pyromancer Loregrain - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[251407]["Shade of Eranikus - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[251413]={}
TB.RECIPE_SOURCE_TARGETS[251413]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251413]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251414]={}
TB.RECIPE_SOURCE_TARGETS[251414]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251414]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251415]={}
TB.RECIPE_SOURCE_TARGETS[251415]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251415]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251416]={}
TB.RECIPE_SOURCE_TARGETS[251416]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251416]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251417]={}
TB.RECIPE_SOURCE_TARGETS[251417]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251417]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251418]={}
TB.RECIPE_SOURCE_TARGETS[251418]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251418]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251419]={}
TB.RECIPE_SOURCE_TARGETS[251419]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251419]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251420]={}
TB.RECIPE_SOURCE_TARGETS[251420]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251420]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251421]={}
TB.RECIPE_SOURCE_TARGETS[251421]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251421]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251422]={}
TB.RECIPE_SOURCE_TARGETS[251422]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251422]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251423]={}
TB.RECIPE_SOURCE_TARGETS[251423]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251423]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251424]={}
TB.RECIPE_SOURCE_TARGETS[251424]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251424]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251425]={}
TB.RECIPE_SOURCE_TARGETS[251425]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251425]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251426]={}
TB.RECIPE_SOURCE_TARGETS[251426]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251426]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251427]={}
TB.RECIPE_SOURCE_TARGETS[251427]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251427]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251428]={}
TB.RECIPE_SOURCE_TARGETS[251428]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251428]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251429]={}
TB.RECIPE_SOURCE_TARGETS[251429]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251429]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251430]={}
TB.RECIPE_SOURCE_TARGETS[251430]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251430]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251431]={}
TB.RECIPE_SOURCE_TARGETS[251431]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251431]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251432]={}
TB.RECIPE_SOURCE_TARGETS[251432]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251432]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251433]={}
TB.RECIPE_SOURCE_TARGETS[251433]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251433]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251434]={}
TB.RECIPE_SOURCE_TARGETS[251434]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251434]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251435]={}
TB.RECIPE_SOURCE_TARGETS[251435]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251435]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251436]={}
TB.RECIPE_SOURCE_TARGETS[251436]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251436]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251437]={}
TB.RECIPE_SOURCE_TARGETS[251437]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251437]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251438]={}
TB.RECIPE_SOURCE_TARGETS[251438]["Highborne Apparition - Azshara"]={{m=1447,x=16.57,y=69.40}}
TB.RECIPE_SOURCE_TARGETS[251438]["Highborne Lichling - Azshara"]={{m=1447,x=16.67,y=70.78}}
TB.RECIPE_SOURCE_TARGETS[251439]={}
TB.RECIPE_SOURCE_TARGETS[251439]["Dark Iron Lookout - Searing Gorge"]={{m=1427,x=52.51,y=58.00},{m=1427,x=33.19,y=53.54},{m=1427,x=37.12,y=60.80}}
TB.RECIPE_SOURCE_TARGETS[251439]["Dark Iron Sentry - Searing Gorge"]={{m=1427,x=40.78,y=35.72},{m=1427,x=34.54,y=54.22},{m=1427,x=36.83,y=60.17}}
TB.RECIPE_SOURCE_TARGETS[251439]["Dark Iron Taskmaster - Searing Gorge"]={{m=1427,x=43.12,y=40.37}}
TB.RECIPE_SOURCE_TARGETS[251440]={}
TB.RECIPE_SOURCE_TARGETS[251440]["Deadwood Gardener - Felwood"]={{m=1448,x=48.42,y=89.84}}
TB.RECIPE_SOURCE_TARGETS[251440]["Deadwood Pathfinder - Felwood"]={{m=1448,x=48.30,y=89.46}}
TB.RECIPE_SOURCE_TARGETS[251440]["Deadwood Warrior - Felwood"]={{m=1448,x=48.39,y=91.40}}
TB.RECIPE_SOURCE_TARGETS[251441]={}
TB.RECIPE_SOURCE_TARGETS[251441]["Blood Elf Reclaimer - Azshara"]={{m=1447,x=56.39,y=28.85}}
TB.RECIPE_SOURCE_TARGETS[251442]={}
TB.RECIPE_SOURCE_TARGETS[251442]["Jadefire Betrayer - Felwood"]={{m=1448,x=42.14,y=18.67}}
TB.RECIPE_SOURCE_TARGETS[251442]["Jadefire Trickster - Felwood"]={{m=1448,x=42.81,y=16.94}}
TB.RECIPE_SOURCE_TARGETS[251443]={}
TB.RECIPE_SOURCE_TARGETS[251443]["Berserk Owlbeast - Winterspring"]={{m=1452,x=64.77,y=20.84}}
TB.RECIPE_SOURCE_TARGETS[251443]["Crazed Owlbeast - Winterspring"]={{m=1452,x=64.39,y=20.67},{m=1452,x=64.99,y=61.09},{m=1452,x=59.41,y=59.79}}
TB.RECIPE_SOURCE_TARGETS[251443]["Moontouched Owlbeast - Winterspring"]={{m=1452,x=64.50,y=21.74},{m=1452,x=64.95,y=60.29},{m=1452,x=59.11,y=59.65}}
TB.RECIPE_SOURCE_TARGETS[251443]["Raging Owlbeast - Winterspring"]={{m=1452,x=56.63,y=32.11}}
TB.RECIPE_SOURCE_TARGETS[251444]={}
TB.RECIPE_SOURCE_TARGETS[251444]["Noxious Plaguebat - Eastern Plaguelands"]={{m=1423,x=52.47,y=49.81}}
TB.RECIPE_SOURCE_TARGETS[251444]["Plaguebat - Eastern Plaguelands"]={{m=1423,x=23.85,y=60.49},{m=1423,x=47.07,y=65.34},{m=1423,x=20.93,y=76.05}}
TB.RECIPE_SOURCE_TARGETS[251444]["Plaguehound - Eastern Plaguelands"]={{m=1423,x=46.12,y=48.31},{m=1423,x=59.53,y=53.87},{m=1423,x=67.15,y=57.52}}
TB.RECIPE_SOURCE_TARGETS[251444]["Plaguehound Runt - Eastern Plaguelands"]={{m=1423,x=15.93,y=61.30},{m=1423,x=38.49,y=63.55},{m=1423,x=5.83,y=45.57}}
TB.RECIPE_SOURCE_TARGETS[251445]={}
TB.RECIPE_SOURCE_TARGETS[251445]["Scarlet Paladin - Western Plaguelands"]={{m=1422,x=44.86,y=16.16}}
TB.RECIPE_SOURCE_TARGETS[251445]["Scarlet Priest - Western Plaguelands"]={{m=1422,x=43.24,y=20.22},{m=1422,x=46.83,y=14.52}}
TB.RECIPE_SOURCE_TARGETS[251445]["Scarlet Sentinel - Western Plaguelands"]={{m=1422,x=44.99,y=16.40}}
TB.RECIPE_SOURCE_TARGETS[251446]={}
TB.RECIPE_SOURCE_TARGETS[251446]["Wormwing Ambusher - Mount Hyjal"]={{m=2482,x=51.47,y=58.18}}
TB.RECIPE_SOURCE_TARGETS[251446]["Wormwing Harpy - Mount Hyjal"]={{m=2482,x=50.52,y=57.89}}
TB.RECIPE_SOURCE_TARGETS[251446]["Wormwing Windwitch - Mount Hyjal"]={{m=2482,x=51.20,y=57.63}}
TB.RECIPE_SOURCE_TARGETS[251446]["Zarrat Wormwing - Mount Hyjal"]={{m=2482,x=51.12,y=57.78}}
TB.RECIPE_SOURCE_TARGETS[251447]={}
TB.RECIPE_SOURCE_TARGETS[251447]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251447]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251448]={}
TB.RECIPE_SOURCE_TARGETS[251448]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251448]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251449]={}
TB.RECIPE_SOURCE_TARGETS[251449]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251449]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251451]={}
TB.RECIPE_SOURCE_TARGETS[251451]["Bloodaxe Veteran - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[251452]={}
TB.RECIPE_SOURCE_TARGETS[251452]["Gordok Brute - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[251453]={}
TB.RECIPE_SOURCE_TARGETS[251453]["Legashi Summoner - Blackmaw Hold"]={{m=1447,x=38.58,y=33.22}}
TB.RECIPE_SOURCE_TARGETS[251453]["Trash Loot - Blackmaw Hold"]={{m=1447,x=38.58,y=33.22}}
TB.RECIPE_SOURCE_TARGETS[251454]={}
TB.RECIPE_SOURCE_TARGETS[251454]["Gogger Rock Keeper - Stonetalon Mountains"]={{m=1442,x=60.57,y=91.43}}
TB.RECIPE_SOURCE_TARGETS[251455]={}
TB.RECIPE_SOURCE_TARGETS[251455]["Dark Strand Enforcer - Ashenvale"]={{m=1440,x=31.62,y=30.68}}
TB.RECIPE_SOURCE_TARGETS[251456]={}
TB.RECIPE_SOURCE_TARGETS[251456]["Bleakheart Hellcaller - Ashenvale"]={{m=1440,x=80.63,y=50.88}}
TB.RECIPE_SOURCE_TARGETS[251457]={}
TB.RECIPE_SOURCE_TARGETS[251457]["Saltstone Crystalhide - Thousand Needles"]={{m=1441,x=83.53,y=65.15},{m=1441,x=78.52,y=89.00},{m=1441,x=72.38,y=77.17}}
TB.RECIPE_SOURCE_TARGETS[251458]={}
TB.RECIPE_SOURCE_TARGETS[251458]["Big, No, MASSIVE Iron Axes - Desolace"]={{m=1443,x=69.83,y=77.92}}
TB.RECIPE_SOURCE_TARGETS[251458]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[251458]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[251459]={}
TB.RECIPE_SOURCE_TARGETS[251459]["Mirefin Coastrunner - Dustwallow Marsh"]={{m=1445,x=57.07,y=16.29}}
TB.RECIPE_SOURCE_TARGETS[251460]={}
TB.RECIPE_SOURCE_TARGETS[251460]["Hamur - Riverglades"]={{m=2548,x=67.24,y=21.75}}
TB.RECIPE_SOURCE_TARGETS[251460]["Martha Wellsworth - Riverglades"]={{m=2548,x=64.25,y=84.09}}
TB.RECIPE_SOURCE_TARGETS[251460]["Step Two: More Rock - Riverglades"]={{m=2548,x=67.24,y=21.75}}
TB.RECIPE_SOURCE_TARGETS[251461]={}
TB.RECIPE_SOURCE_TARGETS[251461]["Stonevault Bonesnapper - Badlands"]={{m=1418,x=50.93,y=67.70}}
TB.RECIPE_SOURCE_TARGETS[251462]={}
TB.RECIPE_SOURCE_TARGETS[251462]["Woodpaw Mongrel - Feralas"]={{m=1444,x=71.25,y=53.77},{m=1444,x=72.81,y=36.32}}
TB.RECIPE_SOURCE_TARGETS[251463]={}
TB.RECIPE_SOURCE_TARGETS[251463]["Lost One Hunter - Swamp of Sorrows"]={{m=1435,x=56.81,y=25.23},{m=1435,x=62.62,y=24.07}}
TB.RECIPE_SOURCE_TARGETS[251464]={}
TB.RECIPE_SOURCE_TARGETS[251464]["Gordunni Brute - Feralas"]={{m=1444,x=76.65,y=33.14},{m=1444,x=60.54,y=57.66}}
TB.RECIPE_SOURCE_TARGETS[251465]={}
TB.RECIPE_SOURCE_TARGETS[251465]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251465]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251466]={}
TB.RECIPE_SOURCE_TARGETS[251466]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251466]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[251467]={}
TB.RECIPE_SOURCE_TARGETS[251467]["Anvilrage Soldier - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[251467]["Trash Loot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[251468]={}
TB.RECIPE_SOURCE_TARGETS[251468]["Back to the Grind - Mount Hyjal"]={{m=2482,x=15.75,y=50.73}}
TB.RECIPE_SOURCE_TARGETS[251468]["Pexmit - Mount Hyjal"]={{m=2482,x=58.77,y=33.99}}
TB.RECIPE_SOURCE_TARGETS[251469]={}
TB.RECIPE_SOURCE_TARGETS[251469]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[251470]={}
TB.RECIPE_SOURCE_TARGETS[251470]["Meilosh - Felwood"]={{m=1448,x=65.69,y=2.81}}
TB.RECIPE_SOURCE_TARGETS[251471]={}
TB.RECIPE_SOURCE_TARGETS[251471]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[251471]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[252761]={}
TB.RECIPE_SOURCE_TARGETS[252761]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252762]={}
TB.RECIPE_SOURCE_TARGETS[252762]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252763]={}
TB.RECIPE_SOURCE_TARGETS[252763]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252764]={}
TB.RECIPE_SOURCE_TARGETS[252764]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252765]={}
TB.RECIPE_SOURCE_TARGETS[252765]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252765]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252766]={}
TB.RECIPE_SOURCE_TARGETS[252766]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252766]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252767]={}
TB.RECIPE_SOURCE_TARGETS[252767]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252767]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252768]={}
TB.RECIPE_SOURCE_TARGETS[252768]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252768]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252769]={}
TB.RECIPE_SOURCE_TARGETS[252769]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252769]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252770]={}
TB.RECIPE_SOURCE_TARGETS[252770]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252770]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252771]={}
TB.RECIPE_SOURCE_TARGETS[252771]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252771]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252771]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252771]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252771]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252772]={}
TB.RECIPE_SOURCE_TARGETS[252772]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252772]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252772]["Taragaman the Hungerer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[252773]={}
TB.RECIPE_SOURCE_TARGETS[252773]["Captain Greenskin - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252773]["Fel Steed - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252773]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252773]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252773]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252774]={}
TB.RECIPE_SOURCE_TARGETS[252774]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252774]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252774]["Oggleflint - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[252774]["Rethilgore - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252775]={}
TB.RECIPE_SOURCE_TARGETS[252775]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252775]["Taragaman the Hungerer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[252776]={}
TB.RECIPE_SOURCE_TARGETS[252776]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252776]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252776]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252776]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252777]={}
TB.RECIPE_SOURCE_TARGETS[252777]["Captain Greenskin - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252777]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252777]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252777]["Oggleflint - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[252777]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252778]={}
TB.RECIPE_SOURCE_TARGETS[252778]["Captain Greenskin - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252778]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252778]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252778]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252778]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252779]={}
TB.RECIPE_SOURCE_TARGETS[252779]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252779]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252779]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252779]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252779]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252779]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252780]={}
TB.RECIPE_SOURCE_TARGETS[252780]["Bazzalan - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[252780]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252780]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252780]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252780]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252780]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252781]={}
TB.RECIPE_SOURCE_TARGETS[252781]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252781]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252781]["Deviate Faerie Dragon - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252781]["Fel Steed - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252781]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252781]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252781]["Oggleflint - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[252781]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252782]={}
TB.RECIPE_SOURCE_TARGETS[252782]["Bazzalan - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[252782]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252782]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252782]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252782]["Lady Anacondra - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252782]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252782]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252782]["Oggleflint - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[252782]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252782]["Taragaman the Hungerer - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[252783]={}
TB.RECIPE_SOURCE_TARGETS[252783]["Bombus Finespindle - Ironforge"]={{m=1455,x=39.62,y=34.49}}
TB.RECIPE_SOURCE_TARGETS[252783]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[252783]["Jillian Tanner - Stormwind City"]={{m=1453,x=71.57,y=62.77}}
TB.RECIPE_SOURCE_TARGETS[252783]["Joseph Moore - Undercity"]={{m=1458,x=70.07,y=58.44}}
TB.RECIPE_SOURCE_TARGETS[252783]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[252783]["Nioma - The Hinterlands"]={{m=1425,x=13.30,y=43.37}}
TB.RECIPE_SOURCE_TARGETS[252783]["Saenorion - Darnassus"]={{m=1457,x=63.69,y=22.28}}
TB.RECIPE_SOURCE_TARGETS[252783]["Tamar - Orgrimmar"]={{m=1454,x=63.05,y=45.53}}
TB.RECIPE_SOURCE_TARGETS[252784]={}
TB.RECIPE_SOURCE_TARGETS[252784]["Bombus Finespindle - Ironforge"]={{m=1455,x=39.62,y=34.49}}
TB.RECIPE_SOURCE_TARGETS[252784]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[252784]["Jillian Tanner - Stormwind City"]={{m=1453,x=71.57,y=62.77}}
TB.RECIPE_SOURCE_TARGETS[252784]["Joseph Moore - Undercity"]={{m=1458,x=70.07,y=58.44}}
TB.RECIPE_SOURCE_TARGETS[252784]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[252784]["Nioma - The Hinterlands"]={{m=1425,x=13.30,y=43.37}}
TB.RECIPE_SOURCE_TARGETS[252784]["Saenorion - Darnassus"]={{m=1457,x=63.69,y=22.28}}
TB.RECIPE_SOURCE_TARGETS[252784]["Tamar - Orgrimmar"]={{m=1454,x=63.05,y=45.53}}
TB.RECIPE_SOURCE_TARGETS[252786]={}
TB.RECIPE_SOURCE_TARGETS[252786]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252786]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252787]={}
TB.RECIPE_SOURCE_TARGETS[252787]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252787]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252788]={}
TB.RECIPE_SOURCE_TARGETS[252788]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252788]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252789]={}
TB.RECIPE_SOURCE_TARGETS[252789]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252789]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252790]={}
TB.RECIPE_SOURCE_TARGETS[252790]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252790]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252791]={}
TB.RECIPE_SOURCE_TARGETS[252791]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252791]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252792]={}
TB.RECIPE_SOURCE_TARGETS[252792]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252792]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252792]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252792]["Skum - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252793]={}
TB.RECIPE_SOURCE_TARGETS[252793]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252793]["Skum - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252793]["Wolf Master Nandos - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252794]={}
TB.RECIPE_SOURCE_TARGETS[252794]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252794]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252794]["Mutanus the Devourer - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252794]["Razorclaw the Butcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252794]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252795]={}
TB.RECIPE_SOURCE_TARGETS[252795]["Baron Silverlaine - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252795]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252795]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252795]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252795]["Skum - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252795]["Wolf Master Nandos - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252796]={}
TB.RECIPE_SOURCE_TARGETS[252796]["Archmage Arugal - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252796]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252796]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252796]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252796]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252797]={}
TB.RECIPE_SOURCE_TARGETS[252797]["Baron Silverlaine - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252797]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252797]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252797]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252798]={}
TB.RECIPE_SOURCE_TARGETS[252798]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252798]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252798]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252798]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252798]["Skum - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252799]={}
TB.RECIPE_SOURCE_TARGETS[252799]["Baron Silverlaine - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252799]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252799]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252799]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252799]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252799]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252799]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252799]["Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252800]={}
TB.RECIPE_SOURCE_TARGETS[252800]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252800]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252800]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252800]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252800]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252801]={}
TB.RECIPE_SOURCE_TARGETS[252801]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252801]["Deathsworn Captain - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252801]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252801]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252801]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252801]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252801]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252801]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252801]["Wolf Master Nandos - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252802]={}
TB.RECIPE_SOURCE_TARGETS[252802]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252802]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252802]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252803]={}
TB.RECIPE_SOURCE_TARGETS[252803]["Archmage Arugal - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252803]["Commander Springvale - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252803]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252803]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[252803]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252803]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252803]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252803]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252803]["Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[252803]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252803]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[252804]={}
TB.RECIPE_SOURCE_TARGETS[252804]["Shadowhorn Stag - Ashenvale"]={{m=1440,x=45.40,y=60.42}}
TB.RECIPE_SOURCE_TARGETS[252805]={}
TB.RECIPE_SOURCE_TARGETS[252805]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252805]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252806]={}
TB.RECIPE_SOURCE_TARGETS[252806]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252806]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252807]={}
TB.RECIPE_SOURCE_TARGETS[252807]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252807]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252808]={}
TB.RECIPE_SOURCE_TARGETS[252808]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252808]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252809]={}
TB.RECIPE_SOURCE_TARGETS[252809]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252809]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252810]={}
TB.RECIPE_SOURCE_TARGETS[252810]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252810]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252811]={}
TB.RECIPE_SOURCE_TARGETS[252811]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[252811]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[252811]["Nioma - The Hinterlands"]={{m=1425,x=13.30,y=43.37}}
TB.RECIPE_SOURCE_TARGETS[252811]["Saenorion - Darnassus"]={{m=1457,x=63.69,y=22.28}}
TB.RECIPE_SOURCE_TARGETS[252812]={}
TB.RECIPE_SOURCE_TARGETS[252812]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[252812]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[252812]["Nioma - The Hinterlands"]={{m=1425,x=13.30,y=43.37}}
TB.RECIPE_SOURCE_TARGETS[252812]["Saenorion - Darnassus"]={{m=1457,x=63.69,y=22.28}}
TB.RECIPE_SOURCE_TARGETS[252814]={}
TB.RECIPE_SOURCE_TARGETS[252814]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252814]["Dextren Ward - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252814]["Hamhock - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252814]["Viscous Fallout - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[252816]={}
TB.RECIPE_SOURCE_TARGETS[252816]["Bloodmage Thalnos - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252816]["Kam Deepfury - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252816]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252817]={}
TB.RECIPE_SOURCE_TARGETS[252817]["Agathelos the Raging - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[252817]["Aggem Thorncurse - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[252817]["Hamhock - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252817]["Houndmaster Loksey - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252817]["Interrogator Vishas - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252817]["Overlord Ramtusk - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[252818]={}
TB.RECIPE_SOURCE_TARGETS[252818]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252818]["Bloodmage Thalnos - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252819]={}
TB.RECIPE_SOURCE_TARGETS[252819]["Bloodmage Thalnos - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252819]["Kam Deepfury - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252819]["Roogug - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[252820]={}
TB.RECIPE_SOURCE_TARGETS[252820]["Aggem Thorncurse - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[252820]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252820]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252820]["Dextren Ward - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252820]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252820]["Old Serra'kis - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252820]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252820]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252821]={}
TB.RECIPE_SOURCE_TARGETS[252821]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252821]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252821]["Dextren Ward - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252821]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252821]["Lorgus Jett - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252821]["Overlord Ramtusk - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[252821]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252821]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252822]={}
TB.RECIPE_SOURCE_TARGETS[252822]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252822]["Bloodmage Thalnos - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252822]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252822]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252822]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252823]={}
TB.RECIPE_SOURCE_TARGETS[252823]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252823]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252823]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252823]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252823]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252824]={}
TB.RECIPE_SOURCE_TARGETS[252824]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252824]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252824]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252824]["Death Speaker Jargba - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[252824]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252824]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252824]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252825]={}
TB.RECIPE_SOURCE_TARGETS[252825]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252825]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252825]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252825]["Kam Deepfury - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[252825]["Old Serra'kis - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252825]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252825]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[252826]={}
TB.RECIPE_SOURCE_TARGETS[252826]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252827]={}
TB.RECIPE_SOURCE_TARGETS[252827]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252828]={}
TB.RECIPE_SOURCE_TARGETS[252828]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252829]={}
TB.RECIPE_SOURCE_TARGETS[252829]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252830]={}
TB.RECIPE_SOURCE_TARGETS[252830]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252831]={}
TB.RECIPE_SOURCE_TARGETS[252831]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252832]={}
TB.RECIPE_SOURCE_TARGETS[252832]["Granny Finespindle - Ironforge"]={{m=1455,x=39.21,y=33.59}}
TB.RECIPE_SOURCE_TARGETS[252833]={}
TB.RECIPE_SOURCE_TARGETS[252833]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[252833]["Leather Technique - Desolace"]={{m=1443,x=34.46,y=86.93}}
TB.RECIPE_SOURCE_TARGETS[252833]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[252834]={}
TB.RECIPE_SOURCE_TARGETS[252834]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252834]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252836]={}
TB.RECIPE_SOURCE_TARGETS[252836]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252836]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252837]={}
TB.RECIPE_SOURCE_TARGETS[252837]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252837]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252838]={}
TB.RECIPE_SOURCE_TARGETS[252838]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252838]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252839]={}
TB.RECIPE_SOURCE_TARGETS[252839]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252839]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252840]={}
TB.RECIPE_SOURCE_TARGETS[252840]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252840]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252841]={}
TB.RECIPE_SOURCE_TARGETS[252841]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252841]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252842]={}
TB.RECIPE_SOURCE_TARGETS[252842]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252842]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252843]={}
TB.RECIPE_SOURCE_TARGETS[252843]["Amnennar the Coldbringer - Razorfen Downs"]={{m=1413,x=50.91,y=92.88}}
TB.RECIPE_SOURCE_TARGETS[252843]["Herod - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252843]["Revelosh - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[252844]={}
TB.RECIPE_SOURCE_TARGETS[252844]["Grimlok - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[252844]["Revelosh - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[252845]={}
TB.RECIPE_SOURCE_TARGETS[252845]["Arcanist Doan - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252845]["High Inquisitor Fairbanks - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252846]={}
TB.RECIPE_SOURCE_TARGETS[252846]["Tuten'kash - Razorfen Downs"]={{m=1413,x=50.91,y=92.88}}
TB.RECIPE_SOURCE_TARGETS[252847]={}
TB.RECIPE_SOURCE_TARGETS[252847]["Arcanist Doan - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252847]["Nekrum Gutchewer - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252848]={}
TB.RECIPE_SOURCE_TARGETS[252848]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252848]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252849]={}
TB.RECIPE_SOURCE_TARGETS[252849]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252849]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252850]={}
TB.RECIPE_SOURCE_TARGETS[252850]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252850]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252851]={}
TB.RECIPE_SOURCE_TARGETS[252851]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252851]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252852]={}
TB.RECIPE_SOURCE_TARGETS[252852]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252852]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252853]={}
TB.RECIPE_SOURCE_TARGETS[252853]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252853]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252854]={}
TB.RECIPE_SOURCE_TARGETS[252854]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252854]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252855]={}
TB.RECIPE_SOURCE_TARGETS[252855]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252855]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252856]={}
TB.RECIPE_SOURCE_TARGETS[252856]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252856]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252857]={}
TB.RECIPE_SOURCE_TARGETS[252857]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252857]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252858]={}
TB.RECIPE_SOURCE_TARGETS[252858]["Highborne Apparition - Azshara"]={{m=1447,x=16.57,y=69.40}}
TB.RECIPE_SOURCE_TARGETS[252859]={}
TB.RECIPE_SOURCE_TARGETS[252859]["Dark Iron Taskmaster - Searing Gorge"]={{m=1427,x=43.12,y=40.37}}
TB.RECIPE_SOURCE_TARGETS[252860]={}
TB.RECIPE_SOURCE_TARGETS[252860]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252860]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252861]={}
TB.RECIPE_SOURCE_TARGETS[252861]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252861]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252862]={}
TB.RECIPE_SOURCE_TARGETS[252862]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252862]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252863]={}
TB.RECIPE_SOURCE_TARGETS[252863]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252863]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252864]={}
TB.RECIPE_SOURCE_TARGETS[252864]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252864]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252865]={}
TB.RECIPE_SOURCE_TARGETS[252865]["Deadwood Shaman - Felwood"]={{m=1448,x=62.33,y=9.25}}
TB.RECIPE_SOURCE_TARGETS[252866]={}
TB.RECIPE_SOURCE_TARGETS[252866]["Deadwood Warrior - Felwood"]={{m=1448,x=48.39,y=91.40}}
TB.RECIPE_SOURCE_TARGETS[252867]={}
TB.RECIPE_SOURCE_TARGETS[252867]["Witch Doctor Zum'rah - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252868]={}
TB.RECIPE_SOURCE_TARGETS[252868]["Morphaz - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[252869]={}
TB.RECIPE_SOURCE_TARGETS[252869]["Archaedas - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[252869]["Hurley Blackbreath - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[252869]["Theka the Martyr - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252870]={}
TB.RECIPE_SOURCE_TARGETS[252870]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252870]["Phalanx - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[252870]["Princess Theradras - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[252871]={}
TB.RECIPE_SOURCE_TARGETS[252871]["Avatar of Hakkar - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[252871]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252871]["Rotgrip - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[252872]={}
TB.RECIPE_SOURCE_TARGETS[252872]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252872]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252873]={}
TB.RECIPE_SOURCE_TARGETS[252873]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252873]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252874]={}
TB.RECIPE_SOURCE_TARGETS[252874]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252874]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252875]={}
TB.RECIPE_SOURCE_TARGETS[252875]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252875]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252876]={}
TB.RECIPE_SOURCE_TARGETS[252876]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252876]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252877]={}
TB.RECIPE_SOURCE_TARGETS[252877]["Leather for Inclement Weather - Mount Hyjal"]={{m=2482,x=13.82,y=54.75}}
TB.RECIPE_SOURCE_TARGETS[252877]["Pexmit - Mount Hyjal"]={{m=2482,x=58.77,y=33.99}}
TB.RECIPE_SOURCE_TARGETS[252878]={}
TB.RECIPE_SOURCE_TARGETS[252878]["Primal Ooze - Un'Goro Crater"]={{m=1449,x=51.39,y=66.60},{m=1449,x=58.22,y=45.48}}
TB.RECIPE_SOURCE_TARGETS[252879]={}
TB.RECIPE_SOURCE_TARGETS[252879]["Entropic Beast - Felwood"]={{m=1448,x=42.46,y=41.17}}
TB.RECIPE_SOURCE_TARGETS[252880]={}
TB.RECIPE_SOURCE_TARGETS[252880]["Carrion Vulture - Western Plaguelands"]={{m=1422,x=29.89,y=54.68},{m=1422,x=32.26,y=62.39}}
TB.RECIPE_SOURCE_TARGETS[252881]={}
TB.RECIPE_SOURCE_TARGETS[252881]["Scarlet Hunter - Western Plaguelands"]={{m=1422,x=51.70,y=44.03},{m=1422,x=40.73,y=52.62}}
TB.RECIPE_SOURCE_TARGETS[252882]={}
TB.RECIPE_SOURCE_TARGETS[252882]["Scorching Elemental - Un'Goro Crater"]={{m=1449,x=52.73,y=45.72},{m=1449,x=47.35,y=53.23}}
TB.RECIPE_SOURCE_TARGETS[252883]={}
TB.RECIPE_SOURCE_TARGETS[252883]["Leather Technique - Desolace"]={{m=1443,x=34.46,y=86.93}}
TB.RECIPE_SOURCE_TARGETS[252883]["Shadowsworn Thug - Blasted Lands"]={{m=1419,x=65.15,y=34.04}}
TB.RECIPE_SOURCE_TARGETS[252884]={}
TB.RECIPE_SOURCE_TARGETS[252884]["Scourge Soldier - Eastern Plaguelands"]={{m=1423,x=29.38,y=27.26},{m=1423,x=14.28,y=25.26}}
TB.RECIPE_SOURCE_TARGETS[252885]={}
TB.RECIPE_SOURCE_TARGETS[252885]["Putrid Gargoyle - Eastern Plaguelands"]={{m=1423,x=39.82,y=59.85},{m=1423,x=15.61,y=57.82},{m=1423,x=35.97,y=18.93}}
TB.RECIPE_SOURCE_TARGETS[252886]={}
TB.RECIPE_SOURCE_TARGETS[252886]["Spitelash Battlemaster - Azshara"]={{m=1447,x=70.54,y=87.54}}
TB.RECIPE_SOURCE_TARGETS[252887]={}
TB.RECIPE_SOURCE_TARGETS[252887]["Flamekin Sprite - Burning Steppes"]={{m=1428,x=78.46,y=50.43},{m=1428,x=78.57,y=74.90}}
TB.RECIPE_SOURCE_TARGETS[252888]={}
TB.RECIPE_SOURCE_TARGETS[252888]["Blackrock Soldier - Burning Steppes"]={{m=1428,x=45.02,y=56.80}}
TB.RECIPE_SOURCE_TARGETS[252889]={}
TB.RECIPE_SOURCE_TARGETS[252889]["Sky Shadow - Deadwind Pass"]={{m=1430,x=37.91,y=41.29},{m=1430,x=48.10,y=50.85}}
TB.RECIPE_SOURCE_TARGETS[252890]={}
TB.RECIPE_SOURCE_TARGETS[252890]["Winterfall Den Watcher - Winterspring"]={{m=1452,x=66.97,y=34.49},{m=1452,x=30.34,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[252891]={}
TB.RECIPE_SOURCE_TARGETS[252891]["Warpwood Treant - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[252892]={}
TB.RECIPE_SOURCE_TARGETS[252892]["Gordok Ogre-Mage - Feralas"]={{m=1444,x=61.67,y=38.07}}
TB.RECIPE_SOURCE_TARGETS[252893]={}
TB.RECIPE_SOURCE_TARGETS[252893]["Blackmaw Druid - Blackmaw Hold"]={{m=1447,x=38.58,y=33.22}}
TB.RECIPE_SOURCE_TARGETS[252893]["Trash Loot - Blackmaw Hold"]={{m=1447,x=38.58,y=33.22}}
TB.RECIPE_SOURCE_TARGETS[252894]={}
TB.RECIPE_SOURCE_TARGETS[252894]["Eldreth Seether - Dire Maul"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[252895]={}
TB.RECIPE_SOURCE_TARGETS[252895]["Firebrand Invoker - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[252896]={}
TB.RECIPE_SOURCE_TARGETS[252896]["Arcanist Doan - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252896]["Glutton - Razorfen Downs"]={{m=1413,x=50.91,y=92.88}}
TB.RECIPE_SOURCE_TARGETS[252896]["High Inquisitor Whitemane - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252898]={}
TB.RECIPE_SOURCE_TARGETS[252898]["High Inquisitor Fairbanks - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[252898]["Ragglesnout - Razorfen Downs"]={{m=1413,x=50.91,y=92.88}}
TB.RECIPE_SOURCE_TARGETS[252900]={}
TB.RECIPE_SOURCE_TARGETS[252900]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252900]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252901]={}
TB.RECIPE_SOURCE_TARGETS[252901]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252901]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252902]={}
TB.RECIPE_SOURCE_TARGETS[252902]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252902]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252903]={}
TB.RECIPE_SOURCE_TARGETS[252903]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252903]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252904]={}
TB.RECIPE_SOURCE_TARGETS[252904]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252904]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252905]={}
TB.RECIPE_SOURCE_TARGETS[252905]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252905]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252906]={}
TB.RECIPE_SOURCE_TARGETS[252906]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252906]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252907]={}
TB.RECIPE_SOURCE_TARGETS[252907]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252907]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252908]={}
TB.RECIPE_SOURCE_TARGETS[252908]["Dunemaul Ogre - Tanaris"]={{m=1446,x=40.54,y=73.40},{m=1446,x=40.55,y=52.35}}
TB.RECIPE_SOURCE_TARGETS[252909]={}
TB.RECIPE_SOURCE_TARGETS[252909]["Rage Scar Yeti - Feralas"]={{m=1444,x=53.28,y=31.85}}
TB.RECIPE_SOURCE_TARGETS[252910]={}
TB.RECIPE_SOURCE_TARGETS[252910]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252910]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252911]={}
TB.RECIPE_SOURCE_TARGETS[252911]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252911]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252912]={}
TB.RECIPE_SOURCE_TARGETS[252912]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252912]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252913]={}
TB.RECIPE_SOURCE_TARGETS[252913]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252913]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252914]={}
TB.RECIPE_SOURCE_TARGETS[252914]["Ravasaur - Un'Goro Crater"]={{m=1449,x=62.59,y=71.99}}
TB.RECIPE_SOURCE_TARGETS[252915]={}
TB.RECIPE_SOURCE_TARGETS[252915]["Incendosaur - Searing Gorge"]={{m=1427,x=48.46,y=26.48}}
TB.RECIPE_SOURCE_TARGETS[252916]={}
TB.RECIPE_SOURCE_TARGETS[252916]["Groddoc Thunderer - Feralas"]={{m=1444,x=43.93,y=23.77}}
TB.RECIPE_SOURCE_TARGETS[252917]={}
TB.RECIPE_SOURCE_TARGETS[252917]["Swamp Talker - Swamp of Sorrows"]={{m=1435,x=64.40,y=82.40}}
TB.RECIPE_SOURCE_TARGETS[252918]={}
TB.RECIPE_SOURCE_TARGETS[252918]["Pyromancer Loregrain - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[252919]={}
TB.RECIPE_SOURCE_TARGETS[252919]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252919]["Gahz'rilla - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252919]["High Interrogator Gerstahn - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[252919]["Lord Vyletongue - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[252919]["Nekrum Gutchewer - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252920]={}
TB.RECIPE_SOURCE_TARGETS[252920]["Antu'sul - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252920]["Morphaz - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[252920]["Noxxion - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[252921]={}
TB.RECIPE_SOURCE_TARGETS[252921]["Archaedas - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[252921]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[252921]["Lord Roccor - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[252921]["Ribbly Screwspigot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[252922]={}
TB.RECIPE_SOURCE_TARGETS[252922]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252922]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252923]={}
TB.RECIPE_SOURCE_TARGETS[252923]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252923]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252924]={}
TB.RECIPE_SOURCE_TARGETS[252924]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252924]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252925]={}
TB.RECIPE_SOURCE_TARGETS[252925]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252925]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252926]={}
TB.RECIPE_SOURCE_TARGETS[252926]["Jaedenar Adept - Felwood"]={{m=1448,x=37.66,y=61.23}}
TB.RECIPE_SOURCE_TARGETS[252927]={}
TB.RECIPE_SOURCE_TARGETS[252927]["Tar Creeper - Un'Goro Crater"]={{m=1449,x=48.57,y=33.12},{m=1449,x=59.91,y=30.32},{m=1449,x=63.47,y=23.61}}
TB.RECIPE_SOURCE_TARGETS[252928]={}
TB.RECIPE_SOURCE_TARGETS[252928]["Shadowsworn Cultist - Blasted Lands"]={{m=1419,x=66.02,y=31.69},{m=1419,x=63.24,y=44.49}}
TB.RECIPE_SOURCE_TARGETS[252929]={}
TB.RECIPE_SOURCE_TARGETS[252929]["Blood Elf Surveyor - Azshara"]={{m=1447,x=56.71,y=28.05}}
TB.RECIPE_SOURCE_TARGETS[252930]={}
TB.RECIPE_SOURCE_TARGETS[252930]["Skeletal Sorcerer - Western Plaguelands"]={{m=1422,x=37.36,y=56.33},{m=1422,x=54.23,y=79.87}}
TB.RECIPE_SOURCE_TARGETS[252931]={}
TB.RECIPE_SOURCE_TARGETS[252931]["Shadowsworn Adept - Blasted Lands"]={{m=1419,x=64.08,y=35.24}}
TB.RECIPE_SOURCE_TARGETS[252932]={}
TB.RECIPE_SOURCE_TARGETS[252932]["Spitelash Siren - Azshara"]={{m=1447,x=44.37,y=53.93}}
TB.RECIPE_SOURCE_TARGETS[252933]={}
TB.RECIPE_SOURCE_TARGETS[252933]["Leather for Inclement Weather - Mount Hyjal"]={{m=2482,x=13.82,y=54.75}}
TB.RECIPE_SOURCE_TARGETS[252933]["Pexmit - Mount Hyjal"]={{m=2482,x=58.77,y=33.99}}
TB.RECIPE_SOURCE_TARGETS[252934]={}
TB.RECIPE_SOURCE_TARGETS[252934]["Unliving Mossflayer - Eastern Plaguelands"]={{m=1423,x=23.20,y=73.10}}
TB.RECIPE_SOURCE_TARGETS[252935]={}
TB.RECIPE_SOURCE_TARGETS[252935]["Plaguehound - Eastern Plaguelands"]={{m=1423,x=46.12,y=48.31},{m=1423,x=59.53,y=53.87},{m=1423,x=67.15,y=57.52}}
TB.RECIPE_SOURCE_TARGETS[252936]={}
TB.RECIPE_SOURCE_TARGETS[252936]["Deadwind Ogre Mage - Deadwind Pass"]={{m=1430,x=52.41,y=57.04},{m=1430,x=59.53,y=73.06},{m=1430,x=58.31,y=60.15}}
TB.RECIPE_SOURCE_TARGETS[252937]={}
TB.RECIPE_SOURCE_TARGETS[252937]["Crimson Battle Mage - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[252937]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[252939]={}
TB.RECIPE_SOURCE_TARGETS[252939]["Blackhand Assassin - Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[252939]["Trash Loot - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[252940]={}
TB.RECIPE_SOURCE_TARGETS[252940]["Spectral Researcher - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[252940]["Trash Loot - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[252941]={}
TB.RECIPE_SOURCE_TARGETS[252941]["Daniel Stitchsong - Redridge Mountains"]={{m=1433,x=10.05,y=72.64}}
TB.RECIPE_SOURCE_TARGETS[252941]["Pawani - The Barrens"]={{m=1413,x=49.60,y=29.66}}
TB.RECIPE_SOURCE_TARGETS[252942]={}
TB.RECIPE_SOURCE_TARGETS[252942]["Jangdor Swiftstrider - Feralas"]={{m=1444,x=74.43,y=42.91}}
TB.RECIPE_SOURCE_TARGETS[252942]["Nioma - The Hinterlands"]={{m=1425,x=13.30,y=43.37}}
TB.RECIPE_SOURCE_TARGETS[253665]={}
TB.RECIPE_SOURCE_TARGETS[253665]["Alexandra Bolero - Stormwind City"]={{m=1453,x=53.14,y=81.76}}
TB.RECIPE_SOURCE_TARGETS[253665]["Angela Ward - Undercity"]={{m=1458,x=70.51,y=29.74}}
TB.RECIPE_SOURCE_TARGETS[253665]["Antonio Bolero - Stormwind City"]={{m=1453,x=53.49,y=81.86}}
TB.RECIPE_SOURCE_TARGETS[253665]["Basket of Textile Supplies - Redridge Mountains"]={{m=1433,x=10.08,y=73.00}}
TB.RECIPE_SOURCE_TARGETS[253665]["Basket of Textile Supplies - The Barrens"]={{m=1413,x=49.60,y=29.59}}
TB.RECIPE_SOURCE_TARGETS[253665]["Boramu - Thunder Bluff"]={{m=1456,x=44.09,y=44.94}}
TB.RECIPE_SOURCE_TARGETS[253665]["Borya - Orgrimmar"]={{m=1454,x=63.08,y=51.45}}
TB.RECIPE_SOURCE_TARGETS[253665]["Brienna Starglow - Feralas"]={{m=1444,x=88.96,y=45.95}}
TB.RECIPE_SOURCE_TARGETS[253665]["Captured Servant of Azora - Redridge Mountains"]={{m=1433,x=69.37,y=79.51}}
TB.RECIPE_SOURCE_TARGETS[253665]["Cowardly Crosby - Stranglethorn Vale"]={{m=1434,x=27.00,y=82.48}}
TB.RECIPE_SOURCE_TARGETS[253665]["Dani'ill - Darnassus"]={{m=1457,x=63.90,y=21.32}}
TB.RECIPE_SOURCE_TARGETS[253665]["Danielle Zipstitch - Duskwood"]={{m=1431,x=75.87,y=45.56}}
TB.RECIPE_SOURCE_TARGETS[253665]["Darah - Orgrimmar"]={{m=1454,x=63.55,y=50.53}}
TB.RECIPE_SOURCE_TARGETS[253665]["Darnall - Moonglade"]={{m=1450,x=51.47,y=33.25}}
TB.RECIPE_SOURCE_TARGETS[253665]["Dominique Stefano - Alterac Mountains"]={{m=1416,x=17.61,y=60.20}}
TB.RECIPE_SOURCE_TARGETS[253665]["Ellie Stonebrow - Ironforge"]={{m=1455,x=43.54,y=27.88}}
TB.RECIPE_SOURCE_TARGETS[253665]["Elynna - Darnassus"]={{m=1457,x=64.58,y=21.58}}
TB.RECIPE_SOURCE_TARGETS[253665]["Franklin Hamar - Redridge Mountains"]={{m=1433,x=22.09,y=45.54}}
TB.RECIPE_SOURCE_TARGETS[253665]["Ghok'kah - Dustwallow Marsh"]={{m=1445,x=35.15,y=30.83}}
TB.RECIPE_SOURCE_TARGETS[253665]["Jennabink Powerseam - Wetlands"]={{m=1437,x=8.12,y=55.84}}
TB.RECIPE_SOURCE_TARGETS[253665]["Jun'ha - Arathi Highlands"]={{m=1417,x=72.69,y=36.45}}
TB.RECIPE_SOURCE_TARGETS[253665]["Lohgan Eva - Duskwood"]={{m=1431,x=75.71,y=44.56}}
TB.RECIPE_SOURCE_TARGETS[253665]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[253665]["Mallen Swain - Hillsbrad Foothills"]={{m=1424,x=61.90,y=20.98}}
TB.RECIPE_SOURCE_TARGETS[253665]["Millie Gregorian - Undercity"]={{m=1458,x=70.59,y=30.14}}
TB.RECIPE_SOURCE_TARGETS[253665]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_SOURCE_TARGETS[253665]["Outfitter Eric - Ironforge"]={{m=1455,x=43.37,y=29.31}}
TB.RECIPE_SOURCE_TARGETS[253665]["Poranna Snowbraid - Ironforge"]={{m=1455,x=42.94,y=28.31}}
TB.RECIPE_SOURCE_TARGETS[253665]["Rann Flamespinner - Loch Modan"]={{m=1432,x=35.95,y=45.87}}
TB.RECIPE_SOURCE_TARGETS[253665]["Sheri Zipstitch - Duskwood"]={{m=1431,x=75.68,y=45.57}}
TB.RECIPE_SOURCE_TARGETS[253665]["Stitch Pinwizzle - Riverglades"]={{m=2548,x=77.29,y=51.41}}
TB.RECIPE_SOURCE_TARGETS[253665]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_SOURCE_TARGETS[253665]["Valdaron - Darkshore"]={{m=1439,x=38.15,y=40.60}}
TB.RECIPE_SOURCE_TARGETS[253665]["Vizzklick - Tanaris"]={{m=1446,x=51.01,y=27.36}}
TB.RECIPE_SOURCE_TARGETS[253665]["Wrahk - The Barrens"]={{m=1413,x=52.25,y=31.69}}
TB.RECIPE_SOURCE_TARGETS[253665]["Xizk Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.71,y=76.89}}
TB.RECIPE_SOURCE_TARGETS[253665]["Yonada - The Barrens"]={{m=1413,x=45.01,y=59.33}}
TB.RECIPE_SOURCE_TARGETS[253668]={}
TB.RECIPE_SOURCE_TARGETS[253668]["Alexandra Bolero - Stormwind City"]={{m=1453,x=53.14,y=81.76}}
TB.RECIPE_SOURCE_TARGETS[253668]["Angela Ward - Undercity"]={{m=1458,x=70.51,y=29.74}}
TB.RECIPE_SOURCE_TARGETS[253668]["Antonio Bolero - Stormwind City"]={{m=1453,x=53.49,y=81.86}}
TB.RECIPE_SOURCE_TARGETS[253668]["Basket of Textile Supplies - Redridge Mountains"]={{m=1433,x=10.08,y=73.00}}
TB.RECIPE_SOURCE_TARGETS[253668]["Basket of Textile Supplies - The Barrens"]={{m=1413,x=49.60,y=29.59}}
TB.RECIPE_SOURCE_TARGETS[253668]["Boramu - Thunder Bluff"]={{m=1456,x=44.09,y=44.94}}
TB.RECIPE_SOURCE_TARGETS[253668]["Borya - Orgrimmar"]={{m=1454,x=63.08,y=51.45}}
TB.RECIPE_SOURCE_TARGETS[253668]["Brienna Starglow - Feralas"]={{m=1444,x=88.96,y=45.95}}
TB.RECIPE_SOURCE_TARGETS[253668]["Captured Servant of Azora - Redridge Mountains"]={{m=1433,x=69.37,y=79.51}}
TB.RECIPE_SOURCE_TARGETS[253668]["Cowardly Crosby - Stranglethorn Vale"]={{m=1434,x=27.00,y=82.48}}
TB.RECIPE_SOURCE_TARGETS[253668]["Dani'ill - Darnassus"]={{m=1457,x=63.90,y=21.32}}
TB.RECIPE_SOURCE_TARGETS[253668]["Danielle Zipstitch - Duskwood"]={{m=1431,x=75.87,y=45.56}}
TB.RECIPE_SOURCE_TARGETS[253668]["Darah - Orgrimmar"]={{m=1454,x=63.55,y=50.53}}
TB.RECIPE_SOURCE_TARGETS[253668]["Darnall - Moonglade"]={{m=1450,x=51.47,y=33.25}}
TB.RECIPE_SOURCE_TARGETS[253668]["Dominique Stefano - Alterac Mountains"]={{m=1416,x=17.61,y=60.20}}
TB.RECIPE_SOURCE_TARGETS[253668]["Ellie Stonebrow - Ironforge"]={{m=1455,x=43.54,y=27.88}}
TB.RECIPE_SOURCE_TARGETS[253668]["Elynna - Darnassus"]={{m=1457,x=64.58,y=21.58}}
TB.RECIPE_SOURCE_TARGETS[253668]["Franklin Hamar - Redridge Mountains"]={{m=1433,x=22.09,y=45.54}}
TB.RECIPE_SOURCE_TARGETS[253668]["Ghok'kah - Dustwallow Marsh"]={{m=1445,x=35.15,y=30.83}}
TB.RECIPE_SOURCE_TARGETS[253668]["Jennabink Powerseam - Wetlands"]={{m=1437,x=8.12,y=55.84}}
TB.RECIPE_SOURCE_TARGETS[253668]["Jun'ha - Arathi Highlands"]={{m=1417,x=72.69,y=36.45}}
TB.RECIPE_SOURCE_TARGETS[253668]["Lohgan Eva - Duskwood"]={{m=1431,x=75.71,y=44.56}}
TB.RECIPE_SOURCE_TARGETS[253668]["Mahu - Thunder Bluff"]={{m=1456,x=43.80,y=45.12}}
TB.RECIPE_SOURCE_TARGETS[253668]["Mallen Swain - Hillsbrad Foothills"]={{m=1424,x=61.90,y=20.98}}
TB.RECIPE_SOURCE_TARGETS[253668]["Millie Gregorian - Undercity"]={{m=1458,x=70.59,y=30.14}}
TB.RECIPE_SOURCE_TARGETS[253668]["Othesia Evengale - Zephras Isle"]={{m=2521,x=64.41,y=81.17}}
TB.RECIPE_SOURCE_TARGETS[253668]["Outfitter Eric - Ironforge"]={{m=1455,x=43.37,y=29.31}}
TB.RECIPE_SOURCE_TARGETS[253668]["Poranna Snowbraid - Ironforge"]={{m=1455,x=42.94,y=28.31}}
TB.RECIPE_SOURCE_TARGETS[253668]["Rann Flamespinner - Loch Modan"]={{m=1432,x=35.95,y=45.87}}
TB.RECIPE_SOURCE_TARGETS[253668]["Sheri Zipstitch - Duskwood"]={{m=1431,x=75.68,y=45.57}}
TB.RECIPE_SOURCE_TARGETS[253668]["Stitch Pinwizzle - Riverglades"]={{m=2548,x=77.29,y=51.41}}
TB.RECIPE_SOURCE_TARGETS[253668]["Taleen Shimmerthread - Zephras Isle"]={{m=2521,x=44.88,y=44.18}}
TB.RECIPE_SOURCE_TARGETS[253668]["Valdaron - Darkshore"]={{m=1439,x=38.15,y=40.60}}
TB.RECIPE_SOURCE_TARGETS[253668]["Vizzklick - Tanaris"]={{m=1446,x=51.01,y=27.36}}
TB.RECIPE_SOURCE_TARGETS[253668]["Wrahk - The Barrens"]={{m=1413,x=52.25,y=31.69}}
TB.RECIPE_SOURCE_TARGETS[253668]["Xizk Goodstitch - Stranglethorn Vale"]={{m=1434,x=28.71,y=76.89}}
TB.RECIPE_SOURCE_TARGETS[253668]["Yonada - The Barrens"]={{m=1413,x=45.01,y=59.33}}
TB.RECIPE_SOURCE_TARGETS[253890]={}
TB.RECIPE_SOURCE_TARGETS[253890]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253890]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253892]={}
TB.RECIPE_SOURCE_TARGETS[253892]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253892]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253894]={}
TB.RECIPE_SOURCE_TARGETS[253894]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253894]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253896]={}
TB.RECIPE_SOURCE_TARGETS[253896]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253896]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253898]={}
TB.RECIPE_SOURCE_TARGETS[253898]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253898]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253900]={}
TB.RECIPE_SOURCE_TARGETS[253900]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253900]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253902]={}
TB.RECIPE_SOURCE_TARGETS[253902]["Captain Greenskin - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253902]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253902]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253902]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253902]["Lady Anacondra - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253902]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253902]["Rethilgore - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253902]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253902]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253904]={}
TB.RECIPE_SOURCE_TARGETS[253904]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253904]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253904]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253904]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253906]={}
TB.RECIPE_SOURCE_TARGETS[253906]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253906]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253906]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253906]["Jergosh the Invoker - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[253906]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253906]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253906]["Rhahk'Zor - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253906]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253908]={}
TB.RECIPE_SOURCE_TARGETS[253908]["Bazzalan - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[253908]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253908]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253908]["Lord Cobrahn - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253908]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253910]={}
TB.RECIPE_SOURCE_TARGETS[253910]["Bazzalan - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[253910]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253910]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253910]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253910]["Lady Anacondra - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253910]["Mr. Smite - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253910]["Rethilgore - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253910]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253912]={}
TB.RECIPE_SOURCE_TARGETS[253912]["Bazzalan - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[253912]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253912]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253912]["Kresh - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253912]["Oggleflint - Ragefire Chasm"]={{m=1454,x=52.96,y=48.87}}
TB.RECIPE_SOURCE_TARGETS[253912]["Rethilgore - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253914]={}
TB.RECIPE_SOURCE_TARGETS[253914]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253914]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253916]={}
TB.RECIPE_SOURCE_TARGETS[253916]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253916]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253918]={}
TB.RECIPE_SOURCE_TARGETS[253918]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253918]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253920]={}
TB.RECIPE_SOURCE_TARGETS[253920]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253920]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253922]={}
TB.RECIPE_SOURCE_TARGETS[253922]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253922]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253924]={}
TB.RECIPE_SOURCE_TARGETS[253924]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253924]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253926]={}
TB.RECIPE_SOURCE_TARGETS[253926]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253926]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253928]={}
TB.RECIPE_SOURCE_TARGETS[253928]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253928]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253930]={}
TB.RECIPE_SOURCE_TARGETS[253930]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253930]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253932]={}
TB.RECIPE_SOURCE_TARGETS[253932]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253932]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253934]={}
TB.RECIPE_SOURCE_TARGETS[253934]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253934]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253936]={}
TB.RECIPE_SOURCE_TARGETS[253936]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253936]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253938]={}
TB.RECIPE_SOURCE_TARGETS[253938]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253938]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253938]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253938]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253938]["Mutanus the Devourer - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253938]["Odo the Blindwatcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253938]["Razorclaw the Butcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253938]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[253938]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253940]={}
TB.RECIPE_SOURCE_TARGETS[253940]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253940]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253940]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253940]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253940]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253940]["Mutanus the Devourer - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253940]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[253942]={}
TB.RECIPE_SOURCE_TARGETS[253942]["Baron Silverlaine - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253942]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253942]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253942]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253942]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253942]["Targorr the Dread - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[253942]["Verdan the Everliving - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253942]["Wolf Master Nandos - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253944]={}
TB.RECIPE_SOURCE_TARGETS[253944]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253944]["Lady Sarevess - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253944]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253944]["Razorclaw the Butcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253944]["Wolf Master Nandos - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253946]={}
TB.RECIPE_SOURCE_TARGETS[253946]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253946]["Fenrus the Devourer - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253946]["Ghamoo-ra - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253946]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253946]["Odo the Blindwatcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253948]={}
TB.RECIPE_SOURCE_TARGETS[253948]["Edwin VanCleef - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[253948]["Fel Steed / Shadow Charger - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[253948]["Lord Pythas - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[253950]={}
TB.RECIPE_SOURCE_TARGETS[253950]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253950]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253952]={}
TB.RECIPE_SOURCE_TARGETS[253952]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253952]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253954]={}
TB.RECIPE_SOURCE_TARGETS[253954]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253954]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253956]={}
TB.RECIPE_SOURCE_TARGETS[253956]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253956]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253958]={}
TB.RECIPE_SOURCE_TARGETS[253958]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253958]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253960]={}
TB.RECIPE_SOURCE_TARGETS[253960]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253960]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253962]={}
TB.RECIPE_SOURCE_TARGETS[253962]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253962]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253964]={}
TB.RECIPE_SOURCE_TARGETS[253964]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253964]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253966]={}
TB.RECIPE_SOURCE_TARGETS[253966]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253966]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253968]={}
TB.RECIPE_SOURCE_TARGETS[253968]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253968]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253970]={}
TB.RECIPE_SOURCE_TARGETS[253970]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253970]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253972]={}
TB.RECIPE_SOURCE_TARGETS[253972]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253972]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253974]={}
TB.RECIPE_SOURCE_TARGETS[253974]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[253974]["I Need a Tailor - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[253974]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[253976]={}
TB.RECIPE_SOURCE_TARGETS[253976]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253976]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[253976]["Bloodmage Thalnos - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[253976]["Electrocutioner 6000 - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[253976]["Houndmaster Loksey - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[253978]={}
TB.RECIPE_SOURCE_TARGETS[253978]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253978]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[253978]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253978]["Grubbis - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[253978]["Lorgus Jett - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253978]["Old Serra'kis - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253980]={}
TB.RECIPE_SOURCE_TARGETS[253980]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253980]["Charlga Razorflank - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[253980]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253980]["Hamhock - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[253980]["Kam Deepfury - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[253980]["Old Serra'kis - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253982]={}
TB.RECIPE_SOURCE_TARGETS[253982]["Houndmaster Loksey - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[253982]["Lorgus Jett - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253982]["Old Serra'kis - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253982]["Roogug - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[253982]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253982]["Viscous Fallout - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[253984]={}
TB.RECIPE_SOURCE_TARGETS[253984]["Aggem Thorncurse - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[253984]["Aku'mai - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253984]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253984]["Interrogator Vishas - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[253984]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253986]={}
TB.RECIPE_SOURCE_TARGETS[253986]["Bazil Thredd - The Stockade"]={{m=1453,x=52.41,y=70.01}}
TB.RECIPE_SOURCE_TARGETS[253986]["Lorgus Jett - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253986]["Overlord Ramtusk - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[253986]["Twilight Lord Kelris - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[253988]={}
TB.RECIPE_SOURCE_TARGETS[253988]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253988]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253990]={}
TB.RECIPE_SOURCE_TARGETS[253990]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253990]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253992]={}
TB.RECIPE_SOURCE_TARGETS[253992]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253992]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253994]={}
TB.RECIPE_SOURCE_TARGETS[253994]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253994]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253996]={}
TB.RECIPE_SOURCE_TARGETS[253996]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253996]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[253998]={}
TB.RECIPE_SOURCE_TARGETS[253998]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[253998]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254000]={}
TB.RECIPE_SOURCE_TARGETS[254000]["Gravelsnout Surveyor - Thousand Needles"]={{m=1441,x=66.27,y=49.56},{m=1441,x=11.66,y=22.79},{m=1441,x=12.88,y=14.74}}
TB.RECIPE_SOURCE_TARGETS[254014]={}
TB.RECIPE_SOURCE_TARGETS[254014]["Witherbark Troll - Arathi Highlands"]={{m=1417,x=35.10,y=46.16},{m=1417,x=74.12,y=45.69},{m=1417,x=37.50,y=40.95}}
TB.RECIPE_SOURCE_TARGETS[254016]={}
TB.RECIPE_SOURCE_TARGETS[254016]["Slitherblade Sea Witch - Desolace"]={{m=1443,x=29.96,y=11.15}}
TB.RECIPE_SOURCE_TARGETS[254018]={}
TB.RECIPE_SOURCE_TARGETS[254018]["Bloodscalp Mystic - Stranglethorn Vale"]={{m=1434,x=25.18,y=11.27}}
TB.RECIPE_SOURCE_TARGETS[254020]={}
TB.RECIPE_SOURCE_TARGETS[254020]["Mirefin Murloc - Dustwallow Marsh"]={{m=1445,x=57.49,y=16.58}}
TB.RECIPE_SOURCE_TARGETS[254022]={}
TB.RECIPE_SOURCE_TARGETS[254022]["Saltscale Oracle - Stranglethorn Vale"]={{m=1434,x=24.56,y=23.99}}
TB.RECIPE_SOURCE_TARGETS[254024]={}
TB.RECIPE_SOURCE_TARGETS[254024]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254024]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254026]={}
TB.RECIPE_SOURCE_TARGETS[254026]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254026]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254028]={}
TB.RECIPE_SOURCE_TARGETS[254028]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254028]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254030]={}
TB.RECIPE_SOURCE_TARGETS[254030]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254030]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254032]={}
TB.RECIPE_SOURCE_TARGETS[254032]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254032]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254034]={}
TB.RECIPE_SOURCE_TARGETS[254034]["Dustbelcher Mystic - Badlands"]={{m=1418,x=66.67,y=23.29},{m=1418,x=12.87,y=73.34}}
TB.RECIPE_SOURCE_TARGETS[254036]={}
TB.RECIPE_SOURCE_TARGETS[254036]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254036]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254038]={}
TB.RECIPE_SOURCE_TARGETS[254038]["Arcanist Doan - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[254040]={}
TB.RECIPE_SOURCE_TARGETS[254040]["High Inquisitor Whitemane - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[254042]={}
TB.RECIPE_SOURCE_TARGETS[254042]["Obsidian Sentinel - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[254044]={}
TB.RECIPE_SOURCE_TARGETS[254044]["Obsidian Sentinel - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[254046]={}
TB.RECIPE_SOURCE_TARGETS[254046]["Grimlok - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[254048]={}
TB.RECIPE_SOURCE_TARGETS[254048]["High Inquisitor Whitemane - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[254050]={}
TB.RECIPE_SOURCE_TARGETS[254050]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254050]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254052]={}
TB.RECIPE_SOURCE_TARGETS[254052]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254052]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254054]={}
TB.RECIPE_SOURCE_TARGETS[254054]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254054]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254056]={}
TB.RECIPE_SOURCE_TARGETS[254056]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254056]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254058]={}
TB.RECIPE_SOURCE_TARGETS[254058]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254058]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254060]={}
TB.RECIPE_SOURCE_TARGETS[254060]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254060]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254062]={}
TB.RECIPE_SOURCE_TARGETS[254062]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254062]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254064]={}
TB.RECIPE_SOURCE_TARGETS[254064]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254064]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254066]={}
TB.RECIPE_SOURCE_TARGETS[254066]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254066]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254068]={}
TB.RECIPE_SOURCE_TARGETS[254068]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254068]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254070]={}
TB.RECIPE_SOURCE_TARGETS[254070]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254070]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254072]={}
TB.RECIPE_SOURCE_TARGETS[254072]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254072]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254074]={}
TB.RECIPE_SOURCE_TARGETS[254074]["Haldarr Trickster - Azshara"]={{m=1447,x=20.27,y=62.23}}
TB.RECIPE_SOURCE_TARGETS[254076]={}
TB.RECIPE_SOURCE_TARGETS[254076]["Inferno Elemental - Searing Gorge"]={{m=1427,x=39.20,y=55.92},{m=1427,x=27.79,y=64.43},{m=1427,x=29.94,y=76.90}}
TB.RECIPE_SOURCE_TARGETS[254078]={}
TB.RECIPE_SOURCE_TARGETS[254078]["Vilebranch Soothsayer - The Hinterlands"]={{m=1425,x=47.56,y=66.49},{m=1425,x=71.00,y=48.57}}
TB.RECIPE_SOURCE_TARGETS[254080]={}
TB.RECIPE_SOURCE_TARGETS[254080]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254080]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254082]={}
TB.RECIPE_SOURCE_TARGETS[254082]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254082]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254084]={}
TB.RECIPE_SOURCE_TARGETS[254084]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254084]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254086]={}
TB.RECIPE_SOURCE_TARGETS[254086]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254086]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254088]={}
TB.RECIPE_SOURCE_TARGETS[254088]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254088]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254090]={}
TB.RECIPE_SOURCE_TARGETS[254090]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254090]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254092]={}
TB.RECIPE_SOURCE_TARGETS[254092]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254092]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254094]={}
TB.RECIPE_SOURCE_TARGETS[254094]["Elder Rage Scar - Feralas"]={{m=1444,x=55.01,y=32.33}}
TB.RECIPE_SOURCE_TARGETS[254096]={}
TB.RECIPE_SOURCE_TARGETS[254096]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254098]={}
TB.RECIPE_SOURCE_TARGETS[254098]["Antu'sul - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254098]["Hurley Blackbreath - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[254098]["Rotgrip - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[254100]={}
TB.RECIPE_SOURCE_TARGETS[254100]["Antu'sul - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254100]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254100]["Fineous Darkvire - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[254100]["High Interrogator Gerstahn - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[254100]["Nekrum Gutchewer - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254100]["Pyromancer Loregrain - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[254102]={}
TB.RECIPE_SOURCE_TARGETS[254102]["Jammal'an the Prophet - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[254102]["Noxxion - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[254102]["Princess Theradras - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[254102]["Ribbly Screwspigot - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[254102]["Theka the Martyr - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254104]={}
TB.RECIPE_SOURCE_TARGETS[254104]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254104]["Jammal'an the Prophet - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[254104]["Witch Doctor Zum'rah - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254106]={}
TB.RECIPE_SOURCE_TARGETS[254106]["Antu'sul - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254106]["Chief Ukorz Sandscalp - Zul'Farrak"]={{m=1446,x=38.73,y=19.90}}
TB.RECIPE_SOURCE_TARGETS[254106]["Landslide - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[254106]["Lord Roccor - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[254106]["Tinkerer Gizlock - Maraudon"]={{m=1443,x=29.10,y=62.87}}
TB.RECIPE_SOURCE_TARGETS[254108]={}
TB.RECIPE_SOURCE_TARGETS[254108]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254108]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254110]={}
TB.RECIPE_SOURCE_TARGETS[254110]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254110]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254112]={}
TB.RECIPE_SOURCE_TARGETS[254112]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254112]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254114]={}
TB.RECIPE_SOURCE_TARGETS[254114]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254114]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254116]={}
TB.RECIPE_SOURCE_TARGETS[254116]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254116]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254118]={}
TB.RECIPE_SOURCE_TARGETS[254118]["Jim'bek - The Barrens"]={{m=1413,x=49.61,y=29.48}}
TB.RECIPE_SOURCE_TARGETS[254118]["Mivin Shadowweave - Redridge Mountains"]={{m=1433,x=10.05,y=72.83}}
TB.RECIPE_SOURCE_TARGETS[254120]={}
TB.RECIPE_SOURCE_TARGETS[254120]["Skeletal Terror - Western Plaguelands"]={{m=1422,x=47.11,y=50.51}}
TB.RECIPE_SOURCE_TARGETS[254122]={}
TB.RECIPE_SOURCE_TARGETS[254122]["Suffering Highborne - Winterspring"]={{m=1452,x=53.58,y=42.51}}
TB.RECIPE_SOURCE_TARGETS[254124]={}
TB.RECIPE_SOURCE_TARGETS[254124]["Pexmit - Mount Hyjal"]={{m=2482,x=58.77,y=33.99}}
TB.RECIPE_SOURCE_TARGETS[254124]["Threading a Solution - Mount Hyjal"]={{m=2482,x=13.77,y=53.06}}
TB.RECIPE_SOURCE_TARGETS[254126]={}
TB.RECIPE_SOURCE_TARGETS[254126]["Irontree Stomper - Felwood"]={{m=1448,x=50.74,y=21.14}}
TB.RECIPE_SOURCE_TARGETS[254128]={}
TB.RECIPE_SOURCE_TARGETS[254128]["Dreadmaul Warlock - Blasted Lands"]={{m=1419,x=48.07,y=44.25}}
TB.RECIPE_SOURCE_TARGETS[254130]={}
TB.RECIPE_SOURCE_TARGETS[254130]["Plague Ravager - Eastern Plaguelands"]={{m=1423,x=53.90,y=67.86}}
TB.RECIPE_SOURCE_TARGETS[254132]={}
TB.RECIPE_SOURCE_TARGETS[254132]["Tortured Druid - Silithus"]={{m=1451,x=62.65,y=52.84}}
TB.RECIPE_SOURCE_TARGETS[254134]={}
TB.RECIPE_SOURCE_TARGETS[254134]["Dala Fairmaw - Mount Hyjal"]={{m=2482,x=21.00,y=78.40}}
TB.RECIPE_SOURCE_TARGETS[254136]={}
TB.RECIPE_SOURCE_TARGETS[254136]["Withered Protector - Felwood"]={{m=1448,x=51.55,y=24.95}}
TB.RECIPE_SOURCE_TARGETS[254138]={}
TB.RECIPE_SOURCE_TARGETS[254138]["Searing Ghoul - Western Plaguelands"]={{m=1422,x=44.64,y=69.68}}
TB.RECIPE_SOURCE_TARGETS[254140]={}
TB.RECIPE_SOURCE_TARGETS[254140]["Trash Loot - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[254140]["Venom Belcher - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[254681]={}
TB.RECIPE_SOURCE_TARGETS[254681]["Maraudine Stormer - Desolace"]={{m=1443,x=29.30,y=50.56}}
TB.RECIPE_SOURCE_TARGETS[254682]={}
TB.RECIPE_SOURCE_TARGETS[254682]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[254682]["I Need a Tailor - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[254682]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[254684]={}
TB.RECIPE_SOURCE_TARGETS[254684]["Firemane Flamecaller - Dustwallow Marsh"]={{m=1445,x=51.00,y=78.53}}
TB.RECIPE_SOURCE_TARGETS[254685]={}
TB.RECIPE_SOURCE_TARGETS[254685]["Glassweb Spider - Searing Gorge"]={{m=1427,x=63.53,y=50.79},{m=1427,x=62.43,y=71.03},{m=1427,x=64.98,y=38.26}}
TB.RECIPE_SOURCE_TARGETS[254686]={}
TB.RECIPE_SOURCE_TARGETS[254686]["Hatecrest Serpent Guard - Feralas"]={{m=1444,x=26.87,y=69.13}}
TB.RECIPE_SOURCE_TARGETS[255723]={}
TB.RECIPE_SOURCE_TARGETS[255723]["Syndicate Mercenary - Arathi Highlands"]={{m=1417,x=32.47,y=26.75}}
TB.RECIPE_SOURCE_TARGETS[255724]={}
TB.RECIPE_SOURCE_TARGETS[255724]["Defias Enchanter - Duskwood"]={{m=1431,x=21.47,y=73.02},{m=1431,x=50.43,y=77.36}}
TB.RECIPE_SOURCE_TARGETS[255725]={}
TB.RECIPE_SOURCE_TARGETS[255725]["Gordunni Shaman - Feralas"]={{m=1444,x=60.98,y=67.86}}
TB.RECIPE_SOURCE_TARGETS[255726]={}
TB.RECIPE_SOURCE_TARGETS[255726]["Shadowforge Tunneler - Badlands"]={{m=1418,x=53.33,y=32.70}}
TB.RECIPE_SOURCE_TARGETS[255727]={}
TB.RECIPE_SOURCE_TARGETS[255727]["Syndicate Sentry - Alterac Mountains"]={{m=1416,x=56.17,y=27.80},{m=1416,x=47.36,y=17.42}}
TB.RECIPE_SOURCE_TARGETS[255728]={}
TB.RECIPE_SOURCE_TARGETS[255728]["Lost One Muckdweller - Swamp of Sorrows"]={{m=1435,x=60.87,y=28.44}}
TB.RECIPE_SOURCE_TARGETS[255729]={}
TB.RECIPE_SOURCE_TARGETS[255729]["A Rest Without Pain - Mount Hyjal"]={{m=2482,x=12.93,y=52.85}}
TB.RECIPE_SOURCE_TARGETS[255729]["Pexmit - Mount Hyjal"]={{m=2482,x=58.77,y=33.99}}
TB.RECIPE_SOURCE_TARGETS[255730]={}
TB.RECIPE_SOURCE_TARGETS[255730]["Herod - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[255730]["Scarlet Trainee - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[255731]={}
TB.RECIPE_SOURCE_TARGETS[255731]["Transmuted Tincture - Azshara"]={{m=1447,x=41.67,y=19.54}}
TB.RECIPE_SOURCE_TARGETS[263511]={}
TB.RECIPE_SOURCE_TARGETS[263511]["Restocking the Larders - Zephras Isle"]={{m=2521,x=43.85,y=43.84}}
TB.RECIPE_SOURCE_TARGETS[263513]={}
TB.RECIPE_SOURCE_TARGETS[263513]["Crab Season - Zephras Isle"]={{m=2521,x=60.64,y=72.66}}
TB.RECIPE_SOURCE_TARGETS[264201]={}
TB.RECIPE_SOURCE_TARGETS[264201]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264201]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264202]={}
TB.RECIPE_SOURCE_TARGETS[264202]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264202]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264203]={}
TB.RECIPE_SOURCE_TARGETS[264203]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264203]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264204]={}
TB.RECIPE_SOURCE_TARGETS[264204]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264204]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264205]={}
TB.RECIPE_SOURCE_TARGETS[264205]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264205]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264206]={}
TB.RECIPE_SOURCE_TARGETS[264206]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264206]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264207]={}
TB.RECIPE_SOURCE_TARGETS[264207]["Scarlet Scout - Tirisfal Glades"]={{m=1420,x=83.68,y=33.82}}
TB.RECIPE_SOURCE_TARGETS[264208]={}
TB.RECIPE_SOURCE_TARGETS[264208]["Dark Iron Demolitionist - Wetlands"]={{m=1437,x=61.83,y=26.57},{m=1437,x=46.69,y=18.63}}
TB.RECIPE_SOURCE_TARGETS[264208]["Dragonmaw Saboteur - Excavation Site: Wetlands"]={{m=1437,x=24.50,y=73.40}}
TB.RECIPE_SOURCE_TARGETS[264209]={}
TB.RECIPE_SOURCE_TARGETS[264209]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264209]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264210]={}
TB.RECIPE_SOURCE_TARGETS[264210]["Venture Co. Miner - Stranglethorn Vale"]={{m=1434,x=28.66,y=7.93}}
TB.RECIPE_SOURCE_TARGETS[264211]={}
TB.RECIPE_SOURCE_TARGETS[264211]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264211]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264212]={}
TB.RECIPE_SOURCE_TARGETS[264212]["Boulderfist Shaman - Arathi Highlands"]={{m=1417,x=19.97,y=67.51}}
TB.RECIPE_SOURCE_TARGETS[264213]={}
TB.RECIPE_SOURCE_TARGETS[264213]["Shadowforge Geologist - Uldaman"]={{m=1418,x=35.21,y=10.29}}
TB.RECIPE_SOURCE_TARGETS[264214]={}
TB.RECIPE_SOURCE_TARGETS[264214]["Dark Iron Geologist - Searing Gorge"]={{m=1427,x=63.14,y=61.34},{m=1427,x=68.87,y=33.24}}
TB.RECIPE_SOURCE_TARGETS[264215]={}
TB.RECIPE_SOURCE_TARGETS[264215]["Wastewander Thief - Tanaris"]={{m=1446,x=63.76,y=31.40},{m=1446,x=59.96,y=23.42}}
TB.RECIPE_SOURCE_TARGETS[264216]={}
TB.RECIPE_SOURCE_TARGETS[264216]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264216]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264217]={}
TB.RECIPE_SOURCE_TARGETS[264217]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264217]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264218]={}
TB.RECIPE_SOURCE_TARGETS[264218]["Jade Ooze - The Hinterlands"]={{m=1425,x=57.83,y=42.72},{m=1425,x=45.47,y=40.35},{m=1425,x=50.09,y=51.07}}
TB.RECIPE_SOURCE_TARGETS[264219]={}
TB.RECIPE_SOURCE_TARGETS[264219]["Dunemaul Brute - Tanaris"]={{m=1446,x=40.08,y=54.26},{m=1446,x=41.51,y=71.93}}
TB.RECIPE_SOURCE_TARGETS[264220]={}
TB.RECIPE_SOURCE_TARGETS[264220]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264220]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264221]={}
TB.RECIPE_SOURCE_TARGETS[264221]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264221]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264222]={}
TB.RECIPE_SOURCE_TARGETS[264222]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264222]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264223]={}
TB.RECIPE_SOURCE_TARGETS[264223]["Thaurissan Firewalker - Burning Steppes"]={{m=1428,x=63.92,y=40.91}}
TB.RECIPE_SOURCE_TARGETS[264224]={}
TB.RECIPE_SOURCE_TARGETS[264224]["Firegut Ogre - Burning Steppes"]={{m=1428,x=77.38,y=47.17},{m=1428,x=87.00,y=47.19}}
TB.RECIPE_SOURCE_TARGETS[264225]={}
TB.RECIPE_SOURCE_TARGETS[264225]["Deadwind Warlock - Deadwind Pass"]={{m=1430,x=63.32,y=75.30},{m=1430,x=60.51,y=61.69}}
TB.RECIPE_SOURCE_TARGETS[264226]={}
TB.RECIPE_SOURCE_TARGETS[264226]["Scourge Guard - Eastern Plaguelands"]={{m=1423,x=58.89,y=30.67}}
TB.RECIPE_SOURCE_TARGETS[264227]={}
TB.RECIPE_SOURCE_TARGETS[264227]["Abomination - Eastern Plaguelands"]={{m=1423,x=30.27,y=53.86},{m=1423,x=76.16,y=31.49},{m=1423,x=32.36,y=43.13}}
TB.RECIPE_SOURCE_TARGETS[264228]={}
TB.RECIPE_SOURCE_TARGETS[264228]["Jaedenar Legionnaire - Felwood"]={{m=1448,x=38.60,y=50.88}}
TB.RECIPE_SOURCE_TARGETS[264229]={}
TB.RECIPE_SOURCE_TARGETS[264229]["Spectral Tutor - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[264230]={}
TB.RECIPE_SOURCE_TARGETS[264230]["Crimson Inquisitor - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[264231]={}
TB.RECIPE_SOURCE_TARGETS[264231]["Blackmaw Headhunter - Azshara"]={{m=1447,x=36.48,y=28.56}}
TB.RECIPE_SOURCE_TARGETS[264231]["Blackmaw Headhunter - Blackmaw Hold"]={{m=1447,x=38.58,y=33.22},{m=1447,x=36.48,y=28.47}}
TB.RECIPE_SOURCE_TARGETS[264231]["Trash Loot - Blackmaw Hold"]={{m=1447,x=38.58,y=33.22}}
TB.RECIPE_SOURCE_TARGETS[264232]={}
TB.RECIPE_SOURCE_TARGETS[264232]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264232]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264233]={}
TB.RECIPE_SOURCE_TARGETS[264233]["Itching for a Fixing - Mount Hyjal"]={{m=2482,x=15.64,y=49.99}}
TB.RECIPE_SOURCE_TARGETS[264233]["Pexmit - Mount Hyjal"]={{m=2482,x=58.77,y=33.99}}
TB.RECIPE_SOURCE_TARGETS[264234]={}
TB.RECIPE_SOURCE_TARGETS[264234]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264234]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264235]={}
TB.RECIPE_SOURCE_TARGETS[264235]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264235]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[264237]={}
TB.RECIPE_SOURCE_TARGETS[264237]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[264237]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[269901]={}
TB.RECIPE_SOURCE_TARGETS[269901]["Gizmo for Warug - Desolace"]={{m=1443,x=74.97,y=68.16}}
TB.RECIPE_SOURCE_TARGETS[269901]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[269901]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[269903]={}
TB.RECIPE_SOURCE_TARGETS[269903]["Gizmo for Warug - Desolace"]={{m=1443,x=74.97,y=68.16}}
TB.RECIPE_SOURCE_TARGETS[269903]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[269903]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[273085]={}
TB.RECIPE_SOURCE_TARGETS[273085]["Rath'mael - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[273086]={}
TB.RECIPE_SOURCE_TARGETS[273086]["Gilnid - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[273087]={}
TB.RECIPE_SOURCE_TARGETS[273087]["Lord Serpentis - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[273092]={}
TB.RECIPE_SOURCE_TARGETS[273092]["Sneed - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[273096]={}
TB.RECIPE_SOURCE_TARGETS[273096]["Razorclaw the Butcher - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[273097]={}
TB.RECIPE_SOURCE_TARGETS[273097]["Relic Guardian - Excavation Site: Wetlands"]={{m=1437,x=24.50,y=73.40}}
TB.RECIPE_SOURCE_TARGETS[273098]={}
TB.RECIPE_SOURCE_TARGETS[273098]["Lady Anacondra - Wailing Caverns"]={{m=1413,x=47.69,y=34.98}}
TB.RECIPE_SOURCE_TARGETS[273099]={}
TB.RECIPE_SOURCE_TARGETS[273099]["Unstable Sentinel - City of Dalaran"]={{m=1421,x=69.60,y=46.10}}
TB.RECIPE_SOURCE_TARGETS[273101]={}
TB.RECIPE_SOURCE_TARGETS[273101]["Slavecrusher Grox - Krol'dok Stronghold"]={{m=2548,x=37.45,y=37.30}}
TB.RECIPE_SOURCE_TARGETS[273102]={}
TB.RECIPE_SOURCE_TARGETS[273102]["Cookie - The Deadmines"]={{m=1436,x=42.50,y=71.70}}
TB.RECIPE_SOURCE_TARGETS[273103]={}
TB.RECIPE_SOURCE_TARGETS[273103]["Charlga Razorflank - Razorfen Kraul"]={{m=1413,x=42.27,y=89.87}}
TB.RECIPE_SOURCE_TARGETS[273103]["Rath'mael - Ruins of Lordaeron"]={{m=1420,x=63.30,y=67.50}}
TB.RECIPE_SOURCE_TARGETS[273103]["Shade of the Archmage - City of Dalaran"]={{m=1421,x=69.60,y=46.10}}
TB.RECIPE_SOURCE_TARGETS[273105]={}
TB.RECIPE_SOURCE_TARGETS[273105]["Commander Springvale - Shadowfang Keep"]={{m=1421,x=44.72,y=67.77}}
TB.RECIPE_SOURCE_TARGETS[273106]={}
TB.RECIPE_SOURCE_TARGETS[273106]["Shadetooth - Excavation Site: Wetlands"]={{m=1437,x=24.50,y=73.40}}
TB.RECIPE_SOURCE_TARGETS[273109]={}
TB.RECIPE_SOURCE_TARGETS[273109]["Houndmaster Loksey - Scarlet Monastery"]={{m=1420,x=85.08,y=31.38}}
TB.RECIPE_SOURCE_TARGETS[273109]["The Beast - Upper Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[273112]={}
TB.RECIPE_SOURCE_TARGETS[273112]["Ras Frostwhisper - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[273112]["Ras Frostwhisperer - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[273113]={}
TB.RECIPE_SOURCE_TARGETS[273113]["Golem Lord Argelmach - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[273115]={}
TB.RECIPE_SOURCE_TARGETS[273115]["Quartermaster Zigris - Lower Blackrock Spire"]={{m=1428,x=32.99,y=25.17}}
TB.RECIPE_SOURCE_TARGETS[273116]={}
TB.RECIPE_SOURCE_TARGETS[273116]["Nanaya - The Shaper's Terrace"]={{m=1449,x=48.00,y=6.03}}
TB.RECIPE_SOURCE_TARGETS[273117]={}
TB.RECIPE_SOURCE_TARGETS[273117]["Ezra Grimm - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[273118]={}
TB.RECIPE_SOURCE_TARGETS[273118]["Doctor Theolen Krastinov - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[273119]={}
TB.RECIPE_SOURCE_TARGETS[273119]["Jammal'an the Prophet - The Temple of Atal'Hakkar"]={{m=1435,x=69.90,y=53.50}}
TB.RECIPE_SOURCE_TARGETS[273120]={}
TB.RECIPE_SOURCE_TARGETS[273120]["Tendris Warpwood - Dire Maul West"]={{m=1444,x=62.04,y=33.27}}
TB.RECIPE_SOURCE_TARGETS[273121]={}
TB.RECIPE_SOURCE_TARGETS[273121]["Vectus - Scholomance"]={{m=1422,x=69.05,y=72.97}}
TB.RECIPE_SOURCE_TARGETS[273122]={}
TB.RECIPE_SOURCE_TARGETS[273122]["Ambassador Flamelash - Blackrock Depths"]={{m=1427,x=27.15,y=72.48}}
TB.RECIPE_SOURCE_TARGETS[273124]={}
TB.RECIPE_SOURCE_TARGETS[273124]["Baroness Anastari - Stratholme"]={{m=1423,x=26.09,y=10.44}}
TB.RECIPE_SOURCE_TARGETS[273141]={}
TB.RECIPE_SOURCE_TARGETS[273141]["Gelihast - Blackfathom Deeps"]={{m=1440,x=16.50,y=11.03}}
TB.RECIPE_SOURCE_TARGETS[273952]={}
TB.RECIPE_SOURCE_TARGETS[273952]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273953]={}
TB.RECIPE_SOURCE_TARGETS[273953]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273954]={}
TB.RECIPE_SOURCE_TARGETS[273954]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273955]={}
TB.RECIPE_SOURCE_TARGETS[273955]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273956]={}
TB.RECIPE_SOURCE_TARGETS[273956]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273957]={}
TB.RECIPE_SOURCE_TARGETS[273957]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273958]={}
TB.RECIPE_SOURCE_TARGETS[273958]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273959]={}
TB.RECIPE_SOURCE_TARGETS[273959]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273960]={}
TB.RECIPE_SOURCE_TARGETS[273960]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273961]={}
TB.RECIPE_SOURCE_TARGETS[273961]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273962]={}
TB.RECIPE_SOURCE_TARGETS[273962]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273963]={}
TB.RECIPE_SOURCE_TARGETS[273963]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273964]={}
TB.RECIPE_SOURCE_TARGETS[273964]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273965]={}
TB.RECIPE_SOURCE_TARGETS[273965]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273966]={}
TB.RECIPE_SOURCE_TARGETS[273966]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273967]={}
TB.RECIPE_SOURCE_TARGETS[273967]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273968]={}
TB.RECIPE_SOURCE_TARGETS[273968]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273969]={}
TB.RECIPE_SOURCE_TARGETS[273969]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273970]={}
TB.RECIPE_SOURCE_TARGETS[273970]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273971]={}
TB.RECIPE_SOURCE_TARGETS[273971]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273972]={}
TB.RECIPE_SOURCE_TARGETS[273972]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273973]={}
TB.RECIPE_SOURCE_TARGETS[273973]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273974]={}
TB.RECIPE_SOURCE_TARGETS[273974]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273975]={}
TB.RECIPE_SOURCE_TARGETS[273975]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273976]={}
TB.RECIPE_SOURCE_TARGETS[273976]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273977]={}
TB.RECIPE_SOURCE_TARGETS[273977]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273978]={}
TB.RECIPE_SOURCE_TARGETS[273978]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273979]={}
TB.RECIPE_SOURCE_TARGETS[273979]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273980]={}
TB.RECIPE_SOURCE_TARGETS[273980]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273981]={}
TB.RECIPE_SOURCE_TARGETS[273981]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273982]={}
TB.RECIPE_SOURCE_TARGETS[273982]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273983]={}
TB.RECIPE_SOURCE_TARGETS[273983]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273984]={}
TB.RECIPE_SOURCE_TARGETS[273984]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273985]={}
TB.RECIPE_SOURCE_TARGETS[273985]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273986]={}
TB.RECIPE_SOURCE_TARGETS[273986]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273987]={}
TB.RECIPE_SOURCE_TARGETS[273987]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273988]={}
TB.RECIPE_SOURCE_TARGETS[273988]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273989]={}
TB.RECIPE_SOURCE_TARGETS[273989]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273990]={}
TB.RECIPE_SOURCE_TARGETS[273990]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273991]={}
TB.RECIPE_SOURCE_TARGETS[273991]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273992]={}
TB.RECIPE_SOURCE_TARGETS[273992]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273993]={}
TB.RECIPE_SOURCE_TARGETS[273993]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273994]={}
TB.RECIPE_SOURCE_TARGETS[273994]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273995]={}
TB.RECIPE_SOURCE_TARGETS[273995]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273996]={}
TB.RECIPE_SOURCE_TARGETS[273996]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273997]={}
TB.RECIPE_SOURCE_TARGETS[273997]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273998]={}
TB.RECIPE_SOURCE_TARGETS[273998]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[273999]={}
TB.RECIPE_SOURCE_TARGETS[273999]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274000]={}
TB.RECIPE_SOURCE_TARGETS[274000]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274001]={}
TB.RECIPE_SOURCE_TARGETS[274001]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274002]={}
TB.RECIPE_SOURCE_TARGETS[274002]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274003]={}
TB.RECIPE_SOURCE_TARGETS[274003]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274004]={}
TB.RECIPE_SOURCE_TARGETS[274004]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274005]={}
TB.RECIPE_SOURCE_TARGETS[274005]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274006]={}
TB.RECIPE_SOURCE_TARGETS[274006]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274007]={}
TB.RECIPE_SOURCE_TARGETS[274007]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274008]={}
TB.RECIPE_SOURCE_TARGETS[274008]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274009]={}
TB.RECIPE_SOURCE_TARGETS[274009]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274010]={}
TB.RECIPE_SOURCE_TARGETS[274010]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274011]={}
TB.RECIPE_SOURCE_TARGETS[274011]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274012]={}
TB.RECIPE_SOURCE_TARGETS[274012]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274013]={}
TB.RECIPE_SOURCE_TARGETS[274013]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274014]={}
TB.RECIPE_SOURCE_TARGETS[274014]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274015]={}
TB.RECIPE_SOURCE_TARGETS[274015]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274016]={}
TB.RECIPE_SOURCE_TARGETS[274016]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274017]={}
TB.RECIPE_SOURCE_TARGETS[274017]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274018]={}
TB.RECIPE_SOURCE_TARGETS[274018]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274019]={}
TB.RECIPE_SOURCE_TARGETS[274019]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[274049]={}
TB.RECIPE_SOURCE_TARGETS[274049]["Crowd Pummeler 9-60 - Gnomeregan"]={{m=1426,x=17.67,y=39.15}}
TB.RECIPE_SOURCE_TARGETS[274389]={}
TB.RECIPE_SOURCE_TARGETS[274389]["Choice Ammunition - Mount Hyjal"]={{m=2482,x=70.90,y=51.20}}
TB.RECIPE_SOURCE_TARGETS[274390]={}
TB.RECIPE_SOURCE_TARGETS[274390]["Choice Ammunition - Mount Hyjal"]={{m=2482,x=70.90,y=51.20}}
TB.RECIPE_SOURCE_TARGETS[274391]={}
TB.RECIPE_SOURCE_TARGETS[274391]["Dust to Dust - Mount Hyjal"]={{m=2482,x=70.90,y=51.20}}
TB.RECIPE_SOURCE_TARGETS[274392]={}
TB.RECIPE_SOURCE_TARGETS[274392]["Dust to Dust - Mount Hyjal"]={{m=2482,x=70.90,y=51.20}}
TB.RECIPE_SOURCE_TARGETS[274393]={}
TB.RECIPE_SOURCE_TARGETS[274393]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[274393]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[274394]={}
TB.RECIPE_SOURCE_TARGETS[274394]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[274394]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[274395]={}
TB.RECIPE_SOURCE_TARGETS[274395]["Dust to Dust - Mount Hyjal"]={{m=2482,x=70.90,y=51.20}}
TB.RECIPE_SOURCE_TARGETS[274398]={}
TB.RECIPE_SOURCE_TARGETS[274398]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[274398]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[274399]={}
TB.RECIPE_SOURCE_TARGETS[274399]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[274399]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[274400]={}
TB.RECIPE_SOURCE_TARGETS[274400]["Dust to Dust - Mount Hyjal"]={{m=2482,x=70.90,y=51.20}}
TB.RECIPE_SOURCE_TARGETS[274401]={}
TB.RECIPE_SOURCE_TARGETS[274401]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[274401]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}
TB.RECIPE_SOURCE_TARGETS[274415]={}
TB.RECIPE_SOURCE_TARGETS[274415]["Dala Fairmaw - Mount Hyjal"]={{m=2482,x=21.00,y=78.40}}
TB.RECIPE_SOURCE_TARGETS[274424]={}
TB.RECIPE_SOURCE_TARGETS[274424]["Dala Fairmaw - Mount Hyjal"]={{m=2482,x=21.00,y=78.40}}
TB.RECIPE_SOURCE_TARGETS[274491]={}
TB.RECIPE_SOURCE_TARGETS[274491]["Gorhak - Desolace"]={{m=1443,x=66.25,y=79.42}}
TB.RECIPE_SOURCE_TARGETS[274491]["Molkar - Desolace"]={{m=1443,x=35.68,y=92.23}}
TB.RECIPE_SOURCE_TARGETS[274972]={}
TB.RECIPE_SOURCE_TARGETS[274972]["A Taste of the Sea - Riverglades"]={{m=2548,x=79.02,y=54.20}}
TB.RECIPE_SOURCE_TARGETS[274972]["Fimbo Greasemitz - Riverglades"]={{m=2548,x=79.02,y=54.20}}
TB.RECIPE_SOURCE_TARGETS[274977]={}
TB.RECIPE_SOURCE_TARGETS[274977]["Martha Wellsworth - Riverglades"]={{m=2548,x=64.25,y=84.09}}
TB.RECIPE_SOURCE_TARGETS[274977]["Na'zok - Riverglades"]={{m=2548,x=70.73,y=28.09}}
TB.RECIPE_SOURCE_TARGETS[275580]={}
TB.RECIPE_SOURCE_TARGETS[275580]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[275581]={}
TB.RECIPE_SOURCE_TARGETS[275581]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[275582]={}
TB.RECIPE_SOURCE_TARGETS[275582]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[275583]={}
TB.RECIPE_SOURCE_TARGETS[275583]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[275584]={}
TB.RECIPE_SOURCE_TARGETS[275584]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[275585]={}
TB.RECIPE_SOURCE_TARGETS[275585]["Mishta - Silithus"]={{m=1451,x=49.88,y=36.33}}
TB.RECIPE_SOURCE_TARGETS[275586]={}
TB.RECIPE_SOURCE_TARGETS[275586]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275587]={}
TB.RECIPE_SOURCE_TARGETS[275587]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275588]={}
TB.RECIPE_SOURCE_TARGETS[275588]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275589]={}
TB.RECIPE_SOURCE_TARGETS[275589]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275590]={}
TB.RECIPE_SOURCE_TARGETS[275590]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275591]={}
TB.RECIPE_SOURCE_TARGETS[275591]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275592]={}
TB.RECIPE_SOURCE_TARGETS[275592]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275593]={}
TB.RECIPE_SOURCE_TARGETS[275593]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275594]={}
TB.RECIPE_SOURCE_TARGETS[275594]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275595]={}
TB.RECIPE_SOURCE_TARGETS[275595]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275596]={}
TB.RECIPE_SOURCE_TARGETS[275596]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275597]={}
TB.RECIPE_SOURCE_TARGETS[275597]["Aendel Windspear - Silithus"]={{m=1451,x=62.57,y=49.79}}
TB.RECIPE_SOURCE_TARGETS[275598]={}
TB.RECIPE_SOURCE_TARGETS[275598]["Vargus - Silithus"]={{m=1451,x=51.23,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[275599]={}
TB.RECIPE_SOURCE_TARGETS[275599]["Vargus - Silithus"]={{m=1451,x=51.23,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[275600]={}
TB.RECIPE_SOURCE_TARGETS[275600]["Vargus - Silithus"]={{m=1451,x=51.23,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[275601]={}
TB.RECIPE_SOURCE_TARGETS[275601]["Vargus - Silithus"]={{m=1451,x=51.23,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[275602]={}
TB.RECIPE_SOURCE_TARGETS[275602]["Vargus - Silithus"]={{m=1451,x=51.23,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[275603]={}
TB.RECIPE_SOURCE_TARGETS[275603]["Vargus - Silithus"]={{m=1451,x=51.23,y=38.86}}
TB.RECIPE_SOURCE_TARGETS[276542]={}
TB.RECIPE_SOURCE_TARGETS[276542]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[276543]={}
TB.RECIPE_SOURCE_TARGETS[276543]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[276544]={}
TB.RECIPE_SOURCE_TARGETS[276544]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[276545]={}
TB.RECIPE_SOURCE_TARGETS[276545]["Aisarra Nightmeadow - Mount Hyjal"]={{m=2482,x=70.98,y=51.17}}
TB.RECIPE_SOURCE_TARGETS[276928]={}
TB.RECIPE_SOURCE_TARGETS[276928]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276929]={}
TB.RECIPE_SOURCE_TARGETS[276929]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276930]={}
TB.RECIPE_SOURCE_TARGETS[276930]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276931]={}
TB.RECIPE_SOURCE_TARGETS[276931]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276932]={}
TB.RECIPE_SOURCE_TARGETS[276932]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276933]={}
TB.RECIPE_SOURCE_TARGETS[276933]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276934]={}
TB.RECIPE_SOURCE_TARGETS[276934]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276935]={}
TB.RECIPE_SOURCE_TARGETS[276935]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276936]={}
TB.RECIPE_SOURCE_TARGETS[276936]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276937]={}
TB.RECIPE_SOURCE_TARGETS[276937]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276938]={}
TB.RECIPE_SOURCE_TARGETS[276938]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276939]={}
TB.RECIPE_SOURCE_TARGETS[276939]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276940]={}
TB.RECIPE_SOURCE_TARGETS[276940]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276941]={}
TB.RECIPE_SOURCE_TARGETS[276941]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276942]={}
TB.RECIPE_SOURCE_TARGETS[276942]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276943]={}
TB.RECIPE_SOURCE_TARGETS[276943]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276944]={}
TB.RECIPE_SOURCE_TARGETS[276944]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276945]={}
TB.RECIPE_SOURCE_TARGETS[276945]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276946]={}
TB.RECIPE_SOURCE_TARGETS[276946]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276947]={}
TB.RECIPE_SOURCE_TARGETS[276947]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276948]={}
TB.RECIPE_SOURCE_TARGETS[276948]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276949]={}
TB.RECIPE_SOURCE_TARGETS[276949]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276950]={}
TB.RECIPE_SOURCE_TARGETS[276950]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276951]={}
TB.RECIPE_SOURCE_TARGETS[276951]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276952]={}
TB.RECIPE_SOURCE_TARGETS[276952]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276953]={}
TB.RECIPE_SOURCE_TARGETS[276953]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276954]={}
TB.RECIPE_SOURCE_TARGETS[276954]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276955]={}
TB.RECIPE_SOURCE_TARGETS[276955]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276956]={}
TB.RECIPE_SOURCE_TARGETS[276956]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276957]={}
TB.RECIPE_SOURCE_TARGETS[276957]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276958]={}
TB.RECIPE_SOURCE_TARGETS[276958]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276959]={}
TB.RECIPE_SOURCE_TARGETS[276959]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276960]={}
TB.RECIPE_SOURCE_TARGETS[276960]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276961]={}
TB.RECIPE_SOURCE_TARGETS[276961]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276962]={}
TB.RECIPE_SOURCE_TARGETS[276962]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276963]={}
TB.RECIPE_SOURCE_TARGETS[276963]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276964]={}
TB.RECIPE_SOURCE_TARGETS[276964]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276965]={}
TB.RECIPE_SOURCE_TARGETS[276965]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276966]={}
TB.RECIPE_SOURCE_TARGETS[276966]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276967]={}
TB.RECIPE_SOURCE_TARGETS[276967]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276968]={}
TB.RECIPE_SOURCE_TARGETS[276968]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276969]={}
TB.RECIPE_SOURCE_TARGETS[276969]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276970]={}
TB.RECIPE_SOURCE_TARGETS[276970]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276971]={}
TB.RECIPE_SOURCE_TARGETS[276971]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276972]={}
TB.RECIPE_SOURCE_TARGETS[276972]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276973]={}
TB.RECIPE_SOURCE_TARGETS[276973]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276974]={}
TB.RECIPE_SOURCE_TARGETS[276974]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276975]={}
TB.RECIPE_SOURCE_TARGETS[276975]["Vayn Moongaze - Zephras Isle"]={{m=2521,x=63.81,y=36.01}}
TB.RECIPE_SOURCE_TARGETS[276976]={}
TB.RECIPE_SOURCE_TARGETS[276976]["Sutara Plainstalker - Mulgore"]={{m=1412,x=34.56,y=23.00}}
TB.RECIPE_SOURCE_TARGETS[276977]={}
TB.RECIPE_SOURCE_TARGETS[276977]["Sutara Plainstalker - Mulgore"]={{m=1412,x=34.56,y=23.00}}
TB.RECIPE_SOURCE_TARGETS[276978]={}
TB.RECIPE_SOURCE_TARGETS[276978]["Sutara Plainstalker - Mulgore"]={{m=1412,x=34.56,y=23.00}}
TB.RECIPE_SOURCE_TARGETS[276979]={}
TB.RECIPE_SOURCE_TARGETS[276979]["Sutara Plainstalker - Mulgore"]={{m=1412,x=34.56,y=23.00}}
TB.RECIPE_SOURCE_TARGETS[276980]={}
TB.RECIPE_SOURCE_TARGETS[276980]["Sutara Plainstalker - Mulgore"]={{m=1412,x=34.56,y=23.00}}
TB.RECIPE_SOURCE_TARGETS[276981]={}
TB.RECIPE_SOURCE_TARGETS[276981]["Sutara Plainstalker - Mulgore"]={{m=1412,x=34.56,y=23.00}}
TB.RECIPE_SOURCE_TARGETS[276982]={}
TB.RECIPE_SOURCE_TARGETS[276982]["Sutara Plainstalker - Mulgore"]={{m=1412,x=34.56,y=23.00}}
TB.RECIPE_SOURCE_TARGETS[276983]={}
TB.RECIPE_SOURCE_TARGETS[276983]["Sutara Plainstalker - Mulgore"]={{m=1412,x=34.56,y=23.00}}
TB.RECIPE_SOURCE_TARGETS[276984]={}
TB.RECIPE_SOURCE_TARGETS[276984]["Archmage Alvareaux - Alterac Mountains"]={{m=1416,x=13.97,y=63.32}}
TB.RECIPE_SOURCE_TARGETS[276985]={}
TB.RECIPE_SOURCE_TARGETS[276985]["Archmage Alvareaux - Alterac Mountains"]={{m=1416,x=13.97,y=63.32}}
TB.RECIPE_SOURCE_TARGETS[276986]={}
TB.RECIPE_SOURCE_TARGETS[276986]["Archmage Alvareaux - Alterac Mountains"]={{m=1416,x=13.97,y=63.32}}
TB.RECIPE_SOURCE_TARGETS[276987]={}
TB.RECIPE_SOURCE_TARGETS[276987]["Archmage Alvareaux - Alterac Mountains"]={{m=1416,x=13.97,y=63.32}}
TB.RECIPE_SOURCE_TARGETS[276988]={}
TB.RECIPE_SOURCE_TARGETS[276988]["Archmage Alvareaux - Alterac Mountains"]={{m=1416,x=13.97,y=63.32}}
TB.RECIPE_SOURCE_TARGETS[276989]={}
TB.RECIPE_SOURCE_TARGETS[276989]["Archmage Alvareaux - Alterac Mountains"]={{m=1416,x=13.97,y=63.32}}
TB.RECIPE_SOURCE_TARGETS[276990]={}
TB.RECIPE_SOURCE_TARGETS[276990]["Archmage Alvareaux - Alterac Mountains"]={{m=1416,x=13.97,y=63.32}}
TB.RECIPE_SOURCE_TARGETS[276991]={}
TB.RECIPE_SOURCE_TARGETS[276991]["Archmage Alvareaux - Alterac Mountains"]={{m=1416,x=13.97,y=63.32}}
TB.RECIPE_SOURCE_TARGETS[277470]={}
TB.RECIPE_SOURCE_TARGETS[277470]["Decrepit Harvester - Tirisfal Glades"]={{m=1420,x=53.41,y=57.18}}
TB.RECIPE_SOURCE_TARGETS[277470]["Harvesting the Harvesters - Westfall"]={{m=1436,x=51.53,y=32.31}}
TB.RECIPE_SOURCE_TARGETS[277673]={}
TB.RECIPE_SOURCE_TARGETS[277673]["The Quarry's Smith - Dun Morogh"]={{m=1426,x=69.00,y=55.89}}
TB.RECIPE_SOURCE_TARGETS[277673]["This Is Spinal Axe - Durotar"]={{m=1454,x=80.77,y=23.70}}
TB.RECIPE_SOURCE_TARGETS[277716]={}
TB.RECIPE_SOURCE_TARGETS[277716]["Beasts of Thunder Ridge - Durotar"]={{m=1454,x=63.28,y=44.75}}
TB.RECIPE_SOURCE_TARGETS[277716]["Flakk - Durotar"]={{m=1411,x=52.98,y=41.97}}
TB.RECIPE_SOURCE_TARGETS[277716]["Saenorion - Darnassus"]={{m=1457,x=63.69,y=22.28}}
TB.RECIPE_SOURCE_TARGETS[279295]={}
TB.RECIPE_SOURCE_TARGETS[279295]["Blackmaw Augur - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279295]["Blackmaw Shaman - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279295]["Crystal Revenant - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279295]["Rotting Keeper - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279296]={}
TB.RECIPE_SOURCE_TARGETS[279296]["Blackthorne Ranger - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279296]["Druid of the Claw - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279296]["Frostsaber - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279297]={}
TB.RECIPE_SOURCE_TARGETS[279297]["Deepscar Brute - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279297]["Deepscar Wendigo - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279297]["Druid of the Claw - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279297]["Frost Giant - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279298]={}
TB.RECIPE_SOURCE_TARGETS[279298]["Blackmaw Hunter - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279298]["Deepscar Brute - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279298]["Legashi Warlock - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279299]={}
TB.RECIPE_SOURCE_TARGETS[279299]["Blackmaw Shaman - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279299]["Rotting Keeper - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279300]={}
TB.RECIPE_SOURCE_TARGETS[279300]["Blackmaw Warrior - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279300]["Frostsaber - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279301]={}
TB.RECIPE_SOURCE_TARGETS[279301]["Blackmaw Defender - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279301]["Blackmaw Hunter - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279301]["Blackmaw Warrior - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279301]["Rime Elemental - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279301]["Rotting Keeper - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279302]={}
TB.RECIPE_SOURCE_TARGETS[279302]["Trash Loot - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279302]["Trash Loot - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279303]={}
TB.RECIPE_SOURCE_TARGETS[279303]["Crystal Revenant - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279303]["Deepscar Wendigo - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279303]["Doomed Naturalist - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279304]={}
TB.RECIPE_SOURCE_TARGETS[279304]["Legashi Spiritcaller - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279304]["Trash Loot - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279305]={}
TB.RECIPE_SOURCE_TARGETS[279305]["Deepscar Brute - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279305]["Seeping Wretch - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279306]={}
TB.RECIPE_SOURCE_TARGETS[279306]["Trash Loot - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279306]["Trash Loot - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279307]={}
TB.RECIPE_SOURCE_TARGETS[279307]["Blackmaw Defender - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279307]["Legashi Warlock - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279308]={}
TB.RECIPE_SOURCE_TARGETS[279308]["Blackmaw Warrior - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279308]["Forlorn Sentinel - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279308]["Fungal Brute - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279308]["Seeping Wretch - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279309]={}
TB.RECIPE_SOURCE_TARGETS[279309]["Deathvenom Crawler - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279309]["Fel Imp - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279309]["Hoarfrost Revenant - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279309]["Legashi Warlock - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279310]={}
TB.RECIPE_SOURCE_TARGETS[279310]["Crystal Revenant - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279310]["Deepscar Brute - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279311]={}
TB.RECIPE_SOURCE_TARGETS[279311]["Trash Loot - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279312]={}
TB.RECIPE_SOURCE_TARGETS[279312]["Hoarfrost Revenant - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279312]["Legashi Slayer - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279312]["Rotting Keeper - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279313]={}
TB.RECIPE_SOURCE_TARGETS[279313]["Blackmaw Ursa - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279313]["Deepscar Seer - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279313]["Legashi Spiritcaller - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279313]["Legashi Warlock - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279314]={}
TB.RECIPE_SOURCE_TARGETS[279314]["Blackmaw Shaman - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279314]["Deepfrost Matriarch - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279315]={}
TB.RECIPE_SOURCE_TARGETS[279315]["Blackthorne Ranger - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279315]["Deepscar Wendigo - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279315]["Fel Imp - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279316]={}
TB.RECIPE_SOURCE_TARGETS[279316]["Blackmaw Totemic - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279316]["Doomed Naturalist - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279316]["Druid of the Claw - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279317]={}
TB.RECIPE_SOURCE_TARGETS[279317]["Trash Loot - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279317]["Trash Loot - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279318]={}
TB.RECIPE_SOURCE_TARGETS[279318]["Doomed Naturalist - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279318]["Druid of the Claw - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279318]["Frostsaber - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279319]={}
TB.RECIPE_SOURCE_TARGETS[279319]["Blackmaw Defender - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279319]["Blackmaw Warrior - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279319]["Deathvenom Crawler - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279319]["Deepscar Brute - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279319]["Legashi Spiritcaller - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279320]={}
TB.RECIPE_SOURCE_TARGETS[279320]["Blackmaw Warrior - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279320]["Blackthorne Ranger - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279320]["Legashi Spiritcaller - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279321]={}
TB.RECIPE_SOURCE_TARGETS[279321]["Trash Loot - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[279322]={}
TB.RECIPE_SOURCE_TARGETS[279322]["Trash Loot - Hyjal Summit"]={{m=2482,x=85.32,y=33.02}}
TB.RECIPE_SOURCE_TARGETS[279322]["Trash Loot - The Barrow Deeps"]={{m=1452,x=49.62,y=47.39}}
TB.RECIPE_SOURCE_TARGETS[280321]={}
TB.RECIPE_SOURCE_TARGETS[280321]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[280321]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[280322]={}
TB.RECIPE_SOURCE_TARGETS[280322]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[280322]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[280323]={}
TB.RECIPE_SOURCE_TARGETS[280323]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[280323]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[280325]={}
TB.RECIPE_SOURCE_TARGETS[280325]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[280325]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[280326]={}
TB.RECIPE_SOURCE_TARGETS[280326]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[280326]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[280327]={}
TB.RECIPE_SOURCE_TARGETS[280327]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[280327]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[280328]={}
TB.RECIPE_SOURCE_TARGETS[280328]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[280328]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[284870]={}
TB.RECIPE_SOURCE_TARGETS[284870]["Crushridge Warmonger - Alterac Mountains"]={{m=1416,x=36.37,y=53.93}}
TB.RECIPE_SOURCE_TARGETS[284871]={}
TB.RECIPE_SOURCE_TARGETS[284871]["Felguard Sentinel - Mount Hyjal"]={{m=2482,x=56.49,y=35.78}}
TB.RECIPE_SOURCE_TARGETS[284871]["Mazzogore - Mount Hyjal"]={{m=2482,x=50.14,y=39.29}}
TB.RECIPE_SOURCE_TARGETS[285285]={}
TB.RECIPE_SOURCE_TARGETS[285285]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[285285]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[285286]={}
TB.RECIPE_SOURCE_TARGETS[285286]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[285286]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[285287]={}
TB.RECIPE_SOURCE_TARGETS[285287]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[285287]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[285288]={}
TB.RECIPE_SOURCE_TARGETS[285288]["Fizzlefuse - The Barrens"]={{m=1413,x=49.79,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[285288]["Fritz Fizzle - Redridge Mountains"]={{m=1433,x=10.44,y=74.31}}
TB.RECIPE_SOURCE_TARGETS[285289]={}
TB.RECIPE_SOURCE_TARGETS[285289]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[285289]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[285290]={}
TB.RECIPE_SOURCE_TARGETS[285290]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[285290]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[285291]={}
TB.RECIPE_SOURCE_TARGETS[285291]["Gor'mak - The Barrens"]={{m=1413,x=49.83,y=29.66},{m=1413,x=49.80,y=29.70}}
TB.RECIPE_SOURCE_TARGETS[285291]["Stondry Darkhammer - Redridge Mountains"]={{m=1433,x=10.35,y=74.71},{m=1433,x=10.30,y=74.60}}
TB.RECIPE_SOURCE_TARGETS[286153]={}
TB.RECIPE_SOURCE_TARGETS[286153]["Recipe: Raw Plated Armorfish - Deadwind Pass"]={{m=1430,x=52.41,y=34.45}}
TB.RECIPE_SOURCE_TARGETS[289560]={}
TB.RECIPE_SOURCE_TARGETS[289560]["Alynsia - Redridge Mountains"]={{m=1433,x=11.18,y=71.55}}
TB.RECIPE_SOURCE_TARGETS[289560]["Beneris - The Barrens"]={{m=1413,x=49.69,y=29.76}}

-- Faction-specific quest givers, indexed by item, faction and display line.
TB.RECIPE_FACTION_TARGETS = {
    [3737]={A={["Soothing Turtle Bisque - Hillsbrad Foothills"]={{m=1424,x=51.89,y=58.68}}},H={["Soothing Turtle Bisque - Hillsbrad Foothills"]={{m=1424,x=62.29,y=19.04}}}},
    [8403]={A={["Wild Leather Shoulders - Feralas"]={{m=1444,x=30.63,y=42.71}}},H={["Wild Leather Shoulders - Feralas"]={{m=1444,x=74.43,y=42.91}}}},
    [8404]={A={["Wild Leather Vest - Feralas"]={{m=1444,x=30.63,y=42.71}}},H={["Wild Leather Vest - Feralas"]={{m=1444,x=74.43,y=42.91}}}},
    [8405]={A={["Wild Leather Helmet - Feralas"]={{m=1444,x=30.63,y=42.71}}},H={["Wild Leather Helmet - Feralas"]={{m=1444,x=74.43,y=42.91}}}},
    [8406]={A={["Wild Leather Boots - Feralas"]={{m=1444,x=30.63,y=42.71}}},H={["Wild Leather Boots - Feralas"]={{m=1444,x=74.43,y=42.91}}}},
    [8407]={A={["Wild Leather Leggings - Feralas"]={{m=1444,x=30.63,y=42.71}}},H={["Wild Leather Leggings - Feralas"]={{m=1444,x=74.43,y=42.91}}}},
    [8408]={A={["Master of the Wild Leather - Feralas"]={{m=1444,x=30.63,y=42.71}}},H={["Master of the Wild Leather - Feralas"]={{m=1444,x=74.43,y=42.91}}}},
    [17706]={A={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1455,x=33.70,y=67.23}}},H={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1454,x=53.33,y=66.49}}}},
    [17709]={A={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1455,x=33.70,y=67.23}}},H={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1454,x=53.33,y=66.49}}}},
    [17720]={A={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1455,x=33.70,y=67.23}}},H={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1454,x=53.33,y=66.49}}}},
    [17722]={A={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1455,x=33.70,y=67.23}}},H={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1454,x=53.33,y=66.49}}}},
    [17724]={A={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1455,x=33.70,y=67.23}}},H={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1454,x=53.33,y=66.49}}}},
    [17725]={A={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1455,x=33.70,y=67.23}}},H={["Smokywood Pastures Special Gift - Winter Veil"]={{m=1454,x=53.33,y=66.49}}}},
    [250179]={A={["Now We're Cooking - Mount Hyjal"]={{m=2482,x=15.64,y=49.99}}},H={["Now We're Cooking - Mount Hyjal"]={{m=2482,x=12.93,y=52.85}}}},
    [250999]={A={["Gettin' Buzzed - Azshara"]={{m=1447,x=12.60,y=77.36}}},H={["Gettin' Buzzed - Azshara"]={{m=1447,x=21.82,y=52.10}}}},
    [274977]={H={["Paletusk Harvesting - Riverglades"]={{m=2548,x=70.73,y=28.09}}}},
}

-- ItemTree vendor quotes by item. Each row is {npc, type (i item / c currency), id, amount}.
TB.RECIPE_TOKEN_COSTS = {
    [13517]={{256629,"i",263439,10}},
    [22729]={{14828,"c",515,40}},
    [249486]={{253139,"i",254432,60},{253140,"i",254432,15}},
    [249489]={{253139,"i",254432,60},{253140,"i",254432,15}},
    [250979]={{253139,"i",254432,15},{253140,"i",254432,60}},
    [250985]={{253139,"i",254432,15},{253140,"i",254432,60}},
    [251390]={{253139,"i",254432,15},{253140,"i",254432,60}},
    [251458]={{253139,"i",254432,15},{253140,"i",254432,60}},
    [252833]={{253139,"i",254432,60},{253140,"i",254432,15}},
    [253974]={{253139,"i",254432,60},{253140,"i",254432,15}},
    [254134]={{256629,"i",263439,10}},
    [254682]={{253139,"i",254432,60},{253140,"i",254432,15}},
    [269901]={{253139,"i",254432,15},{253140,"i",254432,60}},
    [269903]={{253139,"i",254432,15},{253140,"i",254432,60}},
    [274415]={{256629,"i",263439,5}},
    [274424]={{256629,"i",263439,10}},
    [274491]={{253139,"i",254432,60},{253140,"i",254432,15}},
}

-- ForeverDB by item. Rows are {source, instance or empty, percent, f Forever / c Classic}.
TB.RECIPE_DROP_RATES = {
    [2553]={{"Skum","Wailing Caverns",5,"f"},{"Sneed","Deadmines",4.88,"f"}},
    [2601]={{"Hamhock","Stormwind Stockade",3.45,"f"}},
    [2881]={{"Jergosh the Invoker","Ragefire Chasm",6.67,"f"}},
    [2882]={{"Razorclaw the Butcher","Shadowfang Keep",5,"f"}},
    [2883]={{"Commander Springvale","Shadowfang Keep",5.56,"f"}},
    [3608]={{"Targorr the Dread","Stormwind Stockade",3.03,"f"}},
    [3611]={{"Verdan the Everliving","Wailing Caverns",4.55,"f"},{"Kam Deepfury","Stormwind Stockade",3.45,"f"}},
    [3870]={{"Aggem Thorncurse","Razorfen Kraul",6.67,"f"}},
    [3873]={{"Interrogator Vishas","Scarlet Monastery",5.13,"f"}},
    [3874]={{"Archaedas","Uldaman",11.11,"f"}},
    [4294]={{"Mr. Smite","Deadmines",4.88,"f"}},
    [4297]={{"Cookie","Deadmines",4.88,"f"},{"Commander Springvale","Shadowfang Keep",5,"f"},{"Ghamoo-ra","Blackfathom Deeps",1.89,"f"}},
    [4298]={{"Solid Chest","Unknown",0.5,"c"}},
    [4299]={{"Relic Guardian","Excavation Site: Wetlands",5,"f"}},
    [4300]={{"Tuten'kash","Razorfen Downs",11.11,"f"}},
    [4345]={{"Rhahk'Zor","Deadmines",4.35,"f"}},
    [4346]={{"Jergosh the Invoker","Ragefire Chasm",6.67,"f"},{"Lord Cobrahn","Wailing Caverns",4.76,"f"}},
    [4347]={{"Bjork","Ruins of Lordaeron",3.57,"f"},{"Sneed","Deadmines",4.35,"f"},{"Mr. Smite","Deadmines",4.88,"f"}},
    [4352]={{"Gelihast","Blackfathom Deeps",3.85,"f"}},
    [4408]={{"Viktor the Vile","Ruins of Lordaeron",3.7,"f"}},
    [4410]={{"Lady Anacondra","Wailing Caverns",4.44,"f"}},
    [4411]={{"Mekgineer Thermaplugg","Gnomeregan",2,"c"}},
    [4412]={{"Captain Greenskin","Deadmines",4.88,"f"}},
    [4413]={{"Mekgineer Thermaplugg","Gnomeregan",2,"f"},{"Mekgineer Thermaplugg","Unknown",2,"c"}},
    [4414]={{"Mekgineer Thermaplugg","Gnomeregan",7.14,"f"}},
    [4415]={{"Mekgineer Thermaplugg","Gnomeregan",3.57,"f"},{"Mekgineer Thermaplugg","Unknown",2,"c"}},
    [4416]={{"Archaedas","Uldaman",5.56,"f"}},
    [5543]={{"Commander Springvale","Shadowfang Keep",5,"f"},{"Odo the Blindwatcher","Shadowfang Keep",2.78,"f"}},
    [5578]={{"Rhahk'Zor","Deadmines",4.88,"f"}},
    [5771]={{"Defias Looter","Unknown",1.9,"c"}},
    [5772]={{"Defias Renegade Mage","Unknown",2.6,"c"}},
    [5773]={{"Dark Strand Voidcaller","Unknown",1.9,"c"}},
    [5775]={{"Syndicate Spy","Unknown",2.2,"c"}},
    [5786]={{"Theramore Marine","Unknown",2.1,"c"}},
    [5787]={{"Captain Greenskin","Deadmines",2.44,"f"},{"Defias Pirate","Unknown",2.1,"c"}},
    [5788]={{"Kurzen Commando","Unknown",2.2,"c"}},
    [5789]={{"Bloodsail Raider","Unknown",2,"c"}},
    [5974]={{"Houndmaster Loksey","Scarlet Monastery",3.85,"f"}},
    [6044]={{"Bazil Thredd","Stormwind Stockade",3.7,"f"},{"Fel Ancient","City of Dalaran",4.76,"f"}},
    [6342]={{"Oggleflint","Unknown",0.1,"c"}},
    [6347]={{"Infurnus","The Hall of Thanes",3.85,"f"},{"Gilnid","Deadmines",4.88,"f"},{"Rethilgore","Shadowfang Keep",5.56,"f"}},
    [6348]={{"Gilnid","Deadmines",4.88,"f"}},
    [6390]={{"Lord Pythas","Wailing Caverns",4.65,"f"}},
    [6454]={{"Bazil Thredd","Stormwind Stockade",7.41,"f"}},
    [6716]={{"The Abandoned","Ruins of Lordaeron",3.45,"f"}},
    [7086]={{"Archaedas","Uldaman",5.56,"f"}},
    [7092]={{"Fenrus the Devourer","Shadowfang Keep",2.86,"f"}},
    [7288]={{"Skum","Wailing Caverns",5.13,"f"}},
    [7363]={{"Lord Serpentis","Wailing Caverns",4.88,"f"},{"Gelihast","Blackfathom Deeps",3.7,"f"}},
    [7450]={{"Interrogator Vishas","Scarlet Monastery",4.17,"f"}},
    [7742]={{"Mekgineer Thermaplugg","Unknown",2,"c"}},
    [7975]={{"Archaedas","Uldaman",11.11,"f"}},
    [7976]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"}},
    [7991]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"}},
    [7992]={{"Archaedas","Uldaman",16.67,"f"}},
    [7993]={{"Antu'sul","Zul'Farrak",4.17,"f"}},
    [8028]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"}},
    [8395]={{"Wastewander Bandit","Unknown",5.9,"c"}},
    [8397]={{"Wastewander Shadow Mage","Unknown",5.9,"c"}},
    [8398]={{"Wastewander Thief","Unknown",6.1,"c"}},
    [8399]={{"Wastewander Rogue","Unknown",6.2,"c"}},
    [8400]={{"Wastewander Scofflaw","Unknown",8.1,"c"}},
    [8401]={{"Wastewander Rogue","Unknown",6.3,"c"}},
    [8402]={{"Wastewander Scofflaw","Unknown",6.7,"c"}},
    [9295]={{"Tinkerer Gizlock","Maraudon",12.5,"f"}},
    [9296]={{"Slavering Ghoul","Unknown",0.9,"c"}},
    [9297]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [10302]={{"Archaedas","Uldaman",5.56,"f"}},
    [10315]={{"Glutton","Razorfen Downs",10,"f"}},
    [10316]={{"Kresh","Wailing Caverns",4.76,"f"}},
    [10605]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"}},
    [10608]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"}},
    [11039]={{"Sneed","Deadmines",4.35,"f"}},
    [11098]={{"Rhahk'Zor","Deadmines",4.88,"f"}},
    [11151]={{"Blackened Ancient","Unknown",2.4,"c"}},
    [11152]={{"Torn Fin Muckdweller","Unknown",2.2,"c"}},
    [11165]={{"Electrocutioner 6000","Gnomeregan",3.45,"f"}},
    [11166]={{"Witherbark Headhunter","Unknown",2.1,"c"}},
    [11203]={{"Venture Co. Strip Miner","Unknown",4,"c"}},
    [11205]={{"Swampwalker","Unknown",2.1,"c"}},
    [11206]={{"Wastewander Scofflaw","Unknown",3.2,"c"}},
    [11207]={{"Pyromancer Loregrain","Blackrock Depths",27.27,"f"},{"Pyromancer Loregrain","Unknown",40,"c"}},
    [11224]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [11226]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [11610]={{"Ring of Law","Blackrock Depths",16.67,"f"},{"Grizzle","Unknown",100,"c"}},
    [11611]={{"Trash","Blackrock Depths",9.24,"f"},{"Ribbly's Crony","Unknown",9.2,"c"}},
    [11612]={{"Ribbly Screwspigot","Blackrock Depths",14.29,"f"},{"Ribbly Screwspigot","Unknown",34,"c"}},
    [11614]={{"Blacksmithing Plans","Unknown",100,"c"}},
    [11615]={{"Blacksmithing Plans","Unknown",100,"c"}},
    [11813]={{"Lord Roccor","Blackrock Depths",11.11,"f"},{"Lord Roccor","Unknown",15,"c"}},
    [11827]={{"Crowd Pummeler 9-60","Gnomeregan",2,"c"}},
    [11828]={{"Mekgineer Thermaplugg","Gnomeregan",15,"c"}},
    [12682]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [12683]={{"Landslide","Maraudon",11.11,"f"},{"Nefarian","Blackwing Lair",1.65,"c"}},
    [12684]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [12685]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [12689]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [12691]={{"Nekrum Gutchewer","Zul'Farrak",6.25,"f"}},
    [12698]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [12702]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [12703]={{"Solid Chest","Unknown",0.5,"c"}},
    [12704]={{"Hydromancer Velratha","Zul'Farrak",4.55,"f"},{"Highlord Omokk","Blackrock Spire",14.29,"f"}},
    [12706]={{"Strashaz Serpent Guard","Unknown",9.2,"c"}},
    [12707]={{"Scarlet Cavalier","Unknown",10,"c"}},
    [12711]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [12713]={{"Lorekeeper Polkelt","Scholomance",28.57,"f"}},
    [12714]={{"Strashaz Warrior","Unknown",5.5,"c"}},
    [12717]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [12718]={{"Strashaz Myrmidon","Unknown",11.4,"c"}},
    [12719]={{"Scarlet Smith","Unknown",100,"c"}},
    [12720]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [12728]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"}},
    [12827]={{"Blacksmithing Plans","Unknown",100,"c"}},
    [12828]={{"Volchan","Unknown",100,"c"}},
    [12830]={{"Blacksmithing Plans","Unknown",100,"c"}},
    [12833]={{"Maleki the Pallid","Stratholme",15.38,"f"},{"Maleki the Pallid","Unknown",6,"c"}},
    [12834]={{"Trash","Blackrock Spire",14.29,"f"},{"Goraluk Anvilcrack","Unknown",14.3,"c"}},
    [12835]={{"Quartermaster Zigris","Blackrock Spire",14.29,"f"},{"Quartermaster Zigris","Unknown",10,"c"}},
    [12836]={{"Foreman Marcrid","Unknown",100,"c"}},
    [12837]={{"Trash","Blackrock Spire",14.29,"f"},{"Goraluk Anvilcrack","Unknown",14.3,"c"}},
    [12838]={{"Trash","Blackrock Spire",5,"f"},{"Bannok Grimaxe","Unknown",5,"c"}},
    [12839]={{"Cannon Master Willey","Stratholme",6,"c"}},
    [13476]={{"Blackrock Slayer","Unknown",3.8,"c"}},
    [13479]={{"Scarlet Curate","Unknown",2.4,"c"}},
    [13486]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [13487]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [13488]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [13489]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [13493]={{"Solid Chest","Unknown",0.5,"c"}},
    [13494]={{"Firebrand Invoker","Unknown",4.4,"c"}},
    [13495]={{"Frostmaul Giant","Unknown",4,"c"}},
    [13496]={{"Rotting Behemoth","Unknown",1.9,"c"}},
    [13497]={{"Cobalt Mageweaver","Unknown",3.5,"c"}},
    [13499]={{"Shadowmage","Unknown",1.9,"c"}},
    [13501]={{"Darkmaster Gandling","Scholomance",12.5,"f"},{"Darkmaster Gandling","Unknown",10,"c"}},
    [13518]={{"Solid Chest","Unknown",0.5,"c"}},
    [13519]={{"General Drakkisath","Blackrock Spire",3,"c"}},
    [13520]={{"Balnazzar","Stratholme",3,"c"}},
    [13521]={{"Ras Frostwhisperer","Scholomance",4,"f"},{"Ras Frostwhisper","Unknown",4,"c"}},
    [13522]={{"Gyth","Unknown",3,"c"}},
    [14471]={{"Twilight Fire Guard","Unknown",2,"c"}},
    [14473]={{"Lingering Highborne","Unknown",1.9,"c"}},
    [14476]={{"Twilight Fire Guard","Unknown",2.1,"c"}},
    [14477]={{"Lingering Highborne","Unknown",2.4,"c"}},
    [14479]={{"General Angerforge","Blackrock Depths",10,"f"}},
    [14480]={{"Unseen Servant","Unknown",2,"c"}},
    [14482]={{"Thaurissan Firewalker","Unknown",1.8,"c"}},
    [14485]={{"Dark Summoner","Unknown",2.1,"c"}},
    [14486]={{"Overmaster Pyron","Unknown",25,"c"}},
    [14489]={{"Doctor Theolen Krastinov","Scholomance",12.5,"f"}},
    [14490]={{"Thaurissan Firewalker","Unknown",2,"c"}},
    [14491]={{"Phalanx","Blackrock Depths",20,"f"}},
    [14493]={{"Cobalt Mageweaver","Unknown",3,"c"}},
    [14495]={{"Spectral Citizen","Unknown",2.1,"c"}},
    [14496]={{"Balnazzar","Stratholme",10,"f"}},
    [14497]={{"Solid Chest","Unknown",0.5,"c"}},
    [14500]={{"Dark Caster","Unknown",2.3,"c"}},
    [14501]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [14505]={{"Dark Caster","Unknown",2.1,"c"}},
    [14507]={{"Solid Chest","Unknown",0.5,"c"}},
    [14509]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [14511]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [14512]={{"Balnazzar","Stratholme",6,"c"}},
    [14513]={{"Trash","Blackrock Spire",17.98,"f"},{"Firebrand Pyromancer","Unknown",18,"c"}},
    [14514]={{"Darkmaster Gandling","Scholomance",7,"f"},{"Darkmaster Gandling","Unknown",7,"c"}},
    [15727]={{"Portal Seeker","Unknown",10.8,"c"}},
    [15730]={{"General Drakkisath","Blackrock Spire",6.25,"f"},{"General Drakkisath","Unknown",4,"c"}},
    [15731]={{"Ancient Stone Keeper","Uldaman",11.11,"f"}},
    [15732]={{"Firegut Brute","Unknown",3.9,"c"}},
    [15733]={{"Murk Worm","Unknown",2,"c"}},
    [15738]={{"Blackrock Soldier","Unknown",3.7,"c"}},
    [15739]={{"Jaedenar Cultist","Unknown",4.2,"c"}},
    [15744]={{"Jadefire Trickster","Unknown",1.9,"c"}},
    [15747]={{"Winterfall Den Watcher","Unknown",3.8,"c"}},
    [15748]={{"Blackrock Slayer","Unknown",3.8,"c"}},
    [15749]={{"Firebrand Grunt","Unknown",4.9,"c"}},
    [15752]={{"Deadwood Shaman","Unknown",2.2,"c"}},
    [15753]={{"Arkkoran Oracle","Unknown",2.1,"c"}},
    [15760]={{"Vilebranch Hideskinner","Unknown",5,"c"}},
    [15761]={{"Winterfall Totemic","Unknown",4,"c"}},
    [15763]={{"Cliff Breaker","Unknown",12.2,"c"}},
    [15764]={{"Son of Arkkoroc","Unknown",5.1,"c"}},
    [15768]={{"Ghoul Ravener","Unknown",2.1,"c"}},
    [15770]={{"Trash","Blackrock Depths",3.9,"f"},{"Anvilrage Marshal","Unknown",3.9,"c"}},
    [15771]={{"Decaying Horror","Unknown",1.2,"c"}},
    [15772]={{"Glutinous Ooze","Unknown",1.1,"c"}},
    [15773]={{"Spectral Researcher","Unknown",7.2,"c"}},
    [15774]={{"Blackrock Battlemaster","Unknown",1,"c"}},
    [15775]={{"Firebrand Legionnaire","Unknown",22.8,"c"}},
    [15776]={{"Scholomance Dark Summoner","Unknown",3.7,"c"}},
    [15777]={{"Crimson Battle Mage","Unknown",1,"c"}},
    [15779]={{"Winterfall Ursa","Unknown",2,"c"}},
    [15781]={{"Magmus","Blackrock Depths",11.11,"f"},{"Anvilrage Captain","Unknown",3.8,"c"}},
    [16044]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [16045]={{"Spitelash Siren","Unknown",0.8,"c"}},
    [16048]={{"Doomforge Craftsman","Unknown",1.8,"c"}},
    [16049]={{"Weapon Technician","Unknown",1,"c"}},
    [16052]={{"Crimson Inquisitor","Unknown",4.6,"c"}},
    [16053]={{"Doomforge Arcanasmith","Unknown",0.7,"c"}},
    [16054]={{"Cobalt Mageweaver","Unknown",0.8,"c"}},
    [16055]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [16056]={{"Mossflayer Shadowhunter","Unknown",1,"c"}},
    [16214]={{"Vilebranch Shadowcaster","Unknown",2,"c"}},
    [16215]={{"Rotgrip","Maraudon",10,"f"}},
    [16216]={{"Atal'ai Witch Doctor","Unknown",1.5,"c"}},
    [16219]={{"Legashi Rogue","Unknown",0.9,"c"}},
    [16222]={{"Scarlet Warder","Unknown",0.4,"c"}},
    [16223]={{"Anguished Highborne","Unknown",0.9,"c"}},
    [16242]={{"Scarlet Enchanter","Unknown",1,"c"}},
    [16244]={{"Spirestone Mystic","Unknown",10.1,"c"}},
    [16245]={{"Maleki the Pallid","Stratholme",7.69,"f"}},
    [16246]={{"Deadwind Warlock","Unknown",0.9,"c"}},
    [16247]={{"Blackhand Elite","Unknown",3.5,"c"}},
    [16248]={{"Thuzadin Shadowcaster","Unknown",0.9,"c"}},
    [16249]={{"Crimson Sorcerer","Unknown",2.3,"c"}},
    [16250]={{"Highlord Omokk","Blackrock Spire",2,"c"},{"Shadow Hunter Vosh'gajin","Blackrock Spire",2,"c"},{"War Master Voone","Blackrock Spire",2,"c"},{"Mother Smolderweb","Blackrock Spire",2,"c"},{"Quartermaster Zigris","Blackrock Spire",2,"c"},{"Halycon","Blackrock Spire",2,"c"},{"Overlord Wyrmthalak","Blackrock Spire",2,"c"},{"Pyroguard Emberseer","Blackrock Spire",2,"c"},{"The Beast","Blackrock Spire",2,"c"},{"General Drakkisath","Blackrock Spire",2,"c"}},
    [16251]={{"Hearthsinger Forresten","Stratholme",16.67,"f"},{"Magistrate Barthilas","Stratholme",7.14,"f"}},
    [16252]={{"Scarlet Spellbinder","Unknown",0.8,"c"}},
    [16253]={{"Nefarian","Blackwing Lair",1.65,"c"}},
    [16254]={{"Spectral Researcher","Unknown",0.9,"c"}},
    [16255]={{"Scholomance Adept","Unknown",2.2,"c"}},
    [18252]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [18257]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [18259]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [18260]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [18264]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [18265]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [18267]={{"Pusillin","Dire Maul",100,"f"},{"Pusillin","Unknown",100,"c"}},
    [18290]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [18291]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [18292]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [18414]={{"Knot Thimblejack's Cache","Unknown",2,"c"}},
    [18415]={{"Knot Thimblejack's Cache","Unknown",13.1,"c"}},
    [18416]={{"Knot Thimblejack's Cache","Unknown",13.1,"c"}},
    [18417]={{"Knot Thimblejack's Cache","Unknown",13.1,"c"}},
    [18418]={{"Knot Thimblejack's Cache","Unknown",13.1,"c"}},
    [18514]={{"Knot Thimblejack's Cache","Unknown",13.1,"c"}},
    [18515]={{"Knot Thimblejack's Cache","Unknown",13.1,"c"}},
    [18516]={{"Knot Thimblejack's Cache","Unknown",13.1,"c"}},
    [18517]={{"Knot Thimblejack's Cache","Unknown",2,"c"}},
    [18518]={{"Knot Thimblejack's Cache","Unknown",2,"c"}},
    [18519]={{"Knot Thimblejack's Cache","Unknown",2,"c"}},
    [18653]={{"Plugger Spazzring","Blackrock Depths",33.33,"f"},{"Plugger Spazzring","Unknown",33.3,"c"}},
    [18654]={{"Weapon Technician","Unknown",1.9,"c"}},
    [18655]={{"Gordok Tribute","Unknown",20,"c"}},
    [18657]={{"Solakar Flamewreath","Unknown",6,"c"}},
    [18658]={{"Crimson Inquisitor","Unknown",3.8,"c"}},
    [18661]={{"General Angerforge","Blackrock Depths",10,"f"},{"Weapon Technician","Unknown",2,"c"}},
    [20726]={{"Trash","Ahn'Qiraj Temple",10,"c"},{"Emperor Vek'nilash","Unknown",10,"c"}},
    [20727]={{"The Prophet Skeram","Ahn'Qiraj Temple",1.43,"c"},{"Silithid Royalty","Ahn'Qiraj Temple",1.43,"c"},{"Battleguard Sartura","Ahn'Qiraj Temple",1.43,"c"},{"Fankriss the Unyielding","Ahn'Qiraj Temple",1.43,"c"},{"Viscidus","Ahn'Qiraj Temple",1.43,"c"},{"Princess Huhuran","Ahn'Qiraj Temple",1.43,"c"},{"Ouro","Ahn'Qiraj Temple",1.43,"c"},{"The Prophet Skeram","Unknown",1.4,"c"}},
    [20728]={{"The Prophet Skeram","Ahn'Qiraj Temple",1.43,"c"},{"Silithid Royalty","Ahn'Qiraj Temple",1.43,"c"},{"Battleguard Sartura","Ahn'Qiraj Temple",1.43,"c"},{"Fankriss the Unyielding","Ahn'Qiraj Temple",1.43,"c"},{"Viscidus","Ahn'Qiraj Temple",1.43,"c"},{"Princess Huhuran","Ahn'Qiraj Temple",1.43,"c"},{"Ouro","Ahn'Qiraj Temple",1.43,"c"},{"The Prophet Skeram","Unknown",1.4,"c"}},
    [20729]={{"The Prophet Skeram","Ahn'Qiraj Temple",1.43,"c"},{"Silithid Royalty","Ahn'Qiraj Temple",1.43,"c"},{"Battleguard Sartura","Ahn'Qiraj Temple",1.43,"c"},{"Fankriss the Unyielding","Ahn'Qiraj Temple",1.43,"c"},{"Viscidus","Ahn'Qiraj Temple",1.43,"c"},{"Princess Huhuran","Ahn'Qiraj Temple",1.43,"c"},{"Ouro","Ahn'Qiraj Temple",1.43,"c"},{"The Prophet Skeram","Unknown",1.4,"c"}},
    [20730]={{"The Prophet Skeram","Ahn'Qiraj Temple",1.43,"c"},{"Silithid Royalty","Ahn'Qiraj Temple",1.43,"c"},{"Battleguard Sartura","Ahn'Qiraj Temple",1.43,"c"},{"Fankriss the Unyielding","Ahn'Qiraj Temple",1.43,"c"},{"Viscidus","Ahn'Qiraj Temple",1.43,"c"},{"Princess Huhuran","Ahn'Qiraj Temple",1.43,"c"},{"Ouro","Ahn'Qiraj Temple",1.43,"c"},{"The Prophet Skeram","Unknown",1.4,"c"}},
    [20731]={{"The Prophet Skeram","Ahn'Qiraj Temple",1.43,"c"},{"Silithid Royalty","Ahn'Qiraj Temple",1.43,"c"},{"Battleguard Sartura","Ahn'Qiraj Temple",1.43,"c"},{"Fankriss the Unyielding","Ahn'Qiraj Temple",1.43,"c"},{"Viscidus","Ahn'Qiraj Temple",1.43,"c"},{"Princess Huhuran","Ahn'Qiraj Temple",1.43,"c"},{"Ouro","Ahn'Qiraj Temple",1.43,"c"},{"The Prophet Skeram","Unknown",1.4,"c"}},
    [20734]={{"The Prophet Skeram","Ahn'Qiraj Temple",1.43,"c"},{"Silithid Royalty","Ahn'Qiraj Temple",1.43,"c"},{"Battleguard Sartura","Ahn'Qiraj Temple",1.43,"c"},{"Fankriss the Unyielding","Ahn'Qiraj Temple",1.43,"c"},{"Viscidus","Ahn'Qiraj Temple",1.43,"c"},{"Princess Huhuran","Ahn'Qiraj Temple",1.43,"c"},{"Ouro","Ahn'Qiraj Temple",1.43,"c"},{"The Prophet Skeram","Unknown",1.4,"c"}},
    [20735]={{"Twin Emperors","Ahn'Qiraj Temple",10,"c"},{"Emperor Vek'lor","Unknown",10,"c"}},
    [20736]={{"The Prophet Skeram","Ahn'Qiraj Temple",1.43,"c"},{"Silithid Royalty","Ahn'Qiraj Temple",1.43,"c"},{"Battleguard Sartura","Ahn'Qiraj Temple",1.43,"c"},{"Fankriss the Unyielding","Ahn'Qiraj Temple",1.43,"c"},{"Viscidus","Ahn'Qiraj Temple",1.43,"c"},{"Princess Huhuran","Ahn'Qiraj Temple",1.43,"c"},{"Ouro","Ahn'Qiraj Temple",1.43,"c"},{"The Prophet Skeram","Unknown",1.4,"c"}},
    [21371]={{"Lucifron","Molten Core",1.4,"c"},{"Magmadar","Molten Core",1.4,"c"},{"Gehennas","Molten Core",1.4,"c"},{"Garr","Molten Core",1.4,"c"},{"Shazzrah","Molten Core",1.4,"c"},{"Baron Geddon","Molten Core",1.4,"c"},{"Golemagg the Incinerator","Molten Core",1.4,"c"}},
    [21547]={{"Dark Iron Watchman","Unknown",1.2,"c"}},
    [21548]={{"The Windreaver","Unknown",30.6,"c"}},
    [22220]={{"Moam","Ruins of Ahn'Qiraj",15,"c"}},
    [22222]={{"The Prophet Skeram","Ahn'Qiraj Temple",15,"c"}},
    [22309]={{"Magister Kalendris","Dire Maul",15,"c"}},
    [22388]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [22389]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [22390]={{"Onyxia","Onyxia's Lair",2.52,"c"},{"Ragnaros","Molten Core",3.75,"c"},{"Nefarian","Blackwing Lair",2.52,"c"},{"Ragnaros","Unknown",3.8,"c"}},
    [249520]={{"Pyroguard Emberseer","Blackrock Spire",31.58,"f"}},
    [249521]={{"Mother Smolderweb","Blackrock Spire",25,"f"}},
    [249524]={{"Nerub'enkan","Stratholme",15.38,"f"},{"Maleki the Pallid","Stratholme",23.08,"f"}},
    [251343]={{"Bazzalan","Ragefire Chasm",3.33,"f"},{"Cookie","Deadmines",4.88,"f"}},
    [251345]={{"Lord Pythas","Wailing Caverns",4.55,"f"},{"Verdan the Everliving","Wailing Caverns",4.76,"f"},{"Lady Sarevess","Blackfathom Deeps",4,"f"}},
    [251346]={{"Targorr the Dread","Stormwind Stockade",6.06,"f"},{"Lady Sarevess","Blackfathom Deeps",10,"f"}},
    [251347]={{"Razorclaw the Butcher","Shadowfang Keep",5.56,"f"},{"Odo the Blindwatcher","Shadowfang Keep",5.56,"f"},{"Archmage Arugal","Shadowfang Keep",5.56,"f"}},
    [251348]={{"Lord Pythas","Wailing Caverns",4.65,"f"},{"Verdan the Everliving","Wailing Caverns",4.76,"f"},{"Razorclaw the Butcher","Shadowfang Keep",5.56,"f"},{"Commander Springvale","Shadowfang Keep",5.56,"f"},{"Fenrus the Devourer","Shadowfang Keep",5.71,"f"},{"Wolf Master Nandos","Shadowfang Keep",5.56,"f"}},
    [251349]={{"Targorr the Dread","Stormwind Stockade",3.03,"f"},{"Ghamoo-ra","Blackfathom Deeps",3.85,"f"}},
    [251350]={{"Roogug","Razorfen Kraul",8,"f"},{"Mekgineer Thermaplugg","Gnomeregan",3.57,"f"},{"Interrogator Vishas","Scarlet Monastery",4.17,"f"}},
    [251351]={{"Old Serra'kis","Blackfathom Deeps",4.76,"f"},{"Twilight Lord Kelris","Blackfathom Deeps",3.85,"f"},{"Overlord Ramtusk","Razorfen Kraul",6.67,"f"},{"Bloodmage Thalnos","Scarlet Monastery",5.41,"f"}},
    [251352]={{"Twilight Lord Kelris","Blackfathom Deeps",3.85,"f"},{"Viscous Fallout","Gnomeregan",3.45,"f"},{"Houndmaster Loksey","Scarlet Monastery",3.85,"f"}},
    [251353]={{"Twilight Lord Kelris","Blackfathom Deeps",3.85,"f"},{"Aggem Thorncurse","Razorfen Kraul",6.67,"f"},{"Crowd Pummeler 9-60","Gnomeregan",7.41,"f"},{"Interrogator Vishas","Scarlet Monastery",7.69,"f"}},
    [251354]={{"Death Speaker Jargba","Razorfen Kraul",7.14,"f"},{"Overlord Ramtusk","Razorfen Kraul",6.67,"f"},{"Agathelos the Raging","Razorfen Kraul",6.9,"f"},{"Mekgineer Thermaplugg","Gnomeregan",3.57,"f"}},
    [251360]={{"Bazzalan","Ragefire Chasm",3.33,"f"}},
    [251399]={{"Arcanist Doan","Scarlet Monastery",8.7,"f"}},
    [251403]={{"Chief Ukorz Sandscalp","Zul'Farrak",10.53,"f"},{"Atal'alarion","Sunken Temple",14.29,"f"}},
    [251404]={{"Morphaz","Sunken Temple",14.29,"f"},{"Lord Roccor","Blackrock Depths",11.11,"f"}},
    [251405]={{"Noxxion","Maraudon",11.11,"f"}},
    [251406]={{"Archaedas","Uldaman",5.56,"f"},{"Shadowpriest Sezz'ziz","Zul'Farrak",11.11,"f"},{"Plugger Spazzring","Blackrock Depths",33.33,"f"}},
    [251407]={{"Chief Ukorz Sandscalp","Zul'Farrak",10.53,"f"},{"High Interrogator Gerstahn","Blackrock Depths",11.11,"f"}},
    [252771]={{"Rhahk'Zor","Deadmines",4.88,"f"},{"Sneed","Deadmines",4.35,"f"},{"Mr. Smite","Deadmines",7.32,"f"}},
    [252772]={{"Kresh","Wailing Caverns",4.76,"f"}},
    [252773]={{"Mr. Smite","Deadmines",4.88,"f"}},
    [252774]={{"Oggleflint","Ragefire Chasm",3.33,"f"},{"Kresh","Wailing Caverns",4.76,"f"}},
    [252775]={{"Taragaman the Hungerer","Ragefire Chasm",6.67,"f"},{"Lord Cobrahn","Wailing Caverns",4.55,"f"}},
    [252776]={{"Cookie","Deadmines",4.88,"f"}},
    [252792]={{"Lord Serpentis","Wailing Caverns",4.88,"f"},{"Fenrus the Devourer","Shadowfang Keep",2.86,"f"}},
    [252793]={{"Lord Serpentis","Wailing Caverns",4.88,"f"},{"Wolf Master Nandos","Shadowfang Keep",2.78,"f"}},
    [252794]={{"Mutanus the Devourer","Wailing Caverns",5.13,"f"},{"Razorclaw the Butcher","Shadowfang Keep",5,"f"},{"Targorr the Dread","Stormwind Stockade",3.03,"f"}},
    [252795]={{"Edwin VanCleef","Deadmines",9.76,"f"},{"Baron Silverlaine","Shadowfang Keep",5,"f"},{"Wolf Master Nandos","Shadowfang Keep",5.56,"f"},{"Ghamoo-ra","Blackfathom Deeps",5.66,"f"}},
    [252796]={{"Lord Pythas","Wailing Caverns",4.65,"f"},{"Edwin VanCleef","Deadmines",4.88,"f"},{"Archmage Arugal","Shadowfang Keep",5.56,"f"}},
    [252797]={{"Verdan the Everliving","Wailing Caverns",9.52,"f"},{"Baron Silverlaine","Shadowfang Keep",5.56,"f"},{"Lady Sarevess","Blackfathom Deeps",4,"f"}},
    [252814]={{"Aku'mai","Blackfathom Deeps",5.88,"f"},{"Viscous Fallout","Gnomeregan",3.45,"f"}},
    [252816]={{"Twilight Lord Kelris","Blackfathom Deeps",3.85,"f"},{"Bloodmage Thalnos","Scarlet Monastery",2.7,"f"}},
    [252817]={{"Hamhock","Stormwind Stockade",3.45,"f"},{"Aggem Thorncurse","Razorfen Kraul",6.67,"f"},{"Overlord Ramtusk","Razorfen Kraul",3.33,"f"},{"Interrogator Vishas","Scarlet Monastery",5.13,"f"},{"Houndmaster Loksey","Scarlet Monastery",7.69,"f"}},
    [252818]={{"Bloodmage Thalnos","Scarlet Monastery",5.41,"f"}},
    [252819]={{"Roogug","Razorfen Kraul",8,"f"}},
    [252824]={{"Gelihast","Blackfathom Deeps",3.7,"f"}},
    [252843]={{"Herod","Scarlet Monastery",5,"f"},{"Revelosh","Uldaman",4.76,"f"}},
    [252844]={{"Revelosh","Uldaman",9.52,"f"},{"Grimlok","Uldaman",10.53,"f"}},
    [252845]={{"Arcanist Doan","Scarlet Monastery",4.35,"f"},{"High Inquisitor Fairbanks","Scarlet Monastery",5.56,"f"}},
    [252846]={{"Tuten'kash","Razorfen Downs",11.11,"f"}},
    [252847]={{"Arcanist Doan","Scarlet Monastery",4.35,"f"},{"Nekrum Gutchewer","Zul'Farrak",12.5,"f"}},
    [252867]={{"Witch Doctor Zum'rah","Zul'Farrak",4.55,"f"}},
    [252868]={{"Morphaz","Sunken Temple",14.29,"f"}},
    [252869]={{"Archaedas","Uldaman",11.11,"f"},{"Theka the Martyr","Zul'Farrak",8.33,"f"},{"Hurley Blackbreath","Blackrock Depths",10,"f"}},
    [252870]={{"Chief Ukorz Sandscalp","Zul'Farrak",10.53,"f"},{"Princess Theradras","Maraudon",10,"f"},{"Phalanx","Blackrock Depths",20,"f"}},
    [252871]={{"Chief Ukorz Sandscalp","Zul'Farrak",5.26,"f"},{"Rotgrip","Maraudon",10,"f"},{"Avatar of Hakkar","Sunken Temple",28.57,"f"}},
    [252896]={{"Arcanist Doan","Scarlet Monastery",4.35,"f"},{"High Inquisitor Whitemane","Scarlet Monastery",11.11,"f"}},
    [252898]={{"High Inquisitor Fairbanks","Scarlet Monastery",5.56,"f"},{"Ragglesnout","Razorfen Downs",50,"f"}},
    [252919]={{"Gahz'rilla","Zul'Farrak",6.25,"f"},{"Nekrum Gutchewer","Zul'Farrak",6.25,"f"},{"Chief Ukorz Sandscalp","Zul'Farrak",5.26,"f"},{"High Interrogator Gerstahn","Blackrock Depths",11.11,"f"}},
    [252920]={{"Antu'sul","Zul'Farrak",4.17,"f"},{"Noxxion","Maraudon",11.11,"f"}},
    [252921]={{"Archaedas","Uldaman",10,"f"},{"Chief Ukorz Sandscalp","Zul'Farrak",5.26,"f"},{"Lord Roccor","Blackrock Depths",11.11,"f"}},
    [253902]={{"Lord Cobrahn","Wailing Caverns",9.52,"f"},{"Kresh","Wailing Caverns",4.76,"f"},{"Captain Greenskin","Deadmines",4.88,"f"}},
    [253904]={{"Mr. Smite","Deadmines",4.88,"f"}},
    [253906]={{"Jergosh the Invoker","Ragefire Chasm",6.67,"f"},{"Sneed","Deadmines",4.35,"f"},{"Mr. Smite","Deadmines",4.88,"f"}},
    [253908]={{"Sneed","Deadmines",4.35,"f"},{"Gilnid","Deadmines",4.35,"f"}},
    [253910]={{"Lady Anacondra","Wailing Caverns",4.55,"f"},{"Sneed","Deadmines",4.35,"f"},{"Rethilgore","Shadowfang Keep",5.56,"f"}},
    [253912]={{"Kresh","Wailing Caverns",4.76,"f"},{"Rethilgore","Shadowfang Keep",5.56,"f"}},
    [253938]={{"Verdan the Everliving","Wailing Caverns",4.55,"f"},{"Mutanus the Devourer","Wailing Caverns",5.13,"f"},{"Fenrus the Devourer","Shadowfang Keep",2.86,"f"}},
    [253940]={{"Mutanus the Devourer","Wailing Caverns",5.13,"f"},{"Edwin VanCleef","Deadmines",2.44,"f"},{"Fenrus the Devourer","Shadowfang Keep",5.71,"f"}},
    [253942]={{"Verdan the Everliving","Wailing Caverns",4.55,"f"},{"Edwin VanCleef","Deadmines",4.88,"f"},{"Lady Sarevess","Blackfathom Deeps",4,"f"}},
    [253944]={{"Razorclaw the Butcher","Shadowfang Keep",5.56,"f"},{"Wolf Master Nandos","Shadowfang Keep",2.78,"f"}},
    [253946]={{"Lord Pythas","Wailing Caverns",4.65,"f"},{"Odo the Blindwatcher","Shadowfang Keep",5,"f"},{"Fenrus the Devourer","Shadowfang Keep",5.71,"f"},{"Ghamoo-ra","Blackfathom Deeps",3.77,"f"}},
    [253948]={{"Lord Pythas","Wailing Caverns",4.65,"f"}},
    [253976]={{"Bazil Thredd","Stormwind Stockade",5.56,"f"},{"Aku'mai","Blackfathom Deeps",5.88,"f"},{"Electrocutioner 6000","Gnomeregan",6.9,"f"},{"Bloodmage Thalnos","Scarlet Monastery",5.41,"f"}},
    [253978]={{"Grubbis","Gnomeregan",3.7,"f"}},
    [253980]={{"Kam Deepfury","Stormwind Stockade",6.9,"f"},{"Aku'mai","Blackfathom Deeps",15.69,"f"},{"Charlga Razorflank","Razorfen Kraul",6.9,"f"}},
    [253982]={{"Twilight Lord Kelris","Blackfathom Deeps",3.85,"f"},{"Roogug","Razorfen Kraul",8,"f"},{"Viscous Fallout","Gnomeregan",3.45,"f"},{"Houndmaster Loksey","Scarlet Monastery",3.85,"f"}},
    [253984]={{"Gelihast","Blackfathom Deeps",3.7,"f"},{"Aggem Thorncurse","Razorfen Kraul",6.67,"f"}},
    [253986]={{"Twilight Lord Kelris","Blackfathom Deeps",3.85,"f"}},
    [254038]={{"Arcanist Doan","Scarlet Monastery",8.7,"f"}},
    [254040]={{"High Inquisitor Whitemane","Scarlet Monastery",5.56,"f"}},
    [254042]={{"Obsidian Sentinel","Uldaman",12.5,"f"}},
    [254044]={{"Obsidian Sentinel","Uldaman",6.25,"f"}},
    [254046]={{"Grimlok","Uldaman",10.53,"f"}},
    [254048]={{"High Inquisitor Whitemane","Scarlet Monastery",5.56,"f"}},
    [254096]={{"Chief Ukorz Sandscalp","Zul'Farrak",10.53,"f"}},
    [254098]={{"Rotgrip","Maraudon",10,"f"},{"Hurley Blackbreath","Blackrock Depths",10,"f"}},
    [254100]={{"Antu'sul","Zul'Farrak",4.17,"f"},{"Nekrum Gutchewer","Zul'Farrak",6.25,"f"},{"Chief Ukorz Sandscalp","Zul'Farrak",5.26,"f"},{"Pyromancer Loregrain","Blackrock Depths",9.09,"f"},{"Fineous Darkvire","Blackrock Depths",11.11,"f"}},
    [254102]={{"Noxxion","Maraudon",22.22,"f"}},
    [254106]={{"Antu'sul","Zul'Farrak",8.33,"f"},{"Chief Ukorz Sandscalp","Zul'Farrak",5.26,"f"},{"Tinkerer Gizlock","Maraudon",12.5,"f"},{"Lord Roccor","Blackrock Depths",22.22,"f"}},
    [255730]={{"Herod","Scarlet Monastery",10,"f"}},
    [273085]={{"Rath'mael","Ruins of Lordaeron",6.06,"f"}},
    [273086]={{"Gilnid","Deadmines",9.76,"f"}},
    [273087]={{"Lord Serpentis","Wailing Caverns",4.88,"f"}},
    [273097]={{"Relic Guardian","Excavation Site: Wetlands",10,"f"}},
    [273098]={{"Lady Anacondra","Wailing Caverns",8.89,"f"}},
    [273102]={{"Cookie","Deadmines",9.76,"f"}},
    [273103]={{"Charlga Razorflank","Razorfen Kraul",13.79,"f"}},
    [273105]={{"Commander Springvale","Shadowfang Keep",5.56,"f"}},
    [273106]={{"Shadetooth","Excavation Site: Wetlands",15,"f"}},
    [273112]={{"Ras Frostwhisperer","Scholomance",11.11,"f"}},
    [273113]={{"Golem Lord Argelmach","Blackrock Depths",10,"f"}},
    [273141]={{"Gelihast","Blackfathom Deeps",11.11,"f"}},
    [274049]={{"Crowd Pummeler 9-60","Gnomeregan",40.74,"f"}},
}

TB.CURRENCY_ITEMS = {
    [13517]=true, [22729]=true, [249476]=true, [249477]=true, [249478]=true, [249479]=true, [249480]=true, [249481]=true, [249482]=true, [249483]=true,
    [249484]=true, [249485]=true, [249486]=true, [249489]=true, [249493]=true, [249494]=true, [249495]=true, [249496]=true, [249502]=true, [249503]=true,
    [249504]=true, [249505]=true, [249506]=true, [249507]=true, [249508]=true, [249509]=true, [249510]=true, [249525]=true, [249526]=true, [249529]=true,
    [249530]=true, [249532]=true, [249534]=true, [249535]=true, [249536]=true, [249537]=true, [249538]=true, [249539]=true, [249885]=true, [249886]=true,
    [249887]=true, [249888]=true, [249889]=true, [249890]=true, [250364]=true, [250365]=true, [250367]=true, [250369]=true, [250371]=true, [250372]=true,
    [250373]=true, [250374]=true, [250376]=true, [250377]=true, [250378]=true, [250379]=true, [250381]=true, [250383]=true, [250384]=true, [250386]=true,
    [250387]=true, [250388]=true, [250978]=true, [250979]=true, [250981]=true, [250984]=true, [250985]=true, [250987]=true, [250990]=true, [250993]=true,
    [250994]=true, [250995]=true, [250997]=true, [250998]=true, [251355]=true, [251356]=true, [251357]=true, [251358]=true, [251359]=true, [251360]=true,
    [251361]=true, [251362]=true, [251363]=true, [251364]=true, [251365]=true, [251366]=true, [251367]=true, [251368]=true, [251369]=true, [251370]=true,
    [251371]=true, [251372]=true, [251373]=true, [251374]=true, [251375]=true, [251376]=true, [251377]=true, [251378]=true, [251379]=true, [251380]=true,
    [251381]=true, [251382]=true, [251383]=true, [251384]=true, [251390]=true, [251413]=true, [251414]=true, [251415]=true, [251416]=true, [251417]=true,
    [251418]=true, [251419]=true, [251420]=true, [251421]=true, [251422]=true, [251423]=true, [251424]=true, [251425]=true, [251426]=true, [251427]=true,
    [251428]=true, [251429]=true, [251430]=true, [251431]=true, [251432]=true, [251433]=true, [251434]=true, [251435]=true, [251436]=true, [251437]=true,
    [251447]=true, [251448]=true, [251449]=true, [251458]=true, [251465]=true, [251466]=true, [251471]=true, [252765]=true, [252766]=true, [252767]=true,
    [252768]=true, [252769]=true, [252770]=true, [252777]=true, [252778]=true, [252779]=true, [252780]=true, [252781]=true, [252782]=true, [252786]=true,
    [252787]=true, [252788]=true, [252789]=true, [252790]=true, [252791]=true, [252798]=true, [252799]=true, [252800]=true, [252801]=true, [252802]=true,
    [252803]=true, [252805]=true, [252806]=true, [252807]=true, [252808]=true, [252809]=true, [252810]=true, [252820]=true, [252821]=true, [252822]=true,
    [252823]=true, [252824]=true, [252825]=true, [252833]=true, [252834]=true, [252836]=true, [252837]=true, [252838]=true, [252839]=true, [252840]=true,
    [252841]=true, [252842]=true, [252848]=true, [252849]=true, [252850]=true, [252851]=true, [252852]=true, [252853]=true, [252854]=true, [252855]=true,
    [252856]=true, [252857]=true, [252860]=true, [252861]=true, [252862]=true, [252863]=true, [252864]=true, [252872]=true, [252873]=true, [252874]=true,
    [252875]=true, [252876]=true, [252900]=true, [252901]=true, [252902]=true, [252903]=true, [252904]=true, [252905]=true, [252906]=true, [252907]=true,
    [252910]=true, [252911]=true, [252912]=true, [252913]=true, [252922]=true, [252923]=true, [252924]=true, [252925]=true, [252941]=true, [253890]=true,
    [253892]=true, [253894]=true, [253896]=true, [253898]=true, [253900]=true, [253914]=true, [253916]=true, [253918]=true, [253920]=true, [253922]=true,
    [253924]=true, [253926]=true, [253928]=true, [253930]=true, [253932]=true, [253934]=true, [253936]=true, [253950]=true, [253952]=true, [253954]=true,
    [253956]=true, [253958]=true, [253960]=true, [253962]=true, [253964]=true, [253966]=true, [253968]=true, [253970]=true, [253972]=true, [253974]=true,
    [253988]=true, [253990]=true, [253992]=true, [253994]=true, [253996]=true, [253998]=true, [254024]=true, [254026]=true, [254028]=true, [254030]=true,
    [254032]=true, [254036]=true, [254050]=true, [254052]=true, [254054]=true, [254056]=true, [254058]=true, [254060]=true, [254062]=true, [254064]=true,
    [254066]=true, [254068]=true, [254070]=true, [254072]=true, [254080]=true, [254082]=true, [254084]=true, [254086]=true, [254088]=true, [254090]=true,
    [254092]=true, [254108]=true, [254110]=true, [254112]=true, [254114]=true, [254116]=true, [254118]=true, [254134]=true, [254682]=true, [264201]=true,
    [264202]=true, [264203]=true, [264204]=true, [264205]=true, [264206]=true, [264209]=true, [264211]=true, [264216]=true, [264217]=true, [264220]=true,
    [264232]=true, [264234]=true, [264235]=true, [264237]=true, [269901]=true, [269903]=true, [273952]=true, [273953]=true, [273954]=true, [273955]=true,
    [273956]=true, [273957]=true, [273958]=true, [273959]=true, [273960]=true, [273961]=true, [273962]=true, [273963]=true, [273964]=true, [273965]=true,
    [273966]=true, [273967]=true, [273968]=true, [273969]=true, [273970]=true, [273971]=true, [273972]=true, [273973]=true, [273974]=true, [273975]=true,
    [273976]=true, [273977]=true, [273978]=true, [273979]=true, [273980]=true, [273981]=true, [273982]=true, [273983]=true, [273984]=true, [273985]=true,
    [273986]=true, [273987]=true, [273988]=true, [273989]=true, [273990]=true, [273991]=true, [273992]=true, [273993]=true, [273994]=true, [273995]=true,
    [273996]=true, [273997]=true, [273998]=true, [273999]=true, [274000]=true, [274001]=true, [274002]=true, [274003]=true, [274004]=true, [274005]=true,
    [274006]=true, [274007]=true, [274008]=true, [274009]=true, [274010]=true, [274011]=true, [274012]=true, [274013]=true, [274014]=true, [274015]=true,
    [274016]=true, [274017]=true, [274018]=true, [274019]=true, [274393]=true, [274394]=true, [274398]=true, [274399]=true, [274401]=true, [274415]=true,
    [274424]=true, [274491]=true, [276542]=true, [276543]=true, [276544]=true, [276545]=true, [280321]=true, [280322]=true, [280323]=true, [280325]=true,
    [280326]=true, [280327]=true, [280328]=true, [285285]=true, [285286]=true, [285287]=true, [285288]=true, [285289]=true, [285290]=true, [285291]=true,
    [289560]=true,
}

TB.CLOSED_INSTANCES = {
    ["Blackwing Lair"]=true,
    ["Molten Core"]=true,
    ["Naxxramas"]=true,
    ["Ruins of Ahn'Qiraj"]=true,
    ["Temple of Ahn'Qiraj"]=true,
    ["Zul'Gurub"]=true,
}

----------------------------------------------------------------------
-- Legal notices and data attribution:
-- QuestieDB (GPL-3.0, https://github.com/Questie/Questie), read through its public APIs on Forever 1.60.1.71346, 2026-12-15.
-- Data: ForeverDB.net (https://foreverdb.net), build 1.60.1.71346. Reuse requires this credit: see NOTICE.txt (GPL-3.0 section 7(b)).
-- ForeverDB/CMaNGOS facts are GPL-3.0 with the attribution term reproduced in NOTICE.txt.
-- Supplementary vendor, quest and drop reports from ProfessionMaster and ItemTree PlayerSources (unverified).
-- ForeverDB files read: Items.lua, NPCs.lua (vendors), QuestGuide.lua (quest rewards), Loot.lua + Raids.lua (closed raids).
-- Vendor and object lines of teaching items no other source covers: OneForAll 6.16.1 by Smoergi (GPL-3.0-or-later).
-- Data from ForeverDB.net (https://foreverdb.net). This file is distributed under GPL-3.0 with that attribution.
----------------------------------------------------------------------
