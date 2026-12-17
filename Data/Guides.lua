----------------------------------------------------------------------
-- Toolbox - Leveling route catalogue.
-- Step = { first, last, spell, crafts, learn = STARTER|TRAINER|VENDOR|QUEST|DROP|NEW, learnAt, pattern, where, note } or a
-- gathering band { first, last, gather = true, name, zone, note }. Reagents come from TB.CATALOG, crafts are estimates.
-- pattern IDs resolved from the client tables (yellow/grey equal the page), page texts kept with the developer notes.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L

TB.GUIDES = {}

TB.GUIDES.ALCHEMY = {
    intro = L["No more healing potions. Elixirs carry you instead. Forever took the healing potion ladder away from Alchemy and handed it to First Aid. What is left is still the cheapest crafting profession to level, and every step comes from your trainer: elixirs and mana potions from 1 to 200, Catseye Draught to 250, a few Stonescale Oils, then the new Major Discolored Healing Potion to finish."],
    tips = {
        L["Buy vials in bulk from any alchemy supplier before you start: the route eats 168 Empty Vials, 133 Leaded and 45 Crystal."],
        L["Stranglekelp is the herb people forget: you need 92 of it for the mana potions between 120 and 200."],
        L["Catseye Draught takes 74 Goldthorn and 74 Fadeleaf from 200 to 250. The last step needs 45 Plaguebloom and 45 Murloc Eyes, so keep the eyes you loot on the way up."],
        L["Minor through Major Healing Potion moved to First Aid; Alchemy keeps a Discolored Healing Potion line that uses Murloc Eyes."],
        L["Elixir of Minor Defense now takes Silverleaf, Peacebloom and a vial; Minor Arcane Elixir and Elixir of Minor Force are new starters that go grey at 15."],
        L["Five recipes need a camp Fermenter; the flasks need a dungeon Alchemy Lab, which the camp Alchemy Laboratory does not provide."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Camp objects: Mana Well at 20, Fermenter at 140, Alchemy Laboratory at 300 (needs a Blueprint from a dungeon boss)."],
        L["Pairs well with Herbalism."],
    },
    steps = {
        { first = 1, last = 64, spell = 7183, crafts = 65, learn = "STARTER" },
        { first = 64, last = 92, spell = 2334, crafts = 31, learn = "TRAINER", learnAt = 50 },
        { first = 92, last = 120, spell = 3171, crafts = 28, learn = "TRAINER", learnAt = 90 },
        { first = 120, last = 160, spell = 3173, crafts = 44, learn = "TRAINER", learnAt = 120 },
        { first = 160, last = 200, spell = 3452, crafts = 48, learn = "TRAINER", learnAt = 160 },
        { first = 200, last = 250, spell = 12609, crafts = 74, learn = "TRAINER", learnAt = 200 },
        { first = 250, last = 257, spell = 17551, crafts = 11, learn = "TRAINER", learnAt = 250 },
        { first = 257, last = 300, spell = 1231583, crafts = 45, learn = "TRAINER", learnAt = 250 },
    },
}

TB.GUIDES.BLACKSMITHING = {
    intro = L["Forever made Blacksmithing the hungriest route in the game. Plans, stones and weightstones all moved about 25 points down the skill ladder: you learn them sooner and they go grey sooner, and every stone past Rough only gives skill for 10 to 15 points. The route does 1 to 82 almost for free on Rough Stone. After that you are feeding bars into gear at an anvil, and from 245 the Imperial Plate quest plans take most of the Thorium you will ever mine."],
    tips = {
        L["Take Mining with it. Buying 1,608 Thorium and 650 Mithril Bars on a launch auction house is how guilds go bankrupt."],
        L["The Imperial Plate Bracers, Boots and Leggings plans are quest rewards, learned at 245, 270 and 280. Do the quests early so the plans are waiting when you get there."],
        L["Every armour step needs an anvil and a Blacksmith Hammer (trade suppliers) in your bags. The stones and weightstones need neither."],
        L["Keep the Imperial pieces you make: they vendor, disenchant or go on alts."],
        L["Coarse, Heavy, Solid and Dense stones are learned 25 points earlier than in Classic; older plate and mail plans moved down about 25 points."],
        L["Sixty-three plans need a Master Forge (a camp station from dungeons) and a few the Black Anvil in Blackrock Depths; none of them is in the route."],
        L["Camp objects: Sharpening Wheel at 20, Anvil at 140, Master Forge at 300."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Pairs well with Mining."],
    },
    steps = {
        { first = 1, last = 25, spell = 2660, crafts = 26, learn = "STARTER" },
        { first = 25, last = 82, spell = 3320, crafts = 118, learn = "TRAINER", learnAt = 25 },
        { first = 82, last = 100, spell = 2668, crafts = 18, learn = "TRAINER", learnAt = 80, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 100, last = 119, spell = 3337, crafts = 35, learn = "TRAINER", learnAt = 100 },
        { first = 119, last = 140, spell = 2672, crafts = 27, learn = "TRAINER", learnAt = 95, note = L["At an Anvil; Blacksmith Hammer in your bags. Make the 54 Coarse Grinding Stones first."] },
        { first = 140, last = 175, spell = 3501, crafts = 38, learn = "TRAINER", learnAt = 140, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 175, last = 185, spell = 9918, crafts = 30, learn = "TRAINER", learnAt = 175 },
        { first = 185, last = 196, spell = 7223, crafts = 15, learn = "TRAINER", learnAt = 160, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 196, last = 208, spell = 9928, crafts = 14, learn = "TRAINER", learnAt = 180, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 208, last = 225, spell = 9959, crafts = 17, learn = "TRAINER", learnAt = 205, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 225, last = 235, spell = 16640, crafts = 17, learn = "TRAINER", learnAt = 225 },
        { first = 235, last = 245, spell = 9968, crafts = 21, learn = "TRAINER", learnAt = 210, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 245, last = 274, spell = 16649, crafts = 32, learn = "QUEST", learnAt = 245, pattern = 12690, where = L["Quest: Imperial Plate Bracer"], note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 274, last = 295, spell = 16657, crafts = 22, learn = "QUEST", learnAt = 270, pattern = 12700, where = L["Quest: Imperial Plate Boots"], note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 295, last = 300, spell = 16730, crafts = 5, learn = "QUEST", learnAt = 280, pattern = 12715, where = L["Quest: Imperial Plate Leggings"], note = L["At an Anvil; Blacksmith Hammer in your bags."] },
    },
}

TB.GUIDES.ENCHANTING = {
    intro = L["Enchanting got the kindest treatment of any profession. You start knowing a Runed Copper Rod and a bracer enchant that costs one Mote of Magic, 10 copper from any enchanting supplier, and the enchant is a guaranteed point all the way to 20. Most later formulas need half the dust they did in Classic and their colours did not move. You still need a steady supply of greens to disenchant, and that is the real cost."],
    tips = {
        L["Make your Runed Copper Rod first: everything in the route needs it in your bags. Then buy 23 Mote of Magic from the enchanting supplier for the rod and the bracer enchant, and enchant your own bracers over and over."],
        L["Disenchant every green you do not need from the start. Disenchanting is a guaranteed point to 20 and can still give one up to 60. The route wants 175 Strange Dust, 66 Soul Dust, 127 Vision Dust and 174 Dream Dust."],
        L["Every enchant needs the matching runed rod in your bags: Copper to start, Silver from 100, Golden from 150, Truesilver from 200. The Silver, Golden and Truesilver Rods come from a blacksmith or the auction house; have them ready by 130, 160 and 210."],
        L["Greater Stamina on shields is a vendor formula. Buy it before 278."],
        L["Forever halved the early formulas: Lesser Stamina on chest is 1 dust and 1 essence, Minor Protection on cloak is 2 dust. Minor Health enchants are now Inferior Stamina."],
        L["Ten formulas need an Arcane Forge (camp station) and four the Black Forge in Blackrock Depths; none is in the route."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Camp objects: Enchanted Lute at 20, Arcane Salvager at 140, Arcane Forge at 300."],
        L["Pairs well with Tailoring."],
    },
    steps = {
        { first = 1, last = 2, spell = 7421, crafts = 1, learn = "STARTER", note = L["Make one and keep it in your bags: the recipes that follow need it as a tool."] },
        { first = 2, last = 23, spell = 7418, crafts = 22, learn = "STARTER" },
        { first = 23, last = 85, spell = 7420, crafts = 66, learn = "TRAINER", learnAt = 15 },
        { first = 85, last = 130, spell = 7771, crafts = 53, learn = "TRAINER", learnAt = 70 },
        { first = 130, last = 131, spell = 7795, crafts = 1, learn = "TRAINER", learnAt = 100, note = L["Make one and keep it in your bags: the recipes that follow need it as a tool."] },
        { first = 131, last = 160, spell = 13501, crafts = 30, learn = "TRAINER", learnAt = 130 },
        { first = 160, last = 161, spell = 13628, crafts = 1, learn = "TRAINER", learnAt = 150, note = L["Make one and keep it in your bags: the recipes that follow need it as a tool."] },
        { first = 161, last = 193, spell = 13637, crafts = 35, learn = "TRAINER", learnAt = 160 },
        { first = 193, last = 210, spell = 13661, crafts = 19, learn = "TRAINER", learnAt = 180 },
        { first = 210, last = 211, spell = 13702, crafts = 1, learn = "TRAINER", learnAt = 200, note = L["Make one and keep it in your bags: the recipes that follow need it as a tool."] },
        { first = 211, last = 266, spell = 13815, crafts = 107, learn = "TRAINER", learnAt = 210 },
        { first = 266, last = 278, spell = 13939, crafts = 18, learn = "TRAINER", learnAt = 240 },
        { first = 278, last = 300, spell = 20017, crafts = 26, learn = "VENDOR", learnAt = 265, pattern = 16217 },
    },
}

TB.GUIDES.ENGINEERING = {
    intro = L["Engineering is the crafting profession Forever changed least: two recipes moved a few points and everything else kept its Classic colours, so this route looks like a Classic one. It lives on stone: blasting powder at every tier, bombs and parts in between, a Mithril slug and Gyro-Shot grind from 210 to 275, and Thorium Tubes from a vendor schematic to finish."],
    tips = {
        L["Mining is close to mandatory: this route needs 400 Solid Stone and 54 Rough Stone on top of the bars."],
        L["Craft all 173 Solid Blasting Powder you need at 175 while it still gives skill, then bank them for the slugs and Gyro-Shots."],
        L["Thorium Tube is a vendor schematic. Pick it up before you reach 275."],
        L["Bombs, triggers and slugs need an anvil and a Blacksmith Hammer, and from 190 an Arclight Spanner too. Make the spanner when you learn it at 50 and keep it."],
        L["Skill-up colours match Classic on every Engineering recipe except Goblin Jumper Cables and Pet Bombling. Nineteen schematics need an Anarchist's Workbench (camp station); none is in the route."],
        L["Rough Dynamite needs one Rough Blasting Powder instead of two; EZ-Thro Dynamite takes new vendor parts (EZ-Thro Wrap, Fireproof Fuse)."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Pairs well with Mining."],
    },
    steps = {
        { first = 1, last = 30, spell = 3918, crafts = 33, learn = "STARTER" },
        { first = 30, last = 54, spell = 3922, crafts = 28, learn = "TRAINER", learnAt = 30, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 54, last = 75, spell = 3923, crafts = 27, learn = "TRAINER", learnAt = 30, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 75, last = 93, spell = 3929, crafts = 25, learn = "TRAINER", learnAt = 75 },
        { first = 93, last = 125, spell = 3973, crafts = 38, learn = "TRAINER", learnAt = 90 },
        { first = 125, last = 141, spell = 3945, crafts = 31, learn = "TRAINER", learnAt = 125 },
        { first = 141, last = 160, spell = 3950, crafts = 25, learn = "TRAINER", learnAt = 140, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 160, last = 170, spell = 3958, crafts = 14, learn = "TRAINER", learnAt = 160, note = L["At an Anvil; Blacksmith Hammer in your bags."] },
        { first = 170, last = 175, spell = 3961, crafts = 6, learn = "TRAINER", learnAt = 170, note = L["At an Anvil; Blacksmith Hammer in your bags. Make the 6 Gold Power Cores first."] },
        { first = 175, last = 190, spell = 12585, crafts = 27, learn = "TRAINER", learnAt = 175, note = L["Keep crafting to 173 Solid Blasting Powder for the later steps."] },
        { first = 190, last = 200, spell = 3967, crafts = 12, learn = "TRAINER", learnAt = 190, note = L["At an Anvil; Blacksmith Hammer and Arclight Spanner in your bags."] },
        { first = 200, last = 210, spell = 12591, crafts = 12, learn = "TRAINER", learnAt = 200, note = L["At an Anvil; Blacksmith Hammer and Arclight Spanner in your bags."] },
        { first = 210, last = 245, spell = 12596, crafts = 80, learn = "TRAINER", learnAt = 210, note = L["At an Anvil; Blacksmith Hammer and Arclight Spanner in your bags."] },
        { first = 245, last = 275, spell = 12621, crafts = 54, learn = "TRAINER", learnAt = 245, note = L["At an Anvil; Blacksmith Hammer and Arclight Spanner in your bags."] },
        { first = 275, last = 300, spell = 19795, crafts = 26, learn = "VENDOR", learnAt = 275, pattern = 16047, note = L["At an Anvil; Blacksmith Hammer and Arclight Spanner in your bags."] },
    },
}

TB.GUIDES.LEATHERWORKING = {
    intro = L["Most Leatherworking patterns moved 15 to 25 points down the skill ladder, so you learn them sooner and they go grey sooner, and the leather conversions only give skill for a few points. The route changes recipe 17 times. Light Armor Kits take you from 1 to 48 for a stack of Light Leather. From 253 it finishes on three vendor patterns: Wicked Leather Gauntlets, Runic Leather Headband from Jase Farlane in the Eastern Plaguelands, and Heavy Scorpid Helm from Zannok Hidepiercer in Silithus."],
    tips = {
        L["Skinning pays for this entirely. The route needs 544 Thick Leather, 212 Light and 778 Rugged."],
        L["The Wild Leather patterns are quest rewards in Feralas. Do that chain before 205 or you will be buying worse patterns."],
        L["Buy salt from any leatherworking supplier. You need 100 for the cured hides."],
        L["Raptor Hide Belt needs 60 Raptor Hides. Its pattern is sold in Hillsbrad Foothills and the Arathi Highlands."],
        L["The last step needs 180 Heavy Scorpid Scales, skinned from high-level scorpids. Start saving them when you skin in Silithus or the Burning Steppes."],
        L["Medium and Heavy Leather conversions give skill for 10 points after you learn them and Thick Leather for 5. Rugged Leather is grey at once."],
        L["Camp objects: Tanning Rack at 140 and Sewing Machine at 300. 48 patterns need the rack and 90 the machine, so none of those is in the route."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Pairs well with Skinning."],
    },
    steps = {
        { first = 1, last = 48, spell = 2152, crafts = 56, learn = "STARTER" },
        { first = 48, last = 75, spell = 3756, crafts = 28, learn = "TRAINER", learnAt = 40 },
        { first = 75, last = 100, spell = 3817, crafts = 31, learn = "TRAINER", learnAt = 75 },
        { first = 100, last = 105, spell = 3763, crafts = 12, learn = "TRAINER", learnAt = 55 },
        { first = 105, last = 125, spell = 3768, crafts = 20, learn = "TRAINER", learnAt = 105 },
        { first = 125, last = 141, spell = 3818, crafts = 19, learn = "TRAINER", learnAt = 125 },
        { first = 141, last = 151, spell = 3780, crafts = 11, learn = "TRAINER", learnAt = 125 },
        { first = 151, last = 165, spell = 4097, crafts = 15, learn = "VENDOR", learnAt = 140, pattern = 13288, where = L["Sold by Daggerspine Shorestalker (Hillsbrad Foothills), Androd Fadran (Arathi Highlands)"] },
        { first = 165, last = 187, spell = 7156, crafts = 23, learn = "TRAINER", learnAt = 165 },
        { first = 187, last = 207, spell = 10487, crafts = 26, learn = "TRAINER", learnAt = 175 },
        { first = 207, last = 221, spell = 10529, crafts = 15, learn = "QUEST", learnAt = 195, pattern = 8403, where = L["Quest reward, Feralas"] },
        { first = 221, last = 225, spell = 10548, crafts = 4, learn = "TRAINER", learnAt = 205 },
        { first = 225, last = 242, spell = 19058, crafts = 36, learn = "TRAINER", learnAt = 225 },
        { first = 242, last = 253, spell = 10572, crafts = 13, learn = "QUEST", learnAt = 225, pattern = 8407, where = L["Quest reward, Feralas"] },
        { first = 253, last = 265, spell = 19049, crafts = 16, learn = "VENDOR", learnAt = 235, pattern = 15725 },
        { first = 265, last = 289, spell = 19082, crafts = 25, learn = "VENDOR", learnAt = 265, pattern = 15756, where = L["Sold by Jase Farlane (Eastern Plaguelands)"] },
        { first = 289, last = 300, spell = 19088, crafts = 15, learn = "VENDOR", learnAt = 270, pattern = 15762, where = L["Sold by Zannok Hidepiercer (Silithus)"] },
    },
}

TB.GUIDES.TAILORING = {
    intro = L["Tailoring is still the most expensive profession to level in Forever. Almost every pattern moved 20 to 35 points down the skill ladder. Past 250 most patterns need a Spinning Wheel or a Loom (camp stations). Without one, the only pattern you can count on is Runecloth Cuffs from Pexmit in Mount Hyjal, so the route grinds it deep into green and asks for about 3,300 Runecloth. Level it alongside your character and keep every scrap."],
    tips = {
        L["Do not sell cloth while levelling."],
        L["Buy the three vendor patterns as you pass: Azure Silk Cloak, Runecloth Gloves from Qia in Winterspring, Runecloth Cuffs from Pexmit in Mount Hyjal."],
        L["The last eight points use Earthenweave Crown, whose pattern source is unknown; with a Loom or Spinning Wheel in camp the Venomspew and Mooncloth patterns finish it instead."],
        L["World-drop patterns such as Runecloth Shoulders also work, more slowly."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Camp objects: Spinning Wheel at 140, Loom at 300; none of the route's patterns needs one."],
        L["Pairs well with Enchanting."],
    },
    steps = {
        { first = 1, last = 27, spell = 2963, crafts = 26, learn = "STARTER" },
        { first = 27, last = 76, spell = 8776, crafts = 70, learn = "TRAINER", learnAt = 15 },
        { first = 76, last = 100, spell = 2402, crafts = 33, learn = "TRAINER", learnAt = 55 },
        { first = 100, last = 116, spell = 3839, crafts = 19, learn = "TRAINER", learnAt = 100 },
        { first = 116, last = 120, spell = 3848, crafts = 6, learn = "TRAINER", learnAt = 85 },
        { first = 120, last = 135, spell = 8760, crafts = 17, learn = "TRAINER", learnAt = 120 },
        { first = 135, last = 140, spell = 3871, crafts = 5, learn = "TRAINER", learnAt = 135 },
        { first = 140, last = 148, spell = 3865, crafts = 9, learn = "TRAINER", learnAt = 140 },
        { first = 148, last = 164, spell = 8786, crafts = 17, learn = "VENDOR", learnAt = 140, pattern = 7089 },
        { first = 164, last = 178, spell = 8791, crafts = 16, learn = "TRAINER", learnAt = 150 },
        { first = 178, last = 193, spell = 12048, crafts = 17, learn = "TRAINER", learnAt = 170 },
        { first = 193, last = 210, spell = 12065, crafts = 18, learn = "TRAINER", learnAt = 190 },
        { first = 210, last = 214, spell = 18401, crafts = 7, learn = "TRAINER", learnAt = 205 },
        { first = 214, last = 225, spell = 12065, crafts = 22, learn = "TRAINER", learnAt = 190 },
        { first = 225, last = 233, spell = 18402, crafts = 10, learn = "TRAINER", learnAt = 210 },
        { first = 233, last = 250, spell = 18417, crafts = 18, learn = "VENDOR", learnAt = 230, pattern = 14481, where = L["Sold by Qia, Winterspring"] },
        { first = 250, last = 292, spell = 1257487, crafts = 80, learn = "VENDOR", learnAt = 250, pattern = 254124, where = L["Sold by Pexmit, Mount Hyjal"] },
        { first = 292, last = 300, spell = 1257494, crafts = 27, learn = "NEW", learnAt = 260, pattern = 254138, where = L["Pattern source not found yet"] },
    },
}

TB.GUIDES.MINING = {
    intro = L["Mining nodes need the same skill they did in Classic, so the route is the old zone ladder. What changed is smelting: Tin goes grey at 75, Iron at 140, and Mithril and Thorium are grey the moment you learn them. Plan on getting nearly every point from nodes."],
    tips = {
        L["Carry a Mining Pick (any trade supplier) in your bags. Nodes do not wait while you run back to a vendor."],
        L["Smelt Copper, Bronze, Silver and Gold while they are still orange, yellow or green for a few free points. Iron barely helps, and Steel, Mithril, Truesilver, Dark Iron, Thorium and Azerothium give no skill: smelt those for the bars only."],
        L["Gold at 155 and Truesilver at 230 are rare spawns on Iron and Mithril routes. Take them when you see them."],
        L["Node skills match Classic: Copper 1, Tin 65, Silver 75, Iron 125, Gold 155, Mithril 175, Truesilver 230, Small Thorium 245, Rich Thorium 275."],
        L["New at the top: Pitchblende smelts into Azerothium Bars at 275, Heavy Thorium Ore smelts at 300."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Pairs well with Blacksmithing and Engineering."],
    },
    steps = {
        { first = 1, last = 65, gather = true, name = L["Copper Veins"], zone = L["Alliance: Elwynn Forest, Dun Morogh, Darkshore, Teldrassil, Zephras Isle; Horde: Durotar, Mulgore, Tirisfal Glades, Zephras Isle"], note = L["Keep a Mining Pick in your bags."] },
        { first = 1, last = 25, spell = 2657, crafts = 24, learn = "STARTER" },
        { first = 65, last = 125, gather = true, name = L["Tin + Silver Veins"], zone = L["Alliance: Loch Modan, Westfall, Redridge Mountains; Horde: The Barrens, Silverpine Forest, Stonetalon Mountains"], note = L["Keep mining Copper until Tin turns orange at 65."] },
        { first = 65, last = 70, spell = 3304, crafts = 17, learn = "TRAINER", learnAt = 65 },
        { first = 65, last = 75, spell = 2659, crafts = 12, learn = "TRAINER", learnAt = 65 },
        { first = 75, last = 100, spell = 2658, crafts = 25, learn = "TRAINER", learnAt = 75 },
        { first = 125, last = 175, gather = true, name = L["Iron + Gold Veins"], zone = L["Alliance: Arathi Highlands, Wetlands, Stranglethorn Vale; Horde: Arathi Highlands, Thousand Needles, Desolace"], note = L["Gold Veins need 155."] },
        { first = 125, last = 130, spell = 3307, crafts = 5, learn = "TRAINER", learnAt = 125 },
        { first = 155, last = 170, spell = 3308, crafts = 15, learn = "TRAINER", learnAt = 155 },
        { first = 175, last = 245, gather = true, name = L["Mithril + Truesilver Deposits"], zone = L["Alliance: Badlands, The Hinterlands, Searing Gorge; Horde: Badlands, Tanaris, Feralas"], note = L["Truesilver needs 230."] },
        { first = 245, last = 275, gather = true, name = L["Small Thorium Veins"], zone = L["Alliance: Un'Goro Crater, Burning Steppes, Western Plaguelands; Horde: Un'Goro Crater, Felwood, Silithus"], note = L["Small Thorium needs 245."] },
        { first = 275, last = 300, gather = true, name = L["Rich Thorium Veins"], zone = L["Alliance: Un'Goro Crater, Eastern Plaguelands, Winterspring; Horde: Un'Goro Crater, Winterspring, Mount Hyjal"], note = L["Rich Thorium needs 275."] },
    },
}

TB.GUIDES.HERBALISM = {
    intro = L["Same herbs, same skill. Pick everything. Every herb needs the skill it needed in Classic, checked against the Forever tooltips, so you can level Herbalism by questing and picking whatever you pass. The route is the zone order that keeps a yellow or orange herb in front of you the whole way."],
    tips = {
        L["Herb skill: Peacebloom and Silverleaf 1, Earthroot 15, Mageroyal 50, Briarthorn 70, Stranglekelp 85, Bruiseweed 100, Wild Steelbloom 115, Grave Moss 120, Kingsblood 125, Liferoot 150, Fadeleaf 160, Goldthorn 170, Khadgar's Whisker 185, Wintersbite 195, Firebloom 205, Purple Lotus 210, Arthas' Tears 220, Sungrass 230, Blindweed 235, Ghost Mushroom 245, Gromsblood 250, Golden Sansam 260, Dreamfoil 270, Mountain Silversage 280, Plaguebloom 285, Icecap 290, Black Lotus 300."],
        L["Herbalism needs no tool. Train it the moment you leave your starting area."],
        L["Track Herbs is free and permanent. Turn it on and keep it on."],
        L["Sell early herbs rather than hoarding them unless you are levelling Alchemy."],
        L["Forever: Natural Talent gives resistance to all schools of magic, scaling with skill; some dead creatures can be herbed; specialize toward rare lotus or raw volume."],
        L["Camp object: Incense Candle at 20, an Intellect buff."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Pairs well with Alchemy."],
    },
    steps = {
        { first = 1, last = 50, gather = true, name = L["Peacebloom, Silverleaf, Earthroot"], zone = L["Alliance: Elwynn Forest, Dun Morogh, Teldrassil; Horde: Durotar, Mulgore, Tirisfal Glades, The Barrens"] },
        { first = 50, last = 100, gather = true, name = L["Mageroyal, Briarthorn, Stranglekelp"], zone = L["Alliance: Westfall, Loch Modan, Darkshore; Horde: The Barrens, Silverpine Forest"] },
        { first = 100, last = 150, gather = true, name = L["Bruiseweed, Wild Steelbloom, Grave Moss, Kingsblood"], zone = L["Alliance: Wetlands, Redridge Mountains, Duskwood; Horde: Stonetalon Mountains, Hillsbrad Foothills, Ashenvale"] },
        { first = 150, last = 205, gather = true, name = L["Liferoot, Fadeleaf, Goldthorn, Khadgar's Whisker, Wintersbite"], zone = L["Alliance: Arathi Highlands, Stranglethorn Vale, Alterac Mountains, Riverglades; Horde: Arathi Highlands, Stranglethorn Vale, Dustwallow Marsh, Riverglades"] },
        { first = 205, last = 230, gather = true, name = L["Firebloom, Purple Lotus, Arthas' Tears"], zone = L["Alliance: Badlands, Searing Gorge, The Hinterlands; Horde: Tanaris, Feralas, Azshara"] },
        { first = 230, last = 270, gather = true, name = L["Sungrass, Blindweed, Ghost Mushroom, Gromsblood, Golden Sansam"], zone = L["Alliance: The Hinterlands, Swamp of Sorrows, Blasted Lands; Horde: Feralas, Felwood, Un'Goro Crater"] },
        { first = 270, last = 300, gather = true, name = L["Dreamfoil, Mountain Silversage, Plaguebloom, Icecap"], zone = L["Alliance: Un'Goro Crater, Western Plaguelands, Eastern Plaguelands, Mount Hyjal; Horde: Un'Goro Crater, Felwood, Winterspring, Mount Hyjal"] },
    },
}

TB.GUIDES.SKINNING = {
    intro = L["Skinning is the one profession you do not need a route for: if you skin every beast you kill while questing, you arrive at 60 with 300 skill. You can skin a mob of level L once your skill reaches L x 5 (above level 20), so 150 skill covers level 30 beasts and 300 covers everything."],
    tips = {
        L["Buy a Skinning Knife from a trade supplier and keep it in your bags."],
        L["Skin other players' kills too. Nobody minds and it is free skill."],
        L["Behind on skill? Farm one zone of beasts that are orange to you rather than questing ahead."],
        L["Skill needed: mob level x 5 above level 20, (level - 10) x 10 below it. 100 = level 20 beasts, 150 = 30, 200 = 40, 250 = 50, 300 = 60."],
        L["Beasts of the Wild: 5% increased damage to Beasts and Dragonkin while Skinning is trained (reported)."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Pairs well with Leatherworking."],
    },
    steps = {
        { first = 1, last = 75, gather = true, name = L["Light Leather, Ruined Leather Scraps"], zone = L["Alliance: Elwynn Forest, Dun Morogh, Westfall, Loch Modan; Horde: Durotar, Mulgore, The Barrens"], note = L["Skin everything you kill; keep a Skinning Knife."] },
        { first = 75, last = 150, gather = true, name = L["Light and Medium Leather"], zone = L["Alliance: Wetlands, Redridge Mountains, Duskwood; Horde: The Barrens, Stonetalon Mountains, Hillsbrad Foothills"], note = L["Level 15 to 30 beasts."] },
        { first = 150, last = 225, gather = true, name = L["Medium and Heavy Leather"], zone = L["Alliance: Arathi Highlands, Stranglethorn Vale, Desolace, Riverglades; Horde: Arathi Highlands, Stranglethorn Vale, Dustwallow Marsh, Riverglades"], note = L["Level 30 to 45 beasts. Stranglethorn raptors and tigers are the best farm."] },
        { first = 225, last = 300, gather = true, name = L["Thick and Rugged Leather"], zone = L["Alliance: Feralas, Tanaris, Un'Goro Crater, Winterspring; Horde: Feralas, Tanaris, Un'Goro Crater, Winterspring"], note = L["Level 45 to 60 beasts. Un'Goro devilsaurs and Winterspring bears finish it."] },
    },
}

TB.GUIDES.COOKING = {
    intro = L["Fish it, cook it, done by 60. Cooking colours did not change, and Cooking now unlocks camping, so everybody wants it. The route mixes meat you loot while questing (wolf, boar ribs, buzzard wings) with two fish recipes and finishes on Spotted Yellowtail from 225. Poached Sunscale Salmon, the old favourite for the last points, now needs an Iron Oven, a camp station, so it is out."],
    tips = {
        L["Charred Wolf Meat is a starter recipe: you know it from the start, and it carries you to 50 on 50 Stringy Wolf Meat."],
        L["Longjaw Mud Snapper, Lean Wolf Steak and Spotted Yellowtail are vendor recipes. Lean Wolf Steak is sold by Super-Seller 680 in Desolace and Spotted Yellowtail by Gikkix in Tanaris."],
        L["Lean Wolf Flank drops from wolves in the level 30s. Farm the 56 flanks while you quest through that bracket."],
        L["Level Fishing first or at the same time: every fish you catch is a Cooking skill-up waiting to happen."],
        L["Every step needs a Cooking Fire. Eighteen recipes need an Iron Oven (Poached Sunscale Salmon, Grilled Squid, Hot Smoked Bass, Lobster Stew and more); none of them is in the route."],
        L["Campfires come in tiers: Basic at 1, Journeyman at 90, Expert at 200 and an Iron Oven at 300."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Pairs well with Fishing."],
    },
    steps = {
        { first = 1, last = 50, spell = 2538, crafts = 50, learn = "STARTER", note = L["At a Cooking Fire."] },
        { first = 50, last = 101, spell = 7753, crafts = 53, learn = "VENDOR", learnAt = 50, pattern = 6328, note = L["At a Cooking Fire."] },
        { first = 101, last = 125, spell = 2546, crafts = 25, learn = "TRAINER", learnAt = 80, note = L["At a Cooking Fire."] },
        { first = 125, last = 178, spell = 15853, crafts = 56, learn = "VENDOR", learnAt = 125, pattern = 12227, where = L["Sold by Super-Seller 680, Desolace"], note = L["At a Cooking Fire."] },
        { first = 178, last = 225, spell = 4094, crafts = 49, learn = "TRAINER", learnAt = 175, note = L["At a Cooking Fire."] },
        { first = 225, last = 300, spell = 18238, crafts = 120, learn = "VENDOR", learnAt = 225, pattern = 13939, where = L["Sold by Gikkix, Tanaris"], note = L["At a Cooking Fire."] },
    },
}

TB.GUIDES.FIRST_AID = {
    intro = L["Bandages as always, plus the healing potions Alchemy lost. First Aid is still the cheapest skill to max: every step is cloth you already loot. Forever gives it the healing potion line from Alchemy, plus poultices and tourniquets, but those need herbs, spices and vials you have to buy, so the route is the bandage ladder you remember."],
    tips = {
        L["Keep 153 Linen, 144 Wool, 126 Silk, 92 Mageweave and 65 Runecloth back from the auction house."],
        L["Heavy Linen Bandage carries you from 40 to 80. With herbs to spare, Minor Healing Potion (Peacebloom, Mild Spices and a vial) is orange until 55 and makes a fine start instead."],
        L["Heavy Silk, Mageweave and Heavy Mageweave Bandage manuals come from Deneb Walker in Arathi and Balai Lok'Wein in Dustwallow Marsh."],
        L["Do the Triage quest at 225 (Theramore or Hammerfall); the Triage doctor then teaches the Runecloth bandages."],
        L["Minor to Major Healing Potion moved here from Alchemy, learned from 1 (Minor) to 290 (Major), made from herbs, spices and vials."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Camp objects: First Aid Kit at 20, Toxin Study at 140, Plague Doctor's Laboratory at 300."],
        L["Pairs well with any main profession: First Aid costs nothing but cloth."],
    },
    steps = {
        { first = 1, last = 40, spell = 3275, crafts = 41, learn = "STARTER" },
        { first = 40, last = 80, spell = 3276, crafts = 56, learn = "TRAINER", learnAt = 40 },
        { first = 80, last = 115, spell = 3277, crafts = 48, learn = "TRAINER", learnAt = 80 },
        { first = 115, last = 150, spell = 3278, crafts = 48, learn = "TRAINER", learnAt = 115 },
        { first = 150, last = 180, spell = 7928, crafts = 42, learn = "TRAINER", learnAt = 150 },
        { first = 180, last = 210, spell = 7929, crafts = 42, learn = "VENDOR", learnAt = 180, pattern = 16112, where = L["Sold by Deneb Walker, Arathi Highlands, and Balai Lok'Wein, Dustwallow Marsh"] },
        { first = 210, last = 240, spell = 10840, crafts = 42, learn = "VENDOR", learnAt = 210, pattern = 16113, where = L["Sold by Deneb Walker, Arathi Highlands, and Balai Lok'Wein, Dustwallow Marsh"] },
        { first = 240, last = 260, spell = 10841, crafts = 25, learn = "VENDOR", learnAt = 240, where = L["Sold by Deneb Walker, Arathi Highlands, and Balai Lok'Wein, Dustwallow Marsh"] },
        { first = 260, last = 300, spell = 18629, crafts = 65, learn = "TRAINER", learnAt = 260, note = L["Needs the Triage quest (Theramore or Hammerfall); the Triage doctor teaches it."] },
    },
}

TB.GUIDES.FISHING = {
    intro = L["Two books, one quest, a lot of standing still. Fishing works the way it did in Classic: every catch below your zone's cap is a skill point until it slows down around the cap. You need the Expert book from Booty Bay at 150 and Nat Pagle's quest at 225. Level it next to Cooking and every fish turns into a second skill-up."],
    tips = {
        L["Kit: a Fishing Pole from any fishing supplier; the Strong Fishing Pole (+5) is sold in Booty Bay and Ratchet. Lures: Nightcrawlers (+50, vendor), Bright Baubles (+75, vendor and engineering)."],
        L["Buy Nightcrawlers from any fishing supplier and keep one on at all times until 150."],
        L["Fish in the zone that matches your skill. Low zones cap out and slow you down; high zones make you miss catches."],
        L["Every raw fish on this route is a Cooking recipe. Bring Mild Spices."],
        L["Expert Fishing is a book from Old Man Heming in Booty Bay; Artisan is Nat Pagle's quest in Dustwallow Marsh."],
        L["Players report Fishing still needs character level 10 to train."],
        L["Camp objects: Fish Bowl at 20 (an all-stats buff), Fishing Rack at 140, Fishing Hut at 300."],
        L["Training ranks: Journeyman at 50, Expert at 125, Artisan at 200."],
        L["Pairs well with Cooking."],
    },
    steps = {
        { first = 1, last = 75, gather = true, name = L["Raw Brilliant Smallfish, Slitherskin Mackerel, Longjaw Mud Snapper"], zone = L["Alliance: Elwynn Forest, Dun Morogh, Teldrassil; Horde: Durotar, Mulgore, Tirisfal Glades"] },
        { first = 75, last = 150, gather = true, name = L["Longjaw Mud Snapper, Bristle Whisker Catfish"], zone = L["Alliance: Westfall, Loch Modan, Redridge Mountains; Horde: The Barrens, Silverpine Forest, Ashenvale"], note = L["Buy Expert Fishing from Old Man Heming in Booty Bay at 150."] },
        { first = 150, last = 225, gather = true, name = L["Bristle Whisker Catfish, Mithril Head Trout, Rockscale Cod"], zone = L["Alliance: Stranglethorn Vale, Desolace, Dustwallow Marsh; Horde: Stranglethorn Vale, Desolace, Dustwallow Marsh"], note = L["Do Nat Pagle's Artisan quest in Dustwallow Marsh at 225."] },
        { first = 225, last = 300, gather = true, name = L["Spotted Yellowtail, Sunscale Salmon, Nightfin Snapper"], zone = L["Alliance: Tanaris, Feralas, Azshara; Horde: Tanaris, Feralas, Azshara"], note = L["Un'Goro Crater (300) past 275; Winterspring, Silithus and Eastern Plaguelands are 425 zones: only with strong lures."] },
    },
}

----------------------------------------------------------------------
-- Legal notices and data attribution:
-- Gathering zone names checked against ForeverDB Data/Gather.lua (gathering spots seen in Forever); this file is
-- distributed under GPL-3.0 with that attribution.
-- Data: ForeverDB.net (https://foreverdb.net). Reuse requires this credit: see NOTICE.txt (GPL-3.0 section 7(b)).
----------------------------------------------------------------------
