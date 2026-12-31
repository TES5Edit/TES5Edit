# Request for Mod Authors using xEdit

If you share your mods on Nexus Mods and use xEdit as a major component in development, please consider donating a small share of your Donation Points (DP) to `ElminsterAU` to support the ongoing development of this tool. The recommended donation is ~10%.

xEdit is crucial to our shared modding community and your contribution - no matter the size - is invaluable and deeply appreciated.

# What's New in xEdit 4.1.5u?

## Improvements
* Morrowind: xDump reads Morrowind saves (.ess). A save named on the command line loads read-only after its masters, which it takes from the Data folder, and -dump and -check show its records: the save's changed versions of the masters' records, and the records only a save holds (quest states, creature and NPC states, the journal, the world map, player data, active spells and the rest) with their fields. A field that names a plugin record, such as an inventory item or a stolen item's owner, links to it.
* Morrowind: xDump shows what a save adds to the cells, references, scripts, topics, responses and regions it changes: an actor's health, attributes, skills, targets, selected spell and used powers, a reference's enabled state and script variables, a cell's fog of war, a topic's journal index and the speaker of a response. A saved actor named by its save ID (its base record's name followed by an eight-digit hexadecimal index, or PlayerSaveGame for the player) links to that base record, and where a reference's position is stored twice, the later one is its position and the earlier is shown beside it. xDump's -check no longer reports these as unexpected or missing.
* Morrowind: the editor's Saves mode opens a Morrowind save (.ess). Start xEdit with -tes3 -saves -view (or TES3Edit.exe -saves -view) and pick a save: it loads read-only after its masters, and the View tab shows the save's version of each record it changes as the rightmost column, with what only a save holds (an actor's health and skills, a cell's fog of war, a reference's script variables and the rest) in rows of their own. A saved actor named by its save ID compares as the base record it links to, so a base object the save did not change shows as Identical to Master. The save can not be edited or saved, and in Morrowind Compare To takes plugins only.
* Morrowind: Create Merged Patch works on Morrowind plugins in Edit mode. It merges leveled item and leveled creature lists, the inventories of containers, creatures and NPCs, faction relations, and the spells of races, birthsigns, creatures and NPCs, as it does for the other games: what a plugin changed against its own master counts, and where two plugins change one entry the later one wins. A leveled list's entry is told apart by its object and its level, an inventory's by its item, and an inventory keeps the winning plugin's order with the additions after it. A version that is deleted or flagged Ignored contributes nothing; a record whose winning version is deleted is not written, and is reported where that deletion loses other plugins' changes. The patch takes as masters only the plugins its records need. After a merge that writes a leveled list, xEdit checks the load order for circular leveled lists and reports them, as Check for Circular Leveled Lists does.
* Fixups are off by default in every game: xEdit no longer adds a record's missing required members or corrects values the Creation Kit writes differently while it reads, so the View, conflict results, scripts and Check for Errors see the records without those changes — Check for Errors, for example, now reports the members a record lacks that xEdit adds to a new record ("Missing required members", as xDump's -check always has), and on Skyrim.esm cell flags stored in one byte ("Expected 2 bytes of data, found 1") and lock levels stored as 0 ("<Unknown: 0>"). Records you create from scratch still get them. The new "Apply Fixups" item on the navigation tree's context menu (Edit mode, not with -speed) applies them to the selected records (not their child records) or plugins, and marks each record it changes modified. With fixups off, a record changed in this session, or one in use, is left alone and reported in the Messages tab. -fixup turns fixups on while reading again, except in the modes that set their own: Quick Clean, Quick Auto Clean, Check for ITM and Check for DR read with them on and xLODGen with them off, as before, and the Check for Errors, Master Update, ONAM Update, ESMify, ESPify, Master Restore and Sort and Clean Masters modes now read with them off.
* Morrowind: copying references as override out of a mod that numbers the references of each cell anew (grass and coral mods do) no longer loses any without a word. Where the target holds the number already for a reference of another cell, the copy is refused and the message names that cell. Copied as new, such a reference gets a number of its own.
* Morrowind: "Check for Errors" no longer says of nearly every reference of a grass mod that it "shares its key" with others. Such mods number the references of each cell anew, which the game allows. A number that stands twice in one cell is still reported.
* Morrowind: an interior cell whose region stands behind its water height, as OpenMW's editor writes it, is read without the error "unexpected (or out of order) subrecord".
* Values the Creation Kit leaves leftover bits in are shown, checked and compared as what they are read as, and stay in the record as they are stored: the Bool of a package from Skyrim on (178 in Skyrim.esm), the skill category of a value that is no skill in Skyrim, two of the behaviours of a scene's actors in Fallout 4, the Subcategory of a recipe category in Fallout: New Vegas. xEdit used to write the clean value into the record while it read it. Skyrim: a scroll's cast type is shown as it is stored, where it always said "Scroll".
* Records with many subrecords, such as Skyrim's races and world records, are read faster: the time to read one no longer grows with the square of its size, so the View tab shows such a record with its overrides noticeably sooner.
* Check for Errors, in the editor and in xDump's -check, and xDump's -dump are faster: what they decode of a record is kept until they are done with it, where parts of it were decoded again and again. Records with nested data, such as quests, races, packages and perks, gain the most. A record with more than 4 MB of data, such as Starfield's navmesh info map, is read as before, to keep the memory it needs down.
* Showing conflicts takes less time, most where records hold large fields shown as raw bytes, such as Skyrim's landscape with Simple Records on: the text xEdit compares them by is no longer built by growing it byte by byte.
* Starting xEdit is faster: loading the modules takes little more than half the processor time it took (measured with the 64-bit xEdit, Fallout 4 and Skyrim Special Edition). For every record it read, xEdit worked out again what kind of file it was reading.
* Building reference information, as it is done at the first start with a new version of xEdit or with changed files, and loading it again, as later starts do, take much less time on a computer with several processor cores: the threads doing it now share the records of each file, where one thread had to build, save and load all of the largest file's while the others had nothing left to do. They also no longer put each other to sleep when they need memory at the same moment (64-bit version), they wait less for the names of the cells and worldspaces the others are working on, and what a list holds is no longer read just to learn its length. In Morrowind, with read fixups on (-fixup), or with writing worldspace cell offsets on save turned off in the options, one thread still does all of a file's work.
* Reading the text of localized plugins takes less time: a string is found in its strings file directly by its ID, where the file was searched from its start for each one.
* A localized plugin whose strings files do not exist in the chosen language slows xEdit down much less: the archives are searched for them once, not again for every text.
* In scripts, reading several fields of a record is faster: the record handed to Process, or to a filter script's Filter, is decoded once per call instead of again by every function that reads it.
* The 64-bit version rounded real numbers with a factor that was not precise enough. A number typed in or written by a script was often stored as the one next to it: about 3 in 100 in fields with six digits after the point, and more than one in four in fields with four or two, such as the weights of Morrowind's items; a script that read such a value and wrote it back changed it. About one number in eight up to a million was shown with another sixth digit than the stored value has. A script read 0.999999997475243 where the View tab shows 1.000000, so that a comparison such as "= 1" failed.
* Oblivion: the visual effect of a script effect that has none is shown as "0", but "0" was not accepted: a script that copied the field stopped, and dropping such an effect onto another left the old visual effect in place.
* "Build Reachable Info" run a second time showed records as not reachable that only a changed record leads to.
* Many values have a short and a long form, such as the lighting of a cell in Skyrim and Fallout 3 or the data of a class in Oblivion. Dropping a long one onto a short one, or assigning it in a script, left out the fields the short one does not have, and nothing said so. They are added now. A few values with such a part inside them, such as the markers of Fallout 4's furniture, lost it when the record was copied.
* Fallout New Vegas: a weather with colours for four times of day instead of six lost all of them when it was copied as override; they were zero. The colours of such a weather could not be dropped onto one of the other kind either.
* Fallout 76: a navmesh, and an activator, a piece of furniture or a static with a navmesh of its own, lost it when it was copied, as override or as new record, and so in a delta patch, which is made of such copies. The copy keeps it, and the cells and references it names follow the masters.
* Fallout 76: a copied perk, image space modifier or object with destruction data whose data is stored in an older, shorter form keeps it that short. It got fields of its own accord, and so differed from its master.
* Fallout 76: a copied texture set or impact keeps decal data that is stored in the newer form (28 bytes), which was all zeros in the copy; in the View tab it can be dropped on that of another record in the same form.
* Oblivion: generating LOD (TES4LODGen) left out every tree since 4.1.5p: distant trees were gone wherever the LOD had been made anew. Please generate it again.
* Fallout 3 and New Vegas: many rows of the View tab that said nothing when closed now say in one line what is in them, and start closed: quest objectives and their targets, a package's places, targets, schedule and begin, end and change actions, effects, icons, and a placed object's teleport destination, lock, map marker, enable parent and patrol data. A schedule reads "7:00 for 3 hours, Sunday", and a teleport destination names the place the door leads to. Quest stages and log entries have such a line too, but start open, since their scripts are in them. Under "Collapse by Default" in the Options dialog, package data, patrol data, effects, icons, teleport destinations, locks, map markers, enable parents, quest objectives and objective targets can each be set to start open again (after a restart).
* Fallout 3 and New Vegas: the data of items and actors says in one line what is in it when its row is closed, and most of it starts closed. A piece of armor of New Vegas reads "Value 110, Weight 5, Health 75" and "DR 0, DT 5", a weapon "Base Damage 18, Clip Size 12, Value 100, Weight 3, Health 200", an actor's AI data "Aggressive, Foolhardy, Helps Allies, Energy Level 50, Responsibility 50, Mood Neutral". The same goes for ammunition, books, ingestibles, enchantments, spells, containers, critical data, recipes, perks, topics, encounter zones, terminals, message buttons, classes, script data, idle animations and camera paths. Rows that hold more than a line can tell start open as before, with a line for when they are closed: weapon and actor configuration, factions, body parts, projectiles, explosions, lights, camera shots, terminal menu items and destructible objects. "Item Data" and "Actor Data" are new under "Collapse by Default" in the Options dialog; the other kinds follow the options that were there.
* Oblivion: the rows of items, enchantments, spells, actors, effects, quests, packages and placed objects say in one line what is in them when they are closed, and most of them start closed. A weapon reads "Blade One Hand, Damage 10, Speed 1, Reach 1, Value 20, Weight 20, Health 140", an effect "Absorb Attribute Strength 15 for 30 s on Touch", a class "Combat (Strength, Endurance): Blade, Block, ...", a schedule "7:00 for 14 hours". The options under "Collapse by Default" in the Options dialog name the games they are for.
* The enchantment of a weapon says in one line which one it is and its capacity, and starts closed, in every game from Oblivion on ("Item Data" under "Collapse by Default").
* Starfield: Reflection data can be edited. Effect sequences, weather settings, image spaces and their modifiers, clouds, fog, volumetric lighting, atmospheres, sun presets, curves, layered material swaps and the other records with such data, their components, and the splines of navmeshes show each value with its name from the Creation Kit, with pick lists. The strings, types, classes, counts and sizes in the data follow the values by themselves and can not be edited (contributed by robertgk2017)
* Starfield: a record that holds Reflection data can be copied, as an override, as a new record or into another record. Only data that can not be read is still refused, and data with a class xEdit does not know can be copied but not edited (contributed by robertgk2017)
* Starfield: Reflection data keeps to the rules of the Creation Kit. Numbers stay in its ranges, lists offer only what may stand in them, new records start with its default values, and Check for Errors reports what its record windows report, such as an effect sequence without a duration or two events that overlap (contributed by robertgk2017)
* Starfield: setting, changing or clearing the Reflection Parent of an atmosphere, image space, sun preset or weather settings record switches it between REFL and RDIF and keeps its values, as the Creation Kit does. RDIF holds only the fields that differ from the parent (contributed by robertgk2017)
* The View tab shows the structure or list of a union in the row of the union, not in an extra row below it (contributed by robertgk2017)
* A value that can be of several kinds keeps its exact bits when it is copied between plugins, and a FormID in it follows the masters where one such value holds another, as the weapon of a GetVATSValue condition does. The copy of that weapon named no record or the wrong one.
* The View tab lines up structures with different fields by the names of the fields. They went by position, so a value could stand in the row of another field (contributed by robertgk2017)
* Skyrim: the rows of items, enchantments, spells, actors, effects, quests, scenes, packages, sounds and placed objects say in one line what is in them when they are closed, and most of them start closed. An effect reads "AlchFortifyAlteration [MGEF:0003EB24] 50 for 60 s", a schedule "8:15 for 12 hours", a faction's crime values "Arrest True, Attack On Sight True, Murder 1000, ...", an attack "attackPowerStartBackward: Damage Mult 2.5, ...".
* Skyrim: the closed row of a quest's alias says how the alias is filled, "Ref [0] EldergleamAsta = dunEldergleamAstaREF [ACHR:00015CC5]", and its conditions.
* Fallout 4: the rows of items, object modifications, enchantments, spells, actors, perks, quests, scenes, packages, sounds and placed objects say in one line what is in them when they are closed, and most of them start closed. A modification's property reads "Speed MUL+ADD -0.1, 0 {Float}", a perk's effect "Rank 1: Mod Exp, Multiply Value 1.15", a quest's alias "Ref [0] MacCready = CompanionMacCready [NPC_:0002740E]", a material substitution "SignA.BGSM -> SignB.BGSM".
* Fallout 4: the closed row of a quest's log entry, and of a stage that has one, shows the author's note, and that of a stage its flags.
* Fallout 76: the rows of items, object modifications, recipes, enchantments, spells, actors, perks and perk cards, quests, rewards, scenes, packages, sounds and placed objects say in one line what is in them when they are closed, and most of them start closed.
* Fallout 76: the closed row of a record's scripts (Virtual Machine Adapter) shows them, as it does in Fallout 4. It was empty.
* Fallout 3, New Vegas, Skyrim: the closed row of a perk's effect reads "Rank 1: Calculate Weapon Damage, Multiply Value 1.2", with the text of its button and its conditions behind it.
* Skyrim: the closed row of a placed actor's linked reference shows the reference as well as its keyword, that of a quest's stage its flags, and that of a quest's log entry the next quest.
* Navigation tree, Fallout 3, New Vegas, Skyrim, Fallout 4, Fallout 76: the Name column says what a record is where it has no name of its own, as it does in Oblivion: the model of a static, the texture of a landscape texture, the value of a global, the text of a message without a title, the radius and color of a light, a package's template or, in Fallout 3 and New Vegas, its type and place, the only entry of a form list or how many it has. It stays empty for an actor, an item, an activator and other kinds that normally have a name, so that one without is seen. Sorting by Name and the filters "by Name" and "by Base Name" use these texts as well.
* Oblivion, Fallout 3, New Vegas, Skyrim, Fallout 4, Fallout 76: more rows of the View tab say in one line what is in them when they are closed, where the game has them: weathers, climates, image spaces, worldspaces, regions, ragdolls, shader effects, trees, combat styles, the owner and condition of a container's item, the references of a location, a script's variables and the members of its structs. Fallout 3 and New Vegas have the lines Skyrim had for activate parents, primitives, portals, decals and region objects. A climate's timing reads "Sunrise 05:00:00 to 07:00:00, Sunset 17:00:00 to 19:00:00, Volatility 0, Moons / Phase Length No Moon / 3".
* Skyrim, Fallout 4, Fallout 76: the closed row of a script's property that is marked as removed ends in "{Removed}".
* Navigation tree, Fallout 3, New Vegas, Skyrim, Fallout 4, Fallout 76: the Name column shows of a weather whether it is pleasant, cloudy, rainy or snowy, and its wind speed.
* "Open in new View Tab", in the popup menus of the navigation tree and of the Referenced By tab, opens the selected record, or a comparison of the selected records, in a View tab of its own. The first View tab goes on following the selection in the tree; a tab opened this way keeps what it shows when you select something else there. Close it with the middle mouse button on its tab, the tab's popup menu or Ctrl+F4.
* "New Navigation Tree", in the main menu and in the popup menu of the navigation tree, opens another navigation tree over the same plugins. It has a filter, ModGroups, hidden records, searches and View tabs of its own, so that a filtered tree can stand beside an unfiltered one. Tabs over the tree switch between them. Close it with the middle mouse button on its tab or with the tab's popup menu; the first tree stays.
* "Game Files", in the main menu, opens a tree of the game's files, a tab beside the navigation tree: every archive that is loaded, in the order in which they were, and the Data folder last. Started from Mod Organizer 2, xEdit shows its active mods there as well, in its order, and an archive that belongs to a mod stands under that mod. Select a file, and the View tab shows every version of it in a column of its own, the last one being the one that xEdit uses: where it comes from, its size and checksum, the date of a loose file, and what is in it, for the meshes, textures, materials, FUZ voices, LOD files and texts that xEdit can read. A very long list or text is one row that gives its length. Differences are coloured as between records. The box over the tree takes the path of a file as it stands in a record. "Refresh" (F5) looks at the folders again. Nothing in this tree changes a file.
* xEdit takes less memory from the start: about 560 MB less in Fallout 3 and Starfield, 600 MB in New Vegas, 190 MB in Oblivion and 60 to 100 MB in the other games.
* Starfield: the rows of items, weapons, object modifications, spells, actors, factions, combat styles, perks, quests, scenes, packages, terminals, planets, biomes, vehicles and placed objects say in one line what is in them when they are closed, and most of them start closed. A weapon's turret data reads "Heading (-45 to 45), Pitch (-90 to 5), Heading Speed 180, Pitch Speed 180, Accuracy 1", an actor's AI data "Very Aggressive, Foolhardy, Helps Allies, Energy Level 50, Morality No Crime, Mood Neutral", and a base form component says its kind and what is in it.
* Starfield: the closed row of a sound reads "ITM_Aid_Misc_Up [Starfield.esm]", with the event that stops it and its condition only where it has them.
* Navigation tree, Starfield: the Name column says what a record is where it has no name of its own, as in the games before it: the model of a static, the value of a global, the radius and color of a light, the name and kind of a planet, the condition of a condition form, the only entry of a form list or how many it has. It stays empty for an actor, an item and other kinds that normally have a name.
* The Editor ID search can be cancelled: when it takes longer than half a second, the Cancel panel shows and xEdit keeps responding. Esc now does what the Cancel button does, in the search and in every other operation that shows it (contributed by robertgk2017)
* Apply Filter by element value is faster in most games, most of all in Oblivion, where it takes a third of the time. What it reads of a record is kept until it is done with that record, where parts of it were read again for each of its values.
* Renumber FormIDs from..., Inject Forms into master... and the Compact FormIDs commands take well under a minute for a large plugin: all 48,701 records of Fallout 4's Automatron, where the first 600 of them alone took two minutes. A record that refers to renumbered ones was read and written again for each FormID that changed; it is read and written once for all of them now.
* Starfield: xEdit starts faster and takes about 480 MB less memory at the start: the layouts of Reflection data are made when a record that has such data is looked at, no longer at every start.
* Scripts: ConvertBlock of a .nif file moves the vertices and triangles too when it turns a NiTriShape or NiTriStrips into a BSTriShape, which was left empty before. A skin is not converted (contributed by robertgk2017)
* Sniff: the Universal fixer converts old NiTriShape and NiTriStrips blocks that are left in Skyrim SE meshes to BSTriShape. Skinned meshes, meshes with a NiGeomMorpherController and Skyrim LE files are left alone (contributed by robertgk2017)
* Sniff: "Unsupported mesh formats" in Check for errors also reports NiTriShape blocks in Skyrim SE meshes, which should be converted to BSTriShape (contributed by robertgk2017)
* Sniff: "Check for errors" is a lot faster on Skyrim SE and Fallout 4 meshes with many vertices (contributed by robertgk2017)
* Sniff: vertices and UVs of Skyrim SE and Fallout 4 meshes are processed faster and without rounding (contributed by robertgk2017)
* Sniff: checks for block types are faster in all operations (contributed by robertgk2017)
* Sniff: "Find unwelded vertices" is faster and uses exact distances (contributed by robertgk2017)
* xDump takes less time for a save: the ones tried took 56% of the time with Skyrim, 60% with Skyrim Special Edition and 67% with Fallout 4.
* "Check for Errors" names two exterior cells of a plugin that have the same "Grid", as earlier versions could leave them behind, and a cell of the plugin's own at the place of a cell that one of its masters has
* Skyrim and later: an alias added to a quest gets the quest's "Next Alias ID", which goes up with it, as in the Creation Kit; it was 0 for each of them. The alias of a collection gets the collection's ID. "Check for Errors" names an alias ID that stands twice and a "Next Alias ID" that is taken. An action added to a scene gets the next "Index", where it had none, and "Last Action Index" goes up
* The Information tab lists the command line switches -script, -autoload and -autoexit (contributed by robertgk2017)
* Sniff: when the shape names of the _0 and _1 weight models differ, "Check for errors" shows both names (contributed by robertgk2017)
* Sniff: "Check for errors" reports text keys without a valid text, which likely crash Skyrim SE when the animation plays (contributed by robertgk2017)
* Quick Auto Clean is a lot faster for plugins that change many landscapes: cleaning Update.esm of Skyrim Special Edition takes a quarter of the time. Heights, normals, colors and texture layers are compared number by number only as far as the verdict on the record can still change. The same goes for every filter by conflict status with "Simple records" switched off.

## Bugfixes
* Fallout 3 and New Vegas: the section of an idle animation says "Loose Idle" where that is set. It never did.
* The script function NifTextureListUVRange found textures only in meshes of the first Skyrim. It lists the texture sets of the lit shapes in those of Fallout 3, New Vegas, Skyrim Special Edition and Fallout 4 too now (not the textures of a material file or of an effect shader).
* Scripts: an entry or a text that was taken out of a plugin with RemoveElement still says what it said there; a FormID read as one that can not be resolved, a text of a localized plugin as four odd characters. Put into another plugin with AddElement or InsertElement, it refers to the same record and holds the same text, also where that plugin has another code page; before, it pointed to whatever the number means there. If the other plugin lacks a master for it, both functions say so and change nothing. Whole records and groups still go in as they are: copy them instead.
* Scripts: a name or an editor ID put into a record with AddElement or InsertElement shows at once in what Name and EditorID answer.
* Skyrim, Fallout 3 and New Vegas, LOD of trees: where a plugin takes the last trees out of one part of a worldspace, the LOD of the game's archives stayed for that part and showed trees that are gone, with the pictures of other kinds. An empty block is written there now, together with the blocks of the other parts.
* Fallout 76: the precombined mesh a reference is part of had a name no file has ("0001234Cnif"). It is the one in the archives of the game now ("0001234C_physics.nif").
* Scripts: reading an entry of a list after it was removed, or after its list was assigned or set to its default, read memory that had been freed: anything could come out of it, an access violation as well. An entry of a list that was removed and put in again with AddElement or InsertElement is saved.
* The script function wbFlipBitmap moved the picture by one pixel, seen in the maps of the bundled script "Worldspace browser".
* A plugin with a # inside its file name was not recognized in plugins.txt and loadorder.txt, so it was not ticked in the module selection and stood at the wrong place in the load order.
* ModGroups: a ModGroup with a module flagged as "Forbidden" was not valid even when that module was not loaded, unless it was flagged as "Optional" as well. Such a module makes the ModGroup invalid only when it is loaded (with one of its CRCs, where some are given).
* The script function wbBuildAtlasFromAtlasMap finds the normal map of a texture whose name ends in _d.
* Oblivion: making the distant LOD of a worldspace deleted the files of other worldspaces whose names begin with the same letters.
* Fallout 4: the LOD of objects takes "LOD Respects Enable State" of an enable parent from the plugin that overrides it last; such a plugin was not asked.
* Splitting the tree LOD of a worldspace into billboards (Shift while opening the LOD options) found only one of the 36 kinds of trees of Solstheim. It reads an atlas compressed as BC7 now (with the Texconv that comes with xEdit), and says so when an atlas can not be read or the list of trees is empty.
* Skyrim, Fallout 3 and New Vegas: making the LOD of trees anew left the old tree blocks in place where the new LOD has none, so their trees stayed.
* Skyrim, trees as objects (3D trees): a tree that a plugin overrides was not found among the billboards and was left out of the LOD, and so were two kinds of trees of Solstheim that are statics. With an output folder (-O:) the empty list that switches off the game's own tree LOD was written into the Data folder; it goes into the output folder.
* Sniff: a rotation of exactly -90 degrees about Y was shown with the wrong sign of the angle about X, and converted to JSON with such angles and back it was another rotation.
* Sniff: "Optimize mesh" lost a few triangles of some meshes when it turned them into strips, and its overdraw optimization left the triangles nearly as they were. Both work now.
* Generating the LOD of objects works again for Skyrim, Skyrim SE and Fallout 4. Since 4.1.5p it found no LOD mesh of any static and ended with "no valid references found". The LODGen.exe that comes with xEdit does not read the archives of today's Fallout 4 ("Unknown BA2 version 8"): for that game the LOD meshes and materials have to be unpacked.
* A file name with a wildcard, as Fallout 4 has them in material swaps and idle animations, no longer stops the LOD of objects or a script with "Invalid characters in path".
* View tab: the closed row of a perk's effect names the entry point and its function, or the quest and the stage, where it only said that there is one. Ctrl and a click on the closed effect data of an ability lead to the spell.
* "Sort by this row" in the View tab is offered only when a row has the focus: in a comparison without one, as when the filter hides every row, it ended in an error.
* "Compare", in the window that a double click on a value opens, no longer changes a text by itself. A text that can be edited came back from the comparison tool with a line break at its end, and with question marks for letters that Windows' code page does not have; and the texts of two records of the same plugin were written into one file, so that nothing was different and one of them was replaced by the other. "Save" then wrote that into the plugin. The files for the tool are made in the temporary folder, no longer beside the program, where a file of the same name was lost. The tool's command line can have switches in front of %1.
* "Compare referenced records in this row" in the View tab shows the records in the order of the columns they stand in. The order was another one from start to start.
* "Compare Selected" on exactly the versions of a record that the View tab is showing opens the comparison: it did nothing.
* Localized plugins (Skyrim, Fallout 4, Fallout 76 and Starfield): copying a record into one before any of its own texts had been shown or read no longer empties its strings files of the current language: they were replaced by new ones holding only the copied texts.
* Localized plugins: changing the language (main menu, Localization, Language) keeps the texts edited and not saved yet, and a save writes them for each language; they were thrown away.
* Localized plugins: a text entered in a language the plugin has no string for keeps its string ID, so the other languages still show theirs. It took a new ID, which could be that of another record's text.
* Localized plugins: copying a record whose text the chosen language has no string for no longer writes the message shown for it (such as "<Error: No strings file for lstring ID 00000001>") into the copy as its text. The copy's text is empty, and a line in the Messages tab names the record.
* Localized plugins: Edit, in the View tab's menu, on a text that is empty or that the chosen language has no string for opens an editor for it. It opened the list of strings, which has no row for such a text, so nothing could be entered there. A string changed in that list is shown in the record's name at once.
* Copying a record no longer replaces a text xEdit can not read by a list of hexadecimal numbers. Such a text holds characters that are not valid in the code page it is read in: an English mod's curly apostrophe in a German Skyrim Special Edition, or, in every language, one in a string among a script's properties. The copy has the same bytes; a localized plugin's strings file takes the text they stand for in the language's older code page, where it has one. The edit value of such a text now starts with STRINGBYTES:.
* Skyrim Special Edition, Skyrim VR, Enderal SE and Fallout 4: Compact FormIDs, Renumber FormIDs and Inject Forms into master no longer give an ObjectID below 800 to a record that a loaded plugin with an older header version (below 1.71, in Fallout 4 below 1.0) overrides or references. The game reads such a number in that plugin as one of its own records, so the override or reference was lost. All other records use the numbers below 800 as before, and xEdit names those plugins before it changes anything.
* The same games: a record with an ObjectID below 800 can no longer be copied as an override into a plugin with such an older header version, or be referenced by one; xEdit says why. It became an unrelated record there without a word.
* Compact FormIDs, Renumber FormIDs, Inject Forms into master and Merge into master warn you not to save when a reference in a loaded plugin could not be changed, for example because that plugin does not have the new master. Only a line in the Messages tab said so.
* After Compact FormIDs, Renumber FormIDs, Inject Forms into master or Change FormID, the placed objects of a base object that got a new FormID still have it: for scripts, LOD generation and some fields of Oblivion, Fallout 3 and New Vegas many of them had no base object until the plugin was loaded again.
* Placed objects a hair below zero on an axis belong to the cell on that side, as in the Creation Kit: xEdit rounded such a coordinate to zero, so scripts and other features took them for the neighbouring cell's.
* The script "Put worldspace references in the right cells" leaves references in interior cells alone when it runs on a whole plugin, and copies a cell that only a master has into the plugin as an override to move a reference there; it skipped such references.
* Fallout 3, New Vegas, Skyrim, Fallout 4 and Fallout 76: the two ends of a portal (Portal Data on a placed object) are shown as Origin and Destination, and their lists offer the room markers in the portal's cell that have an Editor ID. Check for Errors reports a portal with an empty end, which the game does not use; some of the games' own portals have one.
* Jump To in the View tab, and going back and forward, scroll the navigation tree to the record also when it is still selected there but out of view.
* The View tab: Ctrl and a click on an open row no longer jumps to a link the row does not show, such as from an open entry of a container's items to the item. The closed row, which shows the link, and the field below still lead there.
* The View tab: after an Editor ID has been changed while several records are compared, the header of that record's column shows the new one.
* The View tab: when its columns are wider than the window, it stays where it was scrolled to when it is made anew, such as after an edit or a changed option: it could jump back to the left.
* Mark Modified on a record whose FormID names no file of the plugin's master list no longer stops the save with an assertion error.
* Fallout 4, Fallout 76: the face morphs of an NPC (Morph Keys, Morph Values) are compared key by key, in whatever order the Creation Kit stored them, and a changed value stands beside the old one. The points of a region's outline, which the kit stores backwards with every save, are compared in the direction the master's run in. Neither needs fixups for it, and nothing is moved in the plugin.
* Starfield: Module Selection says for a Blueprint module where its place in the load order comes from. Localization Editor: Export writes UTF-8, so that texts outside of the codepage of Windows are not lost.
* What is added to the log of a session (the file beside the program, and -R:) is UTF-8: letters the code page of Windows does not have, in the names of plugins for example, were question marks. Lines an earlier version wrote into the file stay as they are.
* Localization Editor: when another text is chosen, or the window closed, before a changed text was saved, it asks whether to save it: the change was lost without a word. In View mode, where nothing is saved, a text can not be changed. The menu of the list offers "Export to file". After a text was saved, or another language chosen, the conflict status shown for a record is worked out anew, and a filter for cleaning has to be applied again: a record whose text had just been changed still counted as Identical to Master, and could be removed as such.
* A reference that is dropped on a field for a persistent reference (the door of a teleport, a merchant container and others) and is not persistent is refused with a message, as it is when its FormID is typed. It was stored.
* Localize Plugin with a translation goes by the number of a text in both languages. It took the text at the same place in the other language's file, which was the translation of another one where the two files are in another order (the books of the first Skyrim in four languages) or where several kinds of files were ticked. It also reads files that are in an archive, and translates what it can where one language has more texts than the other.
* Scripts: LoadFromFile and LoadFromData on the "LIP Data" of a voice file take the whole of the new data, which was cut to the length of the old. An entry added to a list of trees that was just created is saved. Enabled := True switches a member on; it switched it off.
* Fallout 4, Fallout 76, Starfield: a changed parameter of a condition whose function xEdit does not know is a change. It was "Identical to Master", so cleaning and a delta patch left it out.
* Showing, filtering or patching a Skyrim perk tree with a node that has no index, or an Oblivion path grid that has connections but no points, no longer ends in an access violation.
* A name or a text the player reads that differs from the master's in capital letters alone is a change in every such field, as it was in most: the titles of a faction's ranks, the buttons of a message, short names, words of power and others were "Identical to Master", and cleaning removed the record.
* Scripts: wbRemoveDuplicateStrings takes out the duplicates and nothing else, whether the list is sorted or not. RemoveElement finds KWDA and KSIZ where ElementExists does, and takes an index held in a Byte or a Smallint, as a small field gives it. The Count of a TJsonArray can be set. DefaultValue of a data format definition gives the value, not its size. CreateProcessWait accepts an empty file name with the program in the command line. RecordByHexFormID gives nil, not Null, for a plugin that is not loaded.
* Skyrim: Check for Errors no longer asks for the second NEXT marker of a scene, a leftover of Oblivion the game does not need.
* Fallout 4: a script property may name a material swap (MSWP).
* Module selection: OK with nothing ticked loads only the game's own master; it loaded the highlighted module. Enter and a double click still load the highlighted one.
* Remove "Identical to Master" records no longer removes records it does not show. After a filter by a base record's FormID, by deleted, by VWD or precombined mesh or by a script, a group whose shown records were all identical was removed with everything else in it, changed and new records too. The command now asks for the filter for cleaning after any filter that leaves records out, and a group or cell that still holds a record stays.
* Remove "Identical to Master" records is refused while a module, a group or a record is hidden. When something was hidden or shown since the filter was applied, or when ModGroups, "Only Show Master and Leafs" or the options were changed, it asks for the filter to be applied again. A record that puts back what a hidden plugin changed counted as identical and was removed.
* A plugin that is selected or focused and then taken out of sight by "Filter by filename" is no longer acted on. Remove, Apply Script, Clean Masters, Add and the other commands, and a drag, take only what is in sight. It stands selected again when the filter shows it.
* Remove "Identical to Master" records, Undelete and Disable References and the two commands for Visible When Distant now process a selected record that has no records below it. They said "Processed Records: 0" and did nothing. In scripts, wbSelectedFiles also lists the plugin of a selected group, and Process is no longer called for a record that Initialize removed.
* Apply Filter by element value with "Use Regex for Contains Comparison" uses the expression as it is typed: it was turned to upper case first, so \d found what is not a digit, \w what is not a letter or digit, and \s what is not a space.
* Apply Filter: a preset keeps "or is Master". It was never saved, so the preset came back without it and the dialog asked each time whether to save its changes.
* Apply Filter with "Use Regex for Contains Comparison": a text that is no valid expression is reported before anything is filtered. The filter stopped halfway and left a partly filtered tree.
* Apply Filter by element value without an expression finds letters such as the German umlauts whether they are typed in upper or lower case, as the other texts of the filter do.
* Fallout 4: the script functions NifTextureList and NifTextureListResource also list the environment map, normal and environment mask textures of an effect shader.
* The script "Create Shared Infos" works on a plugin whose dialogue belongs to the quests of a master: it offers those quests too. It stopped with an error when the plugin had no quest of its own. With several plugins selected it works on the first that has duplicate responses, and says so; it linked responses of one plugin to a record of another.
* The View tab's column header keeps the height set by Options > Row Height: since 4.1.5s it shrank to the height of its text as soon as a record was shown, with or without a theme. Changing the theme while xEdit runs, from the window menu or in Options, no longer resets the row and header heights of the trees to the font's.
* Saves mode: the save picked at the start is loaded from the save folder, where its masters are read from. A file of the same name in the Data folder, or in the folder xEdit was started in, was loaded instead, with the picked save's masters.
* Compare Selected: when the records compared differ in kind or in placement (a reference beside an actor in one cell, an interior cell beside an exterior one), the rows past the first record's own were cut off; every row of the longer record is shown now, each named after its field.
* Starfield: an INNR record without its type (UNAM) no longer stops xEdit with an access violation when it is shown with fixups off.
* Starfield: a perk (or another record with an activity tracker) copied into a plugin with other masters keeps the actor value or magic effect its activities track, and so does an activity's Configuration dragged by itself onto an activity of the same type in another perk there. The copy had the number of the source plugin, which means another record there, or none. Changing, compacting or renumbering FormIDs changes the activities that name the record too; before, the old number was saved. And adding a master no longer sets such activities back to default settings (1 repetition, for example). A plugin with such perks that was made with an older version is worth a look: all of it is under Activity Data, the forms in its Stream.
* A condition whose comparison operator is none of the six the games use (only another tool writes one) keeps it when another box of its Type is ticked or cleared; it was rewritten as Not Equal To. The Type's list shows such an operator as Greater Than and Less Than, or as all three comparison boxes, ticked. Its value copied onto a condition that does not hold the same operator still becomes one of the six.
* Conflict detection now counts a flag xEdit has no name for. Where two versions of a record both had a named flag set in the same flags field and differed there only in an unnamed flag, the later one could be shown as Identical to Master, and removing "Identical to Master" records, Quick Auto Clean and Create Delta Patch, which go by that, could drop it.
* A footstep set's footsteps (Skyrim, Fallout 4, Fallout 76 and Starfield) are no longer scrambled when the record is changed more than once while parts of it have not been read: by "Inject Forms into master..." or "Renumber FormIDs from..." moving the footsteps it names, by "Mark Modified", or by a script editing it and saving more than once. Some of the record's entries could read NULL or a FormID that can not be resolved, and were saved so (contributed by robertgk2017)
* A navmesh info map's "Has Island Data" (NAVI; Skyrim, Fallout 4, Fallout 76 and Starfield) can be changed on an entry whose island data had not been read yet. Clearing it kept the island data, so the entry was saved with the island's bytes where its Pathing Cell belongs; setting it stopped with an assertion error. Both now update the island data as they did once it had been read.
* In scripts, ApplyFilter leaves the filter variables as the script set them: a base record given as a FormID in FilterBaseEditorID was no longer asked for when the filter was applied a second time. Calling ApplyFilter or RemoveFilter from the script's own Filter function stops the script with a message; it pulled the tree away under the filter that was running.
* In scripts, InputQuery on a string variable that already holds text shows that text in the box and writes the answer back: it showed garbled text and then stopped the script with "Range check error" when the variable was read, as the bundled "Add into container" script did; with Cancel the variable keeps its text. CursorToIdent had the same fault. TStringList.Find, IdentToCursor and ShortCutToKey no longer write into a variable of another type (a string variable ended the script with an access violation, an Int64 or a negative Integer came back wrong), FmtStr, FormatBuf and TStream.ReadBuffer keep the string type of a Variant they write (indexing it afterwards stopped with "Array type required"), and DecodeDate and DecodeTime no longer turn a string or Double variable into a date or time part. All but InputQuery, which shows the variable's text, write their result into an unassigned Variant, as FmtStr already did (DateTimeToString now does too), and given a value of another type, such as an Integer or Null where a string goes, or a string, a Double or Null where an integer goes, they stop with "Incompatible types" before changing anything.
* In scripts, reading from a stream or a file into a variable works: TStream.Read and TStringStream.Read stopped the script with "Invalid variant type" for any read, and FileRead into a string variable raised an access violation; now a string receives the bytes read and an integer has its bytes replaced. Writing a string or an integer with FileWrite, TStream.Write, WriteBuffer or TStringStream.Write writes its characters or its value (it wrote internal bytes of the script variable). TStream.ReadBuffer also accepts an integer variable. Application.CreateForm works (it stopped with "Invalid variant type"). Move and TWinControl.Broadcast now stop with a clear message: they never did anything useful in a script.
* In scripts, High of a variant array, one made by VarArrayOf or VarArrayCreate or a bracketed list such as High([1, 2, 3]), gives its upper bound; it gave the lower bound. High and Low of a value that is not an array (an integer or a string, for example), and DeleteFromArray and InsertIntoArray of anything but a script array, now stop the script with "Array type required"; they read memory as if it held an array, which ended the script with an access violation or a misleading message.
* In scripts, an array declared with a negative upper bound, such as array [-3..-1] of Integer, has that upper bound: the minus was dropped, so it ran to 1 (High 1, Length 5) and accepted indices past it. A range whose upper bound then lies below the lower one, such as [1..-3], is refused as an invalid range, as in Delphi.
* In scripts, = and <> of two objects, class references or pointers compare the whole address: they compared only its lower half, so two different objects could compare equal, and an object could compare equal to nil.
* In scripts, a variable declared TObject keeps nil and an object taken from a TList: both were lost, so after q := nil the test q = nil was False, and using q := list[0] stopped the script.
* In scripts, an object, class reference or set used where text goes, such as s := SomeObject, stops the script with "Incompatible types": it gave garbage characters read from memory, empty text or an access violation. Numbers kept in a TList or in a list's Objects still come back as numbers.
* In scripts, try .. finally and try .. except work however the statements are written: after an error, Exit, Break or Continue the finally or except was skipped when the statement before it had no semicolon, a finally left by Break or Continue stopped after its first statement, and an error in a condition could not be caught.
* In scripts, a case branch, an "on .. do" handler or an "else" directly before end no longer skips the rest of the block, the else of a case or an except section runs all its statements, and a negative number works as a case label.
* In scripts, an exception no handler of an except section matches goes on to the caller, and an error inside an except section stops the script or reaches the next handler: both could be dropped without a word. Nested handlers may use the same variable name.
* In scripts, Continue in a repeat goes to its until condition, and the last statement of a repeat needs no semicolon.
* The line xEdit names for a script error is the line of the error it shows: it could be the line of an earlier error or of the call, or missing.
* In scripts, StringReplace acts only on the flags it is given: depending on what was left in memory it could add flags it was not given, so StringReplace('aXAa', 'A', 'b', [rfIgnoreCase]) replaced every occurrence. An empty set, as in StringReplace(s, 'a', 'b', []), and other empty open arrays, as in Format('abc', []), are accepted as arguments; they raised an error.
* In scripts, a typecast of text, a number or a Boolean to a simple type converts the value instead of reinterpreting its bytes: string(5) is '5' (it read memory at address 5 and could stop the script with an access violation), Integer(3.7) is 4 and Integer('12') is 12 (both gave garbage), Integer(True) is 1 (it was 65535), and an integer cast to a smaller integer type keeps the bits that fit, so Integer(Byte(300)) is 44 (it was 300). Integer('abc'), Byte(300.5) and Integer(3e9) stop the script with "Type mismatch" (they gave wrong numbers). A typecast of a Variant array stops the script with "Incompatible types".
* In scripts, a record type may have more than 33 fields (a 34th wrote past the end of the record's field table), and an element of an array of string keeps characters outside the system code page, as a TStringList does (a variable declared string still does not).
* In scripts, StrCopy, StrECopy, StrLCopy, StrPCopy, StrPLCopy, StrMove, StrCat, StrLCat, StrUpper, StrLower, AnsiStrUpper and AnsiStrLower return their result and leave their arguments unchanged, so assign the result where a script relied on its first argument changing (StrECopy's result is an empty string, so take StrCopy's instead). They wrote into memory the script does not own. StrBufSize('abc') is 4 (it gave 2147483647), StrAlloc(5) is an empty string (it gave garbage), and StrDispose no longer stops the script with an access violation.
* In scripts, CompareMem compares a string or an integer by its bytes (a string's characters converted to the system code page) and a pointer, object or class by the memory it points to; given integers it read them as addresses and could stop the script with an access violation.
* In scripts, an array bound may be an integer constant expression such as cMax - 1, with cMax a constant of the script or one xEdit provides (only an integer literal, optionally with a minus sign, was accepted). A variable, a parameter or a function call as a bound stops the script with "Constant expression expected". An array whose elements take 2 GB or more stops the script with "Invalid array range", whether it is declared or grown by SetLength: the size of a large array could wrap around and the script write outside it.
* In scripts, a number in a set literal is that member: f.Style := [0] sets the first member, [1] the second and [3] the fourth (they set none, the first, and the first two); a member below 0 or above 31 stops the script.
* In scripts, Exit with a value, as in Exit(5), sets the function's result before leaving it: the value was ignored. An Exit with a value that a script passes over without running it, such as one in the then part of an if whose condition is False, stopped the script with "'end' expected but '(' found". In a procedure, Exit with a value stops the script with "')' expected". Exit() is a plain Exit.
* In scripts, and and or of Booleans stop at the first side that decides, so if Assigned(x) and (x.Count > 0) no longer fails when x is nil. The other side is then not run at all: a function called there does not do its work.
* In scripts, and, xor, <= and >= bind as in Delphi: and as tightly as *, /, div, mod, shl and shr, xor as tightly as +, - and or, and <= and >= as tightly as =, <>, < and >; operators that bind equally are applied from left to right. So $1234 and $F0 shr 4 is 3 (it was 4: the shr was done first), and Flags and 1 shl 4 <> 0 tests bit 0 of Flags (it tested bit 4). True xor False or True is now True, and so is 1 <= 2 = True; both were False. A script written for the old order can give another result, call a function it skipped before (or skip one it called), or stop with an error; parentheses, as in Flags and (1 shl 4) <> 0, keep the order you mean.
* In scripts, for and case take a Char or a Boolean, as in for c := 'a' to 'z' or case s[1] of 'a'..'f', and case takes a Cardinal above 2147483647: each stopped the script with "Type of expression must be integer". An empty last branch whose label is a named constant, as in case i of cOne: end, no longer stops the script from loading.
* In scripts, e = nil works for an element e, and e1 = e2 tells whether two variables hold the same element: both stopped the script with "Type mismatch". e1 <> e2 is False for one element that two functions returned, such as GetContainer and FileByIndex, and e <> nil is False for an element variable never assigned: both were True. A TObject variable never assigned equals nil, and an OLE object can be compared with nil.
* In scripts, a variable given to a var parameter keeps what the procedure or function stored in it when an error leaves the routine: it went back to the value it had before the call. (Where the routine also assigns that variable directly, or is given it twice, the variable keeps what it has, as before.) When a routine ends without having assigned its var parameter, a direct assignment of the variable is no longer overwritten with the old value. Null can be assigned to a var parameter declared Variant; it stopped the script.
* In scripts, any string variable can be indexed, as in w[1]: a Variant holding the result of a function such as GetElementEditValues or UpperCase stopped the script with "Array type required".
* In scripts, Min and Max with a real number among their arguments compare them as real numbers: they rounded both to integers first, so Max(1.5, 2.7) gave 3. The result is then a real number, so give it to Round where an integer is needed, as in Format('%d', [Round(Max(a, b))]) or a for bound. A Cardinal above 2147483647, which stopped the script, is accepted.
* In scripts, Round, Trunc, Ceil and Floor give numbers beyond 2147483647, up to about 9.2E18, as they are: Round(5000000000.4) was 705032704. Such a number does not fit a variable declared Integer; assigning it to one stops the script, as assigning 5000000000 always has. DiskSize and DiskFree were wrong the same way, Abs, Ord, Succ and Pred take such numbers too, IntToHex takes a negative number, and Int and Frac keep the precision of a Double (Int(16777217.0) was 16777216).
* In scripts, a colour property takes a hexadecimal value above $7FFFFFFF, such as the system colour $80000005 (since 4.1.5t it stopped the script with an overflow error), and a Cardinal property, such as TTimer.Interval, one above 2147483647.
* In scripts, TBinaryWriter.Write writes an Int64, a Boolean, a date and the bytes TBinaryReader.ReadBytes returns (it wrote nothing for them), writes a Word or a SmallInt in two bytes (it wrote one), and stops the script for a value it can not write, such as one never assigned.
* In scripts, TSearchRec.Size is an Int64 and right for a file of 2 GB or more, a parameter declared without a type, as in function Twice(aValue): string, can be passed (it stopped the script with "Too many actual parameters"), and SaveToClipboardFormat sets the variables it is given.
* In scripts, an OLE object's method receives the argument after an integer, and a first argument with a fraction, as they are: they arrived as garbage or ended in an access violation. It also takes a date, Null and an Int64, which stopped the script. Its result can be used as a condition, a bound or an index, and a property with an index can be written, as in d.Item['a'] := 6.
* In scripts, a record or an array used where an object or a pointer goes, as in sl.AddObject('a', aRecord), and a constant made of a variable declared as a record or an array stop the script with a message: the first stored something that was no object, the second freed the variable's memory twice.
* In scripts, an expression with a long chain of operators of one rank, such as 250 additions, no longer stops the script with "Expression is too complex - overflow". An expression such as 1 + 2 + * 3, with an operator where a value belongs, now stops the script with an error, as 1 + * 3 does: it took a value left over from earlier in the expression and gave 9.
* In scripts, a value directly followed by a bracket or by not, as in 10 (3) or 5 not 3, stops the script with "Missing operator or semicolon": they gave 3 and -4.
* In scripts, GetPosition and GetRotation of a record without position data, such as a deleted reference or a record that is not a reference, and GetGridCell of a record without a grid cell, such as an interior cell, give zero: they gave whatever was left in memory. The bundled scripts that read a reference's position ("Put worldspace references in the right cells", "Worldspace move references into another worldspace", "Worldspace region change height" and "Worldspace region move") skip a reference without position data; "Put worldspace references in the right cells" could move a deleted reference into a random cell.
* The bundled "Worldspace region change height" script raises the references of the region's cells, and the teleport destination of a door leading to a raised persistent reference, by the height given: it set their height to their X coordinate plus that height.
* Oblivion, Fallout 3, Fallout: New Vegas: the bundled scripts "Worldspace region change height" and "Worldspace region move" raise or move the placed creatures of the region's cells with the other references: they removed them from the plugin. "Worldspace change height" raises them too: it left them at their old height.
* In scripts, ReverseElements on a list held in one subrecord, such as a record's keywords (KWDA) or an idle marker's animations (IDLA), reverses it: the list lost its entries, and a save wrote it empty with its count 0. A list xEdit shows sorted, such as keywords, still shows sorted.
* In scripts, ReverseElements reverses only a list. For anything else, such as a record, a group, a structure or a single value, and for a list whose entries have fixed places, such as a skill's perk tree, or that xEdit maintains itself, such as a world's offset tables, it stops the script with "... can not be reversed.": it emptied a record's Editor ID, wrote a structure such as an item's DATA with its fields in reverse order, reordered a perk tree, and could make a save write a topic's responses in reverse order.
* In scripts, ShellExecuteWait no longer keeps a handle to each program it has waited for, and gives 0 when Windows returns no program to wait for, such as when a document is handed to a program that is already running.
* In scripts, CreateProcessWait with a timeout it can not convert gives its error before it starts the program: it started the program first, which kept running.
* Check for Errors, in the editor and in xDump's -check, no longer warns "is not in its Persist Location" for a persistent placed reference or actor in a worldspace whose position data (DATA) can not be read: where it is in the worldspace can not be told, so this check gives it no verdict. Other checks still run.
* Skyrim Special Edition, Skyrim VR and Enderal SE: xLODGen's object LOD generation no longer counts a reference listed in a worldspace's Large References (RNAM) as a large reference when its position data can not be read.
* ExecuteCaptureConsoleOutput, which scripts can call and xEdit's LOD generation uses to run LODGen and Texconv, takes a command line longer than 260 characters, within the limits of Windows and of the program it runs: one that long overwrote memory xEdit was using and could crash it.
* ExecuteCaptureConsoleOutput, from a script or in xEdit's LOD generation, no longer hangs when the program it runs pauses or ends right after output that filled a 4,096-byte read: it waited for more output, and for good if none came.
* In scripts, NifBlockList and the NifTextureList functions give an error for a damaged NIF file with more entries in a list than the file can hold, or with a block whose type is not in the file's list: they could take gigabytes of memory or stop with an access violation.
* Finding files by their names in the archives is much faster when many are asked for, in scripts (ResourceExists, ResourceOpenData and their like) and in LOD generation: finding 5,000 names, without reading the files, took 23 seconds in Skyrim Special Edition, 76 in Fallout 4 and more than 200 in Starfield, and takes about half a second in the first two and two seconds in Starfield now. An archive that has been asked more than a few times keeps a list of its files for it, together 14 MB in Skyrim Special Edition, 32 in Fallout 4 and about 120 in Starfield.
* In scripts, a path that begins with "...\" and a signature gives the record or subrecord of that kind the element is in: "...\XNAM" from inside a faction's third relation gave the first one, "...\FACT" the first faction of the file.
* Reading a file out of an archive while xEdit still adds archives, or while something else reads another file out of the same archive, could stop with an access violation or give wrong data.
* The folder given with -S: (scripts) or -T: (temporary files) may be written without its last backslash. In LOD generation a texture that Texconv leaves in a format xEdit can not read is given up after one try: Texconv was started again and again, without end.
* In scripts, a fixed-width text field of a DDS, FUZ, BGSM or BGEM file (its Magic, or a DDS file's dwFourCC) set to a longer text keeps as much of the text's beginning as fits the field (4 bytes): the rest was written past the field and could crash xEdit. A NIF file's header Magic set to a text of exactly 16 bytes (16 characters of plain ASCII) keeps that text: it was replaced by leftover memory, which a save wrote to the file.
* In scripts, the texts in a NIF file's header (Author, Process Script, Export Script and Max Filepath) hold up to 254 bytes: a text longer than 126 bytes was cut. A DDS file that a script makes from nothing (TwbDDSFile.Create, then SetToDefault) starts with "DDS ", as other programs expect: it started with "DDS" and a zero.
* Loading a damaged NIF, BGSM, BGEM, FUZ or LOD file in which the length of a text or the number of entries of a list is larger than the whole file gives an error: xEdit could stop with an access violation or take gigabytes of memory.
* A floating-point number above about 9,000,000,000,000 (in a field with twelve digits after the point, above 9,000,000) is shown, compared and stored as what it is. Typed in or set by a script, it was replaced by another number, such as -9223372013568; a stored one was shown as such a number too, so that two different ones counted as the same. A large whole number no longer shows digits it does not have (293527486463.999940 for 293527486464).
* In a field that is shown with a scale, a number too large for it is stored as the largest number the field can hold, as in every other field: a planet's mass, for one, could be stored as infinity. A large number that fits because of the scale, such as 1E39 for a speed in degrees, is stored as typed: it was replaced by the largest number.
* In scripts, a Fallout 4 material (BGSM, BGEM) stored as text instead of bytes keeps all its values: the inner layer and wrinkles textures, the subsurface lighting switch, an effect material's greyscale texture, and the refraction falloff as the Material Editor writes it, were dropped without a word.
* Fallout 76: scripts such as Assets browser read its materials (BGSM, BGEM), with the values only they have: each one stopped with an error.
* Fallout 76 and Starfield: scripts such as Assets browser and the NIF scripts open their meshes (.nif, .bto, .btr), and NifTextureList and NifBlockList read them: each one stopped with an error. A Starfield mesh names the files its geometry is in; the geometry itself is not read.
* Oblivion: scripts open 79 more of the game's own meshes: those of the oldest versions (NIF 10.0.1.0, 10.0.1.2 and 10.1.0.101) and the animated ones of version 10.1.0.106, each of which stopped with an error. Where a script loads one mesh after the other into the same TwbNifFile, the one after a mesh of version 10.1.0.106 is no longer saved damaged.
* In scripts, a text field that a mesh of this version does not have reads as empty when a script comes to it by its index: it stopped the script with an access violation.
* Oblivion: the scripts Worldspace region move, Worldspace region change height and Worldspace move references into another worldspace find the persistent references of a worldspace with a road, such as Tamriel: they left them where they were, and the third one stopped with an error where such a worldspace was the destination.
* The bundled script "Merge overrides into master" does nothing when its window is cancelled: it merged into the master. A ticked plugin no longer brings in another one whose name is the end of its own.
* The bundled script "Renumber FormID" goes on with the next number after a record that has the first one already, and stops when another record has the number: it could give what used the record to that other record.
* The bundled scripts "Restore record names from master", "Skyrim - Copy book text only from master record", "Skyrim - Clean edge links in navmeshes" and "BASH tags autodetection" compare a record with the version loaded before it. When other plugins that change the record were loaded after it, they took one of those, or the record itself.
* "Update records form version" changes the records below the version it names, as it says: it changed those at or above it. Its numbers are Skyrim's, so in other games it changes nothing and says so.
* "Skyrim - Make outfits from inventories" gives an NPC an outfit of its own, with what it wore: it emptied and renamed the outfit all its wearers share. "Skyrim - Convert LIGH record with mesh to STAT or MISC" copies the placed lights only, not everything that names the light, such as a form list or an object lit by it, and changes no other plugin.
* "Remove excess references" also thins out the last cell, or the only one. "Remove same references against the master cell" removes every one it finds: it skipped the one after each. "Remove duplicate references" keeps references of different interior cells apart when they are selected without their cells. "Fallout4 - Disable PreVis" also treats the cells of the last plugin when that is the one to use: it left them as they were.
* "Oblivion - Items lookup replacement" leaves out a line whose plugin is not loaded: it looked its FormID up in the plugin of the line before. "Replace model file name" skips models that hold the new part in other letters, too.
* The bundled script "Export dialogues" (Skyrim) no longer gives a line without a speaker the speaker, NPC, race and condition of the line before it, and works out the voices of a line's conditions as the game does: which are joined by OR, and which are asked of someone else. Of a sample of 4,362 voiced responses of Skyrim.esm, 94% get exactly the voices the game has files for (90% before), and far fewer get voices too many.
* The bundled "Assets manager" script works in Skyrim VR, Fallout 4 VR, Enderal, Enderal Special Edition and the Oblivion remaster: it listed nothing there, as if no file was missing. In Fallout 76 and Starfield, whose records it does not know, it says so. "Add into container" makes new containers in Skyrim VR, Fallout 4 VR, both Enderals and the remaster too, "Weather Editor" opens in both Enderals, and "Worldspace browser" shows their maps.
* The bundled worldspace scripts go by the cell a reference stands in. "Worldspace crop" keeps the references in the last column and row it keeps: it removed them. "Worldspace change height" raises the references in the last column and row too, and none in interior cells. "Worldspace scale refs position" moves a reference with a negative coordinate into its own cell, not the one beside it, and leaves deleted references where they are. "Worldspace move references into another worldspace" takes the worldspace of each selected cell, not that of the first one (after an interior cell it moved no persistent reference at all), moves each reference once, and updates the teleport destination of a door the plugin already has. "Worldspace region move" moves nothing when one of the cells has no place to go: it stopped half way. It and "Worldspace region change height" update the doors that lead to a moved reference, and change the plugin they are applied to and no other.
* The bundled Assets manager script lists the icons of Fallout 3's and New Vegas' items and the textures of hair and eyes; where a sound names a .wav file and only a .xwm file exists, it lists and copies that one; it reads a mesh or a material from the container that is selected, and still looks into one that is not copied because its checksum matches; LOD meshes and billboards, whose names it guesses from a record's model, are listed only where there is such a file.
* The bundled Assets manager script takes a name with wildcards, as Fallout 4 has them, for every file it stands for, and leaves out animations whose folder only the actor gives; it writes each file once into the list for the archive tool; for Fallout 3 and New Vegas it lists the models of torn off limbs and the pictures of notes.
* The bundled Worldspace browser script: "Filter LOD Tiles" took every normal map for unused and deleted it with the rest, and any other file whose name begins like a tile's; the map went back to the first worldspace whenever a dialog closed; an image loaded while the map was zoomed did not fill it; the overlay of a location left out the worldspaces that show the land of the drawn one.
* The other large bundled scripts: Assets browser shows the containers of the selected file only, and goes on after a file it can not copy. BASH tags autodetection compares leveled lists item by item, as Wrye Bash does: it finds a list that was emptied, an item gone while another was doubled, and an entry more or less of an item, and no longer takes an item that is in a list twice for a changed one. Add into container adds the master that the container's plugin needs, where the item stayed empty, and passes over an item, with a message, whose plugin can not be a master of that one. Worldspace copy landscape area takes and changes the landscape as the last plugin has it, and says in which plugin. Worldspace scale refs position takes more than 50,001 references. Generate Large References takes the size of an object as the plugin or the last of its masters has it. LODGen writes the data folder that was chosen. Weather Editor saves a cloud layer of an older weather of Fallout 4, and in Oblivion changes and copies the textures of the cloud layers, and copies the colors of a weather without those of the clouds.
* The bundled scripts Weather Editor, Worldspace browser, BASH tags autodetection, Find cell in worldspace, List master references and LOD Statistics treat Oblivion Remastered as Oblivion.
* In scripts, SaveToFile and LoadFromFile of a TStringList take an encoding as a second argument, AddPair an object, IsZero an epsilon and AddMasters its third argument: they were all refused with "Too many actual parameters". Without one a list is still saved in the encoding it was loaded with, or in the code page of Windows, which turns a character it lacks into a question mark; the bundled scripts that read their own texts back, "ExportImportTexts" and the translator of Fallout 3 and New Vegas, save them as UTF-8 now (older files are read as before), and so does the XML export of Oblivion's scripts, which named another encoding than it used. FullPathToFilename replaces <, >, |, ? and * too, which no file name can hold.
* The bundled script "Find records" finds the records of the chosen kinds when no element is asked for: it always said that there are none. "Jump to first matched" no longer ends in an error.
* The bundled script "ExportImportTexts" writes into the folder it offers: it wrote nothing, without a word, unless a folder without a backslash at its end was typed, and nothing either for records with a question mark, a star or the like in their names. A text that can not be written is named now. Where the name or the editor ID of a record is imported, its other texts are too: they were passed over. An imported text no longer gets a line break at its end. And the script does nothing when its second window is cancelled: it went on.
* "Conflict Status" also names the plugin a record is from among those whose change is overridden, unless it is the game's master. "Detect conflict between elements" names what an override has removed. "List records referencing specific plugin" no longer calls the plugin's own records overrides, and does nothing when its question is cancelled. "List LOD objects and meshes" lists a record that is selected in several plugins once. "Skyrim - List actors with more than one vendor faction" goes by the faction as the last plugin has it, and "Skyrim - Show references from location" by the FormID you see.
* "DDS - Find textures without mipmaps" finds textures that count themselves as the only mipmap, as most tools write it, and no longer lists a file it could not read.
* "Skyrim - Check edge links in navmeshes" goes on after a bad link, and names it: it stopped with an error at the first one.
* A number typed or pasted into an edge or a vertex of a navmesh's triangle, or into the triangle of a door's navmesh link, with a blank behind it is that number. It became 0, the first triangle or vertex.
* "Worldspace copy landscape" also copies vertex colours, normals, heights or layers a landscape does not have yet, and removes them where the source has none, as "Worldspace copy landscape area to another worldspace" does: such landscapes were left as they were and counted as copied.
* "Fallout4 - Workshop Menu Editor" puts a new keyword or list into the menu it is added to: it was made, shown there, and left out of the plugin's list. A list that can not take the entry, such as one that is still the game's own, is left as it is; an entry dragged into one was taken out of the plugin's list and lost.
* "Skyrim - Read Books Aloud" sorts the masters of its patch and says that it is done when all plugins are patched, and asks nothing more when its own plugin is not loaded.
* The bundled scripts "Renumber FormID" and "Change load order of FormID" change a record together with its overrides in other plugins and all that refers to it, or leave it and say what stands in the way. They ran without end when a record could not be changed, such as one of the game's master, left overrides under the old FormID, and stopped half way when a plugin that uses the record has not the master the new FormID needs. "Change load order of FormID" gave the references of a record to another one that had the new FormID already; and it refuses records of light and medium plugins, whose FormIDs it garbled.
* The bundled scripts about placed objects know every kind of them: "List used baseforms and statistics", "List used meshes from references", "List hardcoded forms from references", "List master references", "Remove excess references", "Remove percentage of references of specific object" and "Add enable parent to the refs of specific base object" left out creatures (ACRE), and some of them, "Change persistent flag" and "Put master references in the same cell as overriding references" other kinds as well. "List hardcoded forms from references" no longer lists 00000800.
* "Skyrim - Export and import weapons stats from spreadsheet file" writes the plugin a weapon is from and the one it was exported from in two last columns, and goes by them: with several plugins, a weapon could be given the stats of another weapon, or of another plugin's version. Files without these columns are still read.
* "Worldspace move references into another worldspace" changes nothing about a reference it has no cell for: the position was changed already when it stopped.
* Bundled scripts that keep a file beside the scripts, such as "Export list of cells", find the folder given with -S: too.
* The bundled script "NIF - Batch textures replacement" leaves materials (BGSM, BGEM) alone when "Replace textures inside material files" is not ticked: it changed them all the same. In a path that starts with a drive and Morrowind's Data Files folder it keeps the replacement; and it replaces the names of materials in meshes of Fallout 76 and Starfield too.
* The bundled script "NIF - Batch JSON converter" asks which way to convert. It did both at once, so that a second run over a folder replaced its meshes by those made from the JSON files of the first.
* These two, "NIF - Batch update tangents and bitangents" and "FUZer" name a file they can not read and go on with the next one: they stopped there.
* The bundled script "FNV - Export dialogues" (Fallout 3 and New Vegas) works out the voices of a line as the game does: from its conditions, which of them are joined by OR and which ask somebody else or have to be false, from those of its quest, and from an NPC's template; the creatures of a faction count too. Of a sample of 3,377 voiced lines of FalloutNV.esm, 98% get exactly the voices the game has files for (86% before), of 3,368 of Fallout3.esm 93% (74%).
* This script and "Export dialogues" (Skyrim) name the folder of the plugin a line is from. For a line that a plugin adds to a quest of one of its masters, such as Dawnguard's in quests of Skyrim.esm, they named the master's folder, where there is no such file; and the name of a light plugin's file has the number the game gives it. The last column of both, the script notes, is written now: it was named in the first line and left out of all others. Both take a topic and the quest's conditions as the last plugin has them, and a text with a tab or a line break no longer breaks the table.
* Skyrim, Fallout 4 and Fallout 76: copying NPC records no longer looks up the NPC's race for each of their tint layer indexes, and in Fallout 4 and 76 for each of their morph and face morph indexes, which makes it faster.
* Skyrim: Check for Errors reports a Menu Display Object set to anything but a static, and an ingestible's Addiction set to anything but a spell.
* Skyrim: for an effect shader's Ambient Sound and a weather's sounds, xEdit expects a SOUN record below form version 37 and a SNDR record from 37 on. Check for Errors reports the other kind: it no longer reports 16 effect shaders of the game itself, as 4.1.5t did, and reports four of the game's weather records.
* Skyrim, Fallout 4 and Fallout 76: a region's sounds take a SNDR record only, and so do a weather's in Fallout 4 and 76, as in the games' own files.
* Skyrim: the faction flag "Hidden From NPC" is now "Hidden from PC", as in the Creation Kit. A script that reads or sets the flag by its name needs the new one.
* Skyrim: a package's XNAM, named "Marker" until now, is the number "Next Index", and a race's MPAI, named "Unknown" until now, is the number "Index". Both were shown as bytes in hexadecimal, so a script that reads or sets one gets other text: 14 where XNAM gave 0E, 1 where MPAI gave 01 00 00 00. An MPAI that xEdit adds to a race now holds its index; it was empty.
* Skyrim: an image space modifier's blur radius bits, a magic effect flag (No Spell Cost Contribution), a weapon flag (Override - Damage to Weapon Mult) and the four rain simulator values of a water have names.
* xEdit's LOD generation again leaves a worldspace that uses its parent's LOD data, such as Fallout 4's Diamond City, out of its list: since 4.1.5h it was offered. Where several plugins change a worldspace, the winning override decides.
* Skyrim, Fallout 3 and Fallout: New Vegas: in xEdit's tree LOD, a tree whose billboard gives no size gets the width and height of its object bounds: it got 0 for both.
* The bundled "Worldspace browser" script also takes the regions and references of the child worldspaces that use the shown worldspace's land, such as Whiterun's: it left them out.
* Skyrim and Fallout 4: a room marker's header shows "Master Room", as the Creation Kit does, instead of two unknown bytes.
* Skyrim and Fallout 4: the byte after a quest stage's flags is unused: it holds leftovers, and an override that differs in nothing else no longer counts as a change. The same goes for the last byte of a room marker's header.
* Skyrim: record flag 7 of a placed object is "Turn Off Fire", as in the Creation Kit.
* Skyrim, Fallout 4, Fallout 76 and Starfield: Check for Errors accepts every kind of placed object in a location's lists of removed references, as in the lists they remove from; it reported all but objects and actors.
* The bundled script "Remove invalid entries from from lists" keeps a leveled list's valid entries, a script's properties that are numbers or texts, and the items of an Oblivion NPC. Since 4.1.5m it removed every entry of the leveled lists of items, NPCs, creatures and spells it was applied to. In earlier versions too it removed those properties, and in Oblivion every item of an NPC. If you used it on a plugin, compare the plugin's leveled lists, script properties and Oblivion NPC items with their masters.
* More bundled scripts asked records for fields by names xEdit's definitions no longer have, and read or changed nothing there. They use the present names now:
* Assets manager lists the world models, the female models and the icons of Fallout 3 and New Vegas armour (of these it listed only the male worn model), the cloud textures of Fallout 3, New Vegas and Fallout 4 weathers and the last three cloud layers of Skyrim's, Oblivion's tree billboards, the body models of Oblivion's races, the head models of Skyrim's races, the ragdoll templates of Skyrim's armour, and the files of Fallout 4's music tracks. It no longer stops with an error at a Fallout 4 race or load screen.
* LODGen for Skyrim uses the meshes a static names for its distant LOD levels, and LOD Statistics and List LOD objects and meshes name those meshes in their reports. LODGen no longer offers a worldspace that uses its parent's LOD data, keeps the chosen worldspace with its export file and destination when a preset names one it does not offer, and does not start LODGen.exe when the export stopped with an error.
* LODGen, objects: the LOD has its textures again when the name of the output folder ends in "Textures" ("LOD Textures"): every block named an atlas that was not there. Fallout 4: the atlas holds the textures of materials a LOD mesh names with .BGSM in capitals, 22 more in the Commonwealth, most of Boston's buildings, and ten textures named with _d.DDS in capitals get their own specular map in place of a plain white one; a LOD material that is swapped for one with a blank in its name gets that one, not the placeholder texture; level 32 can be chosen for a specific chunk. Fallout: New Vegas: eleven textures, the red and the black canyon rocks among them, get the normal map their LOD mesh names in place of a flat one. A worldspace too small for an atlas no longer takes the map of the one made before it.
* LODGen for Skyrim SE: a full run marks the large references also where a level other than 4 was left behind in the box of a specific chunk. LOD generation from the menu leaves "Objects LOD" as it was chosen in LODGen mode; it switched it off for the next run there.
* Skyrim - Remove invalid entries removes invalid entries from leveled lists. BASH tags autodetection compares an entry with the master's entry of the same object for Delev and Relev, not with the master's first entry. List master references lists the objects of Oblivion's leveled lists.
* Weather Editor shows and writes the cloud speeds of Skyrim's and Fallout 4's weathers. Scale trees references scales Oblivion's trees with "tree" in their file name, as it does in the other games.
* Worldspace displacement also moves the worldspace's bounds, and takes a Starfield cell to be 100 units.
* Import SCLP bone weights imports the bones of an SCLP file into a Fallout 4 armor addon: it never finished. The addon stays as it is when the file holds no bone to import.
* Read Books Aloud sets the sound file and the marker of the records it makes, and makes none for a book that already has scripts.
* Export dialogues finds the voices of a quest alias filled by a specific reference, a unique actor or conditions on an actor, a voice type, a faction, a class or another alias, and of a scene's actor. The New Vegas version finds those of a GetIsID condition's actor, of leveled NPCs and of placed creatures.
* Worldspace browser: Regional Weather and Jump to Cell tell weathers and cells of different plugins with the same local FormID apart.
* In scripts, NifBlockList reads Fallout 4 meshes: it misread their headers and stopped with an error. It also names the shapes of Skyrim Special Edition and Fallout 4 meshes (BSTriShape, BSSubIndexTriShape, BSMeshLODTriShape, BSDynamicTriShape) and Fallout 3's BSSegmentedTriShape, which it listed without a name.
* The bundled "Check for invalid alternate textures" script checks Skyrim's armor addons (their worn and first-person models) and weapon scopes, which it skipped, and in Skyrim Special Edition it no longer reports every alternate texture of a mesh as naming a node the mesh does not have. A mesh it can not read is reported as such.
* The bundled "Remove duplicate references" script treats a reference with patrol data as one to keep in Skyrim and later games, as it did in Fallout 3 and New Vegas; before, of two duplicates, the one with the patrol data could be the one removed.
* The bundled "Remove invalid entries from from lists" script removes region sounds that link to nothing in Oblivion, Fallout 3 and New Vegas, and an Oblivion NPC's AI packages that link to nothing, which it left; in Oblivion Remastered it takes the same fields as in Oblivion.
* The bundled "Replace model file name" script no longer stops with "Does not support editing" on an armor addon that has a male first-person model (Skyrim, Fallout 4 and Fallout 76), replaces its female first-person model, which it never read, and changes only the models a record has.
* The bundled "Skyrim - List actors with more than one vendor faction" script lists those actors again in Skyrim, Skyrim Special Edition, Skyrim VR and Enderal: since 4.1.5q it listed none there, as it read a faction's flags by a name the definitions no longer have. In Fallout 4, Fallout 76 and Starfield it reads them as before.
* The bundled "Create Shared Infos" script runs in Skyrim Special Edition, Skyrim VR and Enderal, where it showed "Supported games: Skyrim" and stopped, and creates a new shared topic again: since 4.1.5b that stopped with "'IDAT' is not a valid integer value". It shares dialogue responses only when every one of their lines is the same in text (letter case included), emotion, response number, sound, emotion animation, idles and notes: it compared the last line's emotion and text only, so a response whose other lines differed could be linked to another's and play its lines in game. A linked response keeps no lines of its own, as in the Creation Kit's records. The shared response is a new record, so its voice files need its own name: the script renames or copies none. The script knows a shared topic by its subtype name, as the Creation Kit marks it, so it leaves the responses of every such topic alone and offers the plugin's own shared topics to add to: it knew only those whose subtype number agreed (13 of Skyrim.esm's 159), and could offer another file's.
* Fallout 4: a quest alias filled by another quest's alias (External Alias Reference) names that alias "Alias", as Fallout 4's External Alias Location and the other games do: since 4.1.5q it was named "Ref Type". A script that reads it by that name needs the new one.
* Fallout 4, Fallout 76: a field that names a quest's collection of aliases (an objective's target, a condition, a script's property) shows the name, "040 Attackers" instead of "040"; and the link of a script's property leads to the alias itself. The game stores a collection as two entries of the same number, and xEdit took the first, which has no name; the drop-down list had both.
* Building reference information is faster: most lists of fixed-size entries in a record, such as a navmesh's vertices and triangles, are no longer read entry by entry whenever their record is read, only when something reads the list itself. The FormIDs of a value whose layout is always the same, such as a keyword list, a link or the object a reference places, are taken from the record as it is stored, without reading the value field by field. That matters most for Starfield, whose references are built in about a third of the time.
* Building Starfield's reference information takes about a quarter less time still in the 64-bit version: memory for large blocks, such as the data of a large compressed record, no longer goes through one lock that all threads waited for.
* Starfield: the FormIDs inside Reflection data (layered material swaps, effect sequences, weather settings, the references of navmesh splines and more) are known to xEdit. They follow when masters are added, sorted or cleaned and when a FormID is changed, a master only they need stays, they are listed under Referenced By, and Check for Errors looks at them. Before, a plugin made in the Creation Kit could come out of these operations with such FormIDs naming the wrong record.
* With "Backup plugins" switched off, a save that can not take the plugin's place (for example because another program holds the new file open) no longer leaves the Data folder without the plugin. The old file is moved aside first, put back if the save fails, and deleted once the new one is in place.
* The View tab: a closed row no longer says one of its members twice, such as the model of a destruction stage. A closed list whose only entry has no text gives the number of its entries, where it said nothing. Ctrl+click on a closed list no longer leads to the record of an entry whose text was too long to show. One of a name like Blur Radius is no longer called a "blur radiu".
* Starfield: Check for Errors no longer reports old navmeshes in Starfield.esm, whose vertices have 12 bytes (contributed by robertgk2017)
* Starfield: Check for Errors no longer reports NPCs that take their traits from a template, location aliases that are filled from the planet or system of another alias or by a planet content request, and the unused alias of FX actions in scenes. The alias of Create Matching Ref is read with its right size (contributed by robertgk2017)
* Copying data whose layout depends on another value keeps all of it: values that could not be copied, or that showed the same text already, were missing in the saved plugin, an array with a fixed number of entries of different sizes stopped with an assertion failure, and a decimal number could lose its last digits (contributed by robertgk2017)
* "Copy as override into" and the other copies of a whole record carry over the values that only xEdit itself changes. They were left at their default without a message (contributed by robertgk2017)
* The first edit in a record updates the values that depend on it, such as counters. They were only updated from the second edit on (contributed by robertgk2017)
* BSArch and BSArchPro do not compress Starfield's terrain files (.btd), which the game needs uncompressed, unless they are ticked for it in BSArchPro (contributed by robertgk2017)
* Fallout 76: conditions added to a faction that has Entry Checks are saved before them, next to their count. They were saved after them (contributed by robertgk2017)
* The list of what to collapse on the View tab of the Options has the right size when Windows display scaling is above 100% (contributed by wxMichael)
* An object or crowd property with the value "Default" or "Min" is shown with that value instead of causing an error (contributed by robertgk2017)
* A compressed record whose data is complete but does not match its checksum is read, with a warning in the Messages tab. It was shown as empty, and a copy of it lost its data. FalloutNV.esm has one, the landscape 00150FC0 in The Strip (contributed by robertgk2017)
* Oblivion: Check for Errors no longer reports creatures without Model List Textures, which older versions of the Construction Set did not write (contributed by robertgk2017)
* Starfield: a terminal menu item whose Type does not match its Submenu or Display Text, as plugins made with SF1Edit before 4.1.5d can have, no longer makes the rest of the menu unreadable. A copy of such a menu lost those items, and Clean Masters did not renumber their FormIDs. Check for Errors reports the Type, and correcting it keeps the submenu (contributed by robertgk2017)
* A drop in the View tab, and Copy to selected records, no longer puts data on a scene action, a package, a perk entry point, a gameplay option or a terminal menu item that does not fit its type, such as a package block on a dialogue action. Items that are already wrong can still be copied as a whole (contributed by robertgk2017)
* View tab: a closed row that says a text with a line break in it, such as a quest's log entry, puts a space there. The words on both sides ran together, and the row was two lines when it was copied, in a script's GetSummary and in xDump.
* Oblivion, Fallout 3, New Vegas, Skyrim: the closed row of a race's skill boost that takes away reads "-5 Blade", no longer "+-5 Blade".
* Fallout 4: the closed row of a quest's log entry shows its text. It showed the next quest in that place.
* Fallout 4, Fallout 76, Starfield: the closed row of an actor value property shows the value as it is stored, "Health = 111100". It was cut to five digits, "1.111E005".
* Fallout 3, New Vegas, Skyrim, Fallout 4: the closed row of a perk's effect whose rank is greater than the number of ranks shows the rank beside the warning.
* Fallout 76: the closed row of a quest's objective shows its targets as well, and that of an alias its flags. The alias showed its conditions in that place.
* Fallout 76: the closed row of a scene's phase fragment reads "Script:Fragment". The colon stood behind the fragment.
* Fallout 4: the closed row of a quest's script fragments shows the fragments, and how many properties the script has. It showed only the script's name.
* Skyrim, Fallout 4, Fallout 76: the closed row of a script's property that holds an object leaves "Alias[None]" out where the object is no alias. In Skyrim's older form an alias stood behind its quest; it reads "Alias[000 ErandurAlias] on DA16 [QUST:000242AF]" in both forms now.
* Fallout 3, New Vegas, Skyrim, Fallout 4: the closed row of a leveled list whose only entry has extra data (owner, condition) says "<1 leveled list entry>", as it does without that data. It showed the extra data and not the item.
* In scripts, AddRequiredElementMasters for an entry of a list in Starfield's Reflection data also adds the masters that the rest of the entry needs, such as the file of the event of a weather's sound.
* Starfield: Check for Errors no longer reports the empty blocks of a surface pattern's "Master - Surface Block Forms".
* In a comparison of different records, "Unhide All" in a column's popup menu unhides the versions of that column's record. It always took the first column's.
* Back and Forward in the View tab no longer lead to a record that was removed together with its cell or group.
* The Referenced By tab shows references that were found while another tab was open, as by "Build Reference Info": it kept its old list.
* Fallout 76 and Starfield: the closed row of a place in a worldspace's Cell Water Height Locations showed the cell's Y as X and its X as Y, and that of a Region Editor Map's bounds called its north-west and south-east corners Min and Max.
* New Vegas, Skyrim: the last two types of an actor's sounds were off by one. "PlayRandom/Loop" was shown as "Jump" and "Jump" as "Auxiliary 8", and choosing one of them stored the wrong number.
* An error while a picture is saved or converted (the atlas of a LOD that another program holds open, for example) ended in an access violation or in a message without a text. It says what is wrong now.
* Starfield: the fields Parent Node and Linked Node of a snap link, of a placed object as of a ship blueprint, show the snap node they lead to, and Ctrl and a click leads there. Since 4.1.5g they showed only its number.
* The View tab: most closed lists that say only how many entries they have use a word for these entries: the navmeshes of a precomputed path are "<3 navmeshes>", the topics a response links to "<2 topics>". Before, such a list repeated its own name: "<3 path>", "<2 link to>". One entry is no longer called an "aliase", a "branche" or a "vertice", and the mods of a Starfield legendary item no longer "modss".
* Fallout 4, Fallout 76, Starfield: the closed row of a script's property that holds a list with one struct of several members says "<1 struct>". It gave the number of that struct's members, "<6 struct>", as if there were six structs.
* Starfield: the closed row of a snap template's node names the number it ends in, "display case slot 0".
* A value entered right after its type was changed, such as the Comparison Value of a condition after Use Global was taken off, keeps what was entered. It went back to 0 the next time its field was opened (contributed by robertgk2017)
* Skyrim, Fallout 4, Fallout 76 and Starfield: changing the Type of a package's Data Input Value, or the Branch Type in a Skyrim package, now replaces the data that belongs to the old type (contributed by robertgk2017)
* Starfield: packages know the Data Input Type Scene (contributed by robertgk2017)
* Scripts: GetNativeValue and SetNativeValue on the Radius (XRDS) of a placed light now use the full radius, as the View tab and GetEditValue do, instead of the stored difference to the base light (contributed by robertgk2017)
* A condition on a quest alias shows the alias's name, and offers the quest's aliases, in Fallout 76's gameplay rewards and activators and in Starfield's condition forms as well: these records name their quest. In a record that names none, such as an idle animation or a magic effect, the condition shows the number of the alias, and Check for Errors says that it can not be resolved. Both showed nothing there.
* Fallout 3 and New Vegas: Cleanup Injected empties a script inside a record, such as that of a quest's stage, when it names an injected record, as it does in Oblivion. It took only that reference out of the script's list, and the compiled script, which goes by the places in that list, then found another record there or none. The copy in the plugin that injects the record keeps the script.
* The View tab no longer offers to move an entry up or down, by menu or by Ctrl and the cursor keys, where its place in the list is what it means: the references of a script in Oblivion, Fallout 3 and New Vegas, the vertices and triangles of a navmesh, the phases of a scene, the inputs of a package, the script fragments of a response, a package or a scene, the morph keys and values of a face in Fallout 4, and every list with a fixed number of entries, such as the male and female voice of a race, skills or cloud layers. Moved by mistake, an entry took the meaning of another, without a warning. In scripts, MoveUp and MoveDown leave such a list as it is and ReverseElements says that it can not be reversed.
* Fallout 4: the components of an item that has Component Display Indices stand in the order they are stored in, as each index belongs to the component at the same place. They were sorted by FormID while the indices were not, so an index stood beside another component. Removing a component, or dropping the whole list onto another version of the item, stored the components sorted, so that the indices then belonged to others; after a drop the comparison still called the two versions identical. After removing a component, remove its index too. Components without display indices are sorted as before.
* Cleanup Injected no longer takes an entry out of a list whose entries are referred to by their place or number, such as the edge links of a navmesh or, in Skyrim, the nodes of a skill's perk tree. What referred to the entries behind it, or to the one taken out, then meant another one or none. Such an entry stays now, and the message says that not all injected references could be removed. A script is still emptied as a whole.
* Fallout 76: a region that places objects lost them when it was copied into a plugin, and xEdit could end without a message; adding such data to a region did the same. The number of objects is worked out from the size of their data, and where there were none yet, the size was worked out from the number of objects.
* REGN \ Region Areas \ Points - Apply Fixups now matches the order of the points to the master. It could turn them away from it before (contributed by robertgk2017)
* FO4/FO76 \ NPC_ \ Morph Keys - The order set by Apply Fixups is now saved (contributed by robertgk2017)
* Entries of a sorted list that have the same sort key, for example an actor that is in one faction twice with different ranks, keep their order when a record is copied or edited. In lists like that one the place of their data in memory decided until now, so the same work could be saved differently each time.
* When a record is copied that has subrecords xEdit does not expect in it (unknown ones, or one twice where there should be one), the messages say which of them are not in the copy. Until now nothing was said of it when the copy was made.
* Fallout 3 and New Vegas: the package flags "Sit Down" (Use Item At) and "Remain Near Reference to Guard" (Guard) are shown and kept again. Since 4.1.5p they stood one bit too high, so they never showed, and a copy of such a package lost them.
* "Undelete and Disable References" goes by the filter the tree was made with. A filter that was asked for and then cancelled when it asked for the files could make it refuse a tree filtered for cleaning, or allow a flattened one, and a jump to a reference shown under another cell could miss it.
* In a filtered tree, records that are gone because their cell was removed, or because a copy with overwriting replaced them, go from the tree wherever the filter shows them.
* A copy of a partial form has the members the partial form holds, such as a location's lists of added and removed references, or a quest's scripts, in Fallout 4 and later. It had the Editor ID alone.
* "[Deep] copy as override (with overwriting) into...", with which a plugin is merged into its master, emptied records of the master that the plugin holds as partial forms: the master's own quest, cell, location or worldspace became a partial form with little more than its Editor ID. A version of the record that loads before the partial form keeps its data now and gets what the partial form holds.
* With `-AllowMakePartial`, Remove "Identical to Master" records and Quick Auto Clean keep a partial form that holds something of its own, such as the lists of a location in Fallout 4 and later. They removed partial forms without records below them whatever they held.
* Copying a record, or editing its flags, keeps flag bits that xEdit has no name for and calls unused. They were cleared without a word, though the games' own records set some of them, such as bits of a package's Interrupt Flags in Skyrim. As before, the View tab does not show them and they do not count as a conflict.
* Conflict detection now counts a subrecord xEdit does not know, as a game update may bring, and the second of two where a record takes only one. A version of a record that differed from its master in nothing else was shown as Identical to Master, and removing "Identical to Master" records, Quick Auto Clean and Create Delta Patch, which go by that, dropped it. The View tab has no row for such a subrecord.
* Taking the flag "Partial Form" away from a record says in the messages what the partial form held itself, such as a location's lists of added and removed references in Fallout 4: it is gone, as the record becomes a copy of the last full version.
* The tool mode that only counts records Identical to Master (-CheckForITM) counts a cell, worldspace or dialogue topic whose records below are all identical as well. Cleaning removes such a record together with them, so the number was too low.
* Fallout 4 and Fallout 76: with the option "Simple records" on, its default, the references in a navmesh's PreCut map (MNAM) were not known as FormIDs. They kept their old numbers when a plugin got another master or its masters were sorted, when a reference was renumbered, and when the navmesh was copied into another plugin, and so named other records. A plugin with such navmeshes that was changed this way with an older version may hold wrong references there.
* A record that was selected while the plugins were still loading or their reference information was being built is shown with all its versions once that is done. It was shown alone, in one column, until it was selected again.
* "Deep copy as override (with overwriting) into..." of a selected cell, worldspace, dialogue topic or quest replaces the target's version of that record as well. Only the records below it were overwritten, the record itself was left as it was. Where the target has no version of it, the selected one is copied, also one that is a partial form; it could be another plugin's version, or the full record of its master. Morrowind is as before.
* Copying with overwriting a dialogue topic or cell that the target plugin has below another quest or in another block keeps what only the target has below it. The target's version was taken out with all its responses or references, without a message. Without overwriting, where the target had nothing below its version, the copy failed with an assertion and brought no responses or references.
* Copying with overwriting a deleted cell, worldspace, dialogue topic or quest, with "yes" to removing the target's version, no longer brings that record back together with the records below it.
* Copying a record keeps the "Reset Hours" of a response and the subtype number of a Skyrim dialogue topic as the source has them. They were rounded to what the View tab shows, or looked up anew.
* Renumber FormIDs from..., Inject Forms into master... and the Compact FormIDs commands: where an override of a renumbered record could not get the new FormID, for example because its plugin does not have the new master, the references to that record kept the old FormID in every plugin, the record's own among them. They get the new one now, and the message that errors have occurred still comes.
* A version of a record that differs from its master only in a value the master's older form version has no place for, such as "Is Snow" of Skyrim SE's materials, is no longer "Identical to Master", so cleaning keeps it.
* Where the last plugin has a partial form of a record, the version in front of it is recognized as the winner of a conflict in what the partial form does not hold, also in the record flags.
* Starfield: a biome with a Noise Scale or Texture Scale of 0, which the Creation Kit saves as infinity, no longer raises an overflow error in the View tab (reported on Discord)
* The Referenced By tab follows the record it is shown for. A record that was removed while the tab was in front, by a script for example, stayed listed, and double-clicking it could end xEdit with an access violation. The selection and the place in the list are kept when it is filled again.
* A version of a Default Object Manager that sets an entry back to the master's value is no longer called plain "Identical to Master", and so removed by cleaning, when a later plugin's list does not have the entry.
* Skyrim saves: the extra data of placed objects and actors is read for 24 more of its types, and each type has its own name (each one had the name of the next). In two saves looked at, most changed forms could not be read to their end; nearly all are now.
* Filters with "Conflict status inherited by parent", such as the conflict and the cleaning filter: a cell, worldspace, topic or quest shows the conflict status of what is below it again. Since 4.1.5r it showed only its own as soon as it was drawn.
* Navigation tree: a plugin that "Filter by filename" hides stays hidden when a filter is applied or removed and when the plugin is changed in the View. Enter in that box selects the plugin it goes to.
* View tab: Back returns to the record from which Ctrl+Click on a column header, or "Jump to" in its menu, led to another one.
* View tab: Ctrl+X, Ctrl+V, Ctrl+Up and Ctrl+Down are refused while plugins are loading, and show the edit warning, like every other way to edit.
* FormID search: where a filter left only a later version of the record in the navigation tree, that version is selected.
* "Apply Filter for Cleaning (selected files only)" leaves ModGroups and "Only Show Master and Leafs" as they are when its file selection is cancelled.
* A plugin with a damaged record inside a cell, worldspace or topic is reported with what is wrong with it. The message was "Assertion failure", and closing xEdit while a plugin was loading could end in an error box for the same reason.
* A cell moved by its "Worldspace", or from Fallout 4 on a topic moved by its "Quest", takes its references or responses along. They stayed below the old worldspace or quest, without their cell or topic.
* Scripts: a number of another kind of record given to the "Cell", "Worldspace", "Topic" or "Quest" of a record, which moves the record, is refused with a message. It ended with "Assertion failure", the field changed and the record where it was, or moved the record below one that can not hold it, a reference below a topic. A copy of the wrong record could be left in the plugin. The same went for a FormID typed in the View tab while the checks of FormIDs are switched off.
* A plugin with a dot in its name, such as "My.Mod.esp", reads the archives its own ini names (Skyrim). It read "My.ini", which can be the ini of another plugin.
* Scripts: wbCopyElementToRecord copies an entry of a sorted list inside a subrecord, such as a Papyrus script, to a record that has one such entry or none. It stopped with "Assertion failure" there.
* A record with a subrecord that has no place left, because it stands there twice or further down than it belongs, shows what stands behind it. Everything from there on was left out: the View tab did not show it, and a copy of the record was made without it. The messages name the one subrecord now, not all that follow it.
* "Copy as new record into...": where a record points at itself, the new record points at itself too. The conditions and script properties of a copied quest that name the quest, or a faction's relation to itself, still led to the record the copy was made of.
* Localization Editor: typing into the text, or a right click, with no row selected no longer ends in an access violation. Localize Plugin can be left with Cancel while the translation files that are ticked do not come in pairs.
* The lists of modules and ModGroups: Select All, Select None and Invert Selection leave out what the filter hides. A preset leaves out a plugin whose master is missing, which could not be unticked and kept OK off. A double click on the check box of a ModGroup or on a plugin below it no longer closes the list and unticks the others. A * typed into the filter does not invert the ticks. In a list of files a double click takes that file alone also when another one is selected.
* Edit ModGroup: answering No, or leaving with Cancel, keeps the CRC32s as they were. Deleting items until fewer than two are left is told at once; OK took the whole edit back without a word.
* ModGroups: editing, deleting or updating one ModGroup keeps the comments of its .modgroups file, the order of the ModGroups in it, a second one of the same name, and letters that are not in Windows' code page. A name the file has already is asked for again.
* Update CRC in ModGroups: only the modules chosen in the first window get their current CRC32. The other modules of a chosen ModGroup got theirs too.
* "Check for Circular Leveled Lists": Starfield's leveled lists of forms, pack-ins and space cells are checked too, and circles are found in Fallout 76's leveled lists, where the check did not see the entries. The messages say when the check is done.
* Log Analyzer: errors and warnings are counted however the game spells them ("Error:", which most Papyrus logs have, was passed over), light plugins stand apart, each with its own numbers, a line that ends exactly with a block of 4096 bytes is no longer lost, the times of an Oblivion profiler log are read on systems that write numbers with a comma, and the column Name sorts records by their name.
* The search in the window of a text (Ctrl+F) finds words typed with a capital letter while "Match case" is off. It said there was no such text.
* Starfield: Quick Auto Clean, Check for ITM and Apply Fixups no longer take out the worldspaces that a plugin made with an older Creation Kit puts on a planet. If they were the plugin's only change to the planet, it was called "Identical to Master" and cleaning removed the whole record.
* "Copy as spawn rate override" works again. Since 4.1.5t it ended with an access violation, and scripts that add a copy of a list's own entry with ElementAssign(..., LowInteger, ...) got nothing.
* A filter that is canceled leaves the whole navigation tree, not half a tree that was called "All" and did not show changes any more.
* Weapon, Armor and Ammunition Spreadsheet: Cancel in the selection of plugins no longer leaves an empty sheet that does not ask again; Cancel in the selection of keywords keeps the saved keywords; a record that was removed since is no longer an error when the sheet is shown again, nor is a cell dragged below the last row.
* Commands of the context menus that acted on something else than they were offered for: "Copy Idle" copies the checked groups, not the highlighted ones, and corrects the paths in every selected plugin; "Copy as wrapper" and "Copy as spawn rate override" are offered when only leveled lists are selected; "Renumber FormIDs from...", "Compact FormIDs" and "Inject Forms into master..." when one plugin is; "Change FormID" leaves a selected File Header alone; "Localize plugin" looks at the focused plugin; "Create ModGroup" is not offered for a comparison.
* "Remove" in the header of a column of the View tab and in "Referenced By" says so when the records inside a cell, worldspace, topic or quest are removed with it, as the navigation tree does.
* "Remove Identical to Master", "Undelete and Disable References" and "Set VWD for all REFR": with several plugins selected the window stays locked until the last one is done, and the LOOT information holds the counts of each plugin (it held the sum, for the last one); Cancel stops them; a selected cell, topic or group is processed itself, not only what it contains.
* Referenced By: with "OR" between name and signature the filter works when one of the two is empty.
* "Compare To" makes its copy of a file such as "My Mod 1.2.esp" under a name that is free; "Create Delta Patch" refuses a name that can not be a file name; both say so when the file can not be copied.
* Scripts with "Mode: Silent": messages from Initialize and Finalize are shown again, as those from Process are.
* "Apply Script": a changed script is no longer lost without a question. Escape, Cancel and the close box ask first (one Escape in the editor threw everything away). Cancel, there or in the dialog for the name of a new script, keeps the window and what was typed.
* "Apply Script": Save and "Yes" also save while the filter matches no script. A new script saved in a subfolder or in another folder is saved there the next time as well, not over the script of the same name in "Edit Scripts". The list always names the script that is in the editor.
* "Apply Script": a script in UTF-8 stays one when it is saved, and one with letters the system's code page lacks is saved in UTF-8; such letters became question marks. A script that can not be read is reported, not shown empty. Tab over whole lines no longer joins the next line to them.
* A script whose file name ends in the name of the game in capitals (Clean.SSEpas) starts xEdit for that game.
* -C:<folder> without a backslash at its end stores the caches in that folder, not beside it.
* The folder of the saves is found where the game has made no folder under "My Games" yet. Fallout New Vegas from Epic reads its own Plugins.txt with -M: as well.
* Options, filter and LOD generation: Escape closes an open list, not the whole window with everything that was changed in it.
* Filter: a preset whose name was typed with a blank in front or behind is found again.
* Adding a cell to a worldspace: typing X or Y chooses "Temporary"; with "Persistent" they were ignored.
* What's New: the search begins again at the top behind the last place, F3 works in the search box, and Escape closes the window when the box is empty.
* Game link: where a filter leaves the winning version of a record out of the tree, the last version that is left is selected and shown.
* "Create Delta Patch" asks the warning before the first edit before it asks for the file; answered with no later, it left a loaded copy that was no patch. A text changed in the window that a double click opens asks that warning too.
* "Create Delta Patch": a placed object, cell, topic or response that stands in another cell, worldspace, quest or topic in the newer version, with nothing else changed, was left out of the delta patch. Where its old place is gone in the newer version, merging the patch into the older version lost it.
* "Create Delta Patch" could stop with an assertion where a cell, worldspace, topic or quest of the older version has a FormID that the newer version uses for another kind of record.
* "Copy as override": where the plugin uses the FormID of the copied record, or of the cell, worldspace, topic or quest it belongs to, for another kind of record, the messages say so and nothing is copied. With overwriting, the copied record takes the place of the one that has its own FormID; an actor copied over a placed object in the same cell became a placed object without its position.
* "Create Delta Patch": a placed object that is persistent in the older version and temporary in the newer one was saved as persistent in the delta patch.
* "Copy as override (with overwriting)" into an earlier file, as to merge a plugin into its master: a worldspace keeps its Large References, Max Height Data and Visible Cells, which the override in a plugin made with xEdit does not have; they were lost from the earlier file. A delta patch brings those of the newer version, also where nothing else has changed.
* BSArch, BSArchPro: a file in a folder such as "meshes", "textures" or "Data" directly below the folder that is packed gets its name from there. The first such folder anywhere in the path counted, so that a mod kept in D:\Data\MyMod was packed below "mymod\", "interface\music\" became "music\", and a file in "textures\data\" stopped the run.
* Create Merged Patch (Oblivion, Fallout 3, New Vegas): when one plugin deletes a leveled list, container or other list that a later plugin has whole again, the patch no longer loses the master's entries. A list that plugins changed and the last one deletes is left out, and a message says so.
* Skyrim Special Edition, Fallout 4, Fallout 76 and Starfield: English texts are read as the game reads them, as UTF-8 and only where they are none in code page 1252, so "Kyne’s Peace" no longer shows as "Kyneâ€™s Peace". They are still written in 1252, and in UTF-8 where 1252 lacks a letter, which became a question mark before. A string table that is UTF-8 stays UTF-8. `-cp-trans`, a `.cpoverride` file and `[cpoverride]` in the settings file work as before.
* When the plugins chosen at the start can not all be loaded, because one can not be read or loading was canceled, no plugin can be edited or saved any more. xEdit said so before ("Editing is disabled"), but both were possible, without the plugins that had not been read and without the records that refer to what was changed. Untick the plugin that can not be read and load again.
* -MasterUpdate, -MasterRestore and -OnamUpdate: when a plugin can not be saved, as in a game folder xEdit has no rights to, the window closes when it is told to and no longer says "All Done". It tried the save again at every close and stayed open.
* View mode, and Edit mode where nothing can be edited: the View's menus offer what only reads as well: "Compare referenced records in this row", "Stick to", and in a column's header "Jump to" and hiding a version. Fallout 76, which is always in View mode, had none of them.
* A condition on a quest alias shows the alias's name in messages with an Owner Quest, and in Fallout 76's factions, furniture, talking activators and traps, as well.
* With `-AllowMakePartial`, a worldspace that is copied along as a partial form has the bounds of its source. It had default values, and its table of offsets was too small.
* With `-AllowMakePartial`, "Copy as new record into..." makes a full copy of a worldspace, quest or location. It made a partial form with nothing but the Editor ID.
* Copying an actor keeps a Level Mult with three decimals. It was rounded to the two that the View tab shows.
* "Compare", in the window that a double click on a value opens, starts bcomp.exe by default. With bcompare.exe, changes were lost when Beyond Compare was already open. If you have chosen bcompare.exe as the tool, choose bcomp.exe in its folder instead.
* TES5 \ RACE \ Head Data - The Male and Female Head Data Markers now always belong to the head data behind them, with fixups on or off. Markers without head data are left out, Apply Fixups adds missing ones (contributed by robertgk2017)
* A partial form copied with "Copy as new record into..." is a record of its own, without the flag: there is no master the rest of it could come from.
* With `-AllowMakePartial`, a deleted worldspace, quest or location is copied as deleted. The copy was a partial form that deleted nothing.
* BSArchPro: the menu opens when all files were selected with Ctrl+A or "Remove Unselected" was used (an access violation), and its commands are for the selected file, not for one that was selected before; "Unpack Selected" is there when one of the selected files comes from an archive, and unpacks a renamed file under its new name; Delete, Cut and Paste in the filter count; files that are in the list already are not added again by "Add All"; a version in the name of a mod ("MyMod v1.2") is no extension
* BSArch: a folder with a plus in its name can be packed; an archive of the current folder is unpacked there whatever its folders are called; a file that is no archive ends with exit code 1
* BSArch: `-split` takes a size in MB as well (`-split:512mb`). A plain number is GB as before. `-split:2gb`, which used to switch splitting off, is the same as `-split:2`; a size below zero or one that is no number stops with an error (`-split:no` counts as 0). A source that does not exist is said to be not found; the others are packed as before.
* BSArch, BSArchPro: packing stops with an error at a file the archive can not hold: one that takes 1 GB or more in a .bsa (Oblivion to Skyrim SE), one that would start beyond the first 4 GB of a .bsa, and one of 2 GB or more in any archive. Such a file came out of the archive empty, cut off, or as another one's data.
* xDump: an error during -sro or -sroe is shown; -xbloat counts beside -xg, -xcbloat beside -xc; -xcg without -dg leaves the whole group out; the export for the UESP wiki names lists of bytes and of subrecords, which had an empty type
* "Select Game Mode": Enter takes the game that was found and Escape closes the window while the search box has the focus
* "Game Files": a path with two backslashes in a row is found
* Script "Worldspace browser": "Save as Image with Overlays" saves the map with what is drawn over it, as it is shown, and "Undo" (Ctrl+Z) takes the last overlay or Clear back
* View tab: a calculation can be typed into a number field, "1000+100", "25*1.1" or "(12-4)/2", and is stored as its result, as the nearest whole number where the field takes no other. A script that hands such a text to a number field gets the error it always got (requested on GitHub).
* "Stick to" also holds while selected records are compared with each other (requested on GitHub).
* View tab: a column's header offers "Hide plugin ..." and, for each hidden one, "Unhide plugin": what "Hidden" does in the navigation tree (requested on GitHub).
* "Compare to..." and "Create delta patch using..." take one of xEdit's backups, "Mod.esp.backup.2026_12_30_...", and a file that waits to be renamed, "Mod.esp.save.2026_12_30_..." (requested on GitHub).
* "Compare to..." and "Create delta patch using..." read the texts of modules that keep them in string tables, as Fallout 76, Starfield and the games' own modules since Skyrim do. The tables beside the file you choose are used, loose ones or those in its archives; one that is not there is named in the messages. Until now the texts of the newer version read "<Error: No strings file for lstring ID ...>", or were those of the older version where the delta patch had the name of the module; merging such a delta patch lost texts. A record in which only the text has changed is found too. A delta patch of such a module is saved with string tables of its own, so its name must not be that of other string tables; xEdit suggests one.
* "Create delta patch using..." works with modules that hold links to themselves under too high a number, as versions of Realistic Water Two, NAT-ENB and other public mods do. Until now "Merge into master" refused such a delta patch with "can not take copies of the groups of ...".
* Fallout 4 and 76: the mark "Editor Only" and the name of a combination in an object template belong to that combination. Where a combination had none of its own, as the first one of many armors has not, xEdit gave it those of the next one, and so on down the list, and a copy or a merge of the record was saved that way: the first combination became "Editor Only", the last one lost the mark. A plugin that was saved so before keeps what it has; compare its armors and weapons with their masters.
* View tab: with "all rows" checked beside "Keep", the two boxes above the View search and hide nothing: Enter goes to the next row that is found. F3 and Shift+F3, in the boxes and in the View, go to the next and the previous one with and without it (requested on GitHub).
* Messages: when the background loader has finished, the errors and warnings it met stand together at the end, not only among everything else it said (requested on GitHub).
* Module Selection has a column "Version": the version in the file header of each plugin, 0.95 or 1.00 for example (requested on GitHub).
* Save changed files: where "Backup plugins" is off, the box says so in words: "NOT made". The choice is kept from one time to the next, which was easy to miss (requested on GitHub).
* Navigation tree: F4 and Shift+F4 go to the next and the previous record with changes that are not saved yet. The context menu has both while there are some (requested on GitHub).
* Scripts: copying a single flag into another record with wbCopyElementToRecord or wbCopyElementToFile no longer stops with "TwbValue.AddIfMissingInternal is not implemented" when the flags of that record have not been read yet (contributed by robertgk2017)
* Scripts: wbCopyElementToRecord and wbCopyElementToFile no longer empty the rest of a struct when only one part of it is copied into a record that already has it. Copying Male Head Data removed the female head data of a race, copying one keyword removed the others, and copying the textures of a model replaced its file name (contributed by robertgk2017)
* Scripts: wbCopyElementToRecord and wbCopyElementToFile also copy a flag of a subrecord that holds nothing but flags, a field of a structure inside another one, and a part of data that can be of several kinds, such as the quest stage of a perk's effect: they stopped with "... is not implemented". A field that the target's older, shorter form does not have is added, or an error says that there is no place for it; it was left out without a word. Where an entry of a list has to be made for the part, it has what the source's entry is told apart by, such as the item and the level of a leveled list or the quest of a perk's effect; these were empty.
* Skyrim: seven explosions from the first months of the Creation Kit, FXDragonFireExplosion and FireStormExplosion02 among them, are read by the layout they are stored in. Copied as override they had a force, damage and radius of zero.
* The menu's "Undelete and Disable References" changes the Z of a reference alone. X and Y were written again too, rounded to six decimal places.
* A text that is too long for its field is refused with a message: more than 255 bytes in an audio rule of a Starfield vehicle, more than 65,535 in a script's property. It was stored with a wrong length, and the rest of the data was read from the wrong place.
* Skyrim Special Edition saves: the script data is read. Its numbers are wider than those of Skyrim's saves, which xEdit did not know, so the names of scripts and variables were wrong, and most values with them.
* Skyrim saves: the scripts that were running when the game was saved are read. In most saves, what stands behind the objects of the script data was read from the wrong place.
* Skyrim and Fallout 4 saves: a script's action that waits to be done, such as Disable or MoveTo, is read by its own layout. It was read by that of the next kind of action.
* Fallout 4 saves: the script data is read, with the scripts that wait for an event. xEdit knew the format of the game's first months only: in later saves the names of scripts and variables were wrong, and most values with them.
* Skyrim saves: more of the changes the game stored is read: factions' reactions to each other, what was added to leveled lists and form lists, keyword data of locations, books read, encounter zones, relationships and story manager nodes. These were bytes without a meaning ("Undecoded Data").
* Fallout 4 saves: factions' reactions to each other, what was added to leveled lists, encounter zones, story manager nodes and merged instance naming rules are read.
* A cell or reference whose owner and owner's rank stand apart, as the Creation Kit writes some cells of Fallout 4 with their lock list between the two, showed "Ownership" twice, and a copy as override lost the owner. They are one again in every game from Oblivion on.
* Starfield: xEdit hung on an armor addon that lists the material swaps of one model twice.
* View tab, "Set to default", and SetToDefault in scripts: what depends on the field is brought up to date as when the same value is typed. The type of a condition taken back from "Use Global" this way kept the FormID of the global as the number it compares with.
* SNIFF: the Universal Fixer no longer reports sorted Controlled Blocks, or saves the file for it, when they are already in order (contributed by robertgk2017)
* Sniff: numbers that a mesh stores as half floats, such as the UVs of a BSTriShape, are rounded to the nearest value, as the Creation Kit does. They were always cut down toward zero, also when a mesh was converted to JSON and back. The same goes for the numbers of a Traversal in Starfield records in xEdit (contributed by robertgk2017)
* Sniff: "Optimize Animations" deleted quadratic and TBC keys with different values if their tangents were the same (contributed by robertgk2017)
* Sniff: replacing a color with "Vertex color painting" changed all colors but the searched one in Skyrim SE and Fallout 4 meshes (contributed by robertgk2017)
* Sniff: "Optimize mesh" could run options that weren't ticked (contributed by robertgk2017)
* Sniff: the Universal fixer deleted animations whose node name only differs in case or is also the name of another block, and could list a node twice in the object palette and the Extra Targets (contributed by robertgk2017)
* Sniff: null and repeated bones of skinned meshes are no longer removed, which moved the vertex weights to other bones (contributed by robertgk2017)
* Sniff: the Universal fixer skipped the rest of the collision after an object without a body (contributed by robertgk2017)
* Sniff: the Universal fixer removed BSXFlags that only have Articulated, Complex or Dynamic set (contributed by robertgk2017)
* Sniff: the Universal fixer and "Check for errors" count a BSBehaviorGraphExtraData block as an animation, so meshes such as bows keep the Animated flag in BSXFlags (contributed by robertgk2017)
* Sniff: the Universal fixer set animated shapes to CT_STATIC if their NiGeomMorpherController or NiUVController came after another controller (contributed by robertgk2017)
* Sniff: "Check for errors" reports all white vertex colors in Skyrim LE and older meshes, differences between _0 and _1 weight models, and Parallax Occ shaders without the Parallax_Occlusion flag (contributed by robertgk2017)
* Fallout 4 saves: what changed on quests, NPCs, cells, scenes, hazards, references and actors is read: stages, objectives and aliases, positions, inventories, locks, owners and much more, where there were only undecoded bytes.
* Skyrim saves: changed scenes and hazards are read.
* The bundled script "Update records form version" gives a record the newer number only where its data says the same with it, or where an error is gone with it, and names the records it leaves. Raising the number of a Skyrim record of version 39 left it with model information that does not fit its version.
* A script that sets the form version of a record (SetFormVersion) sees at once what the record says with it; what was edited before stays.
* Oblivion, Fallout 3 and New Vegas: the first animation or model that is dragged or added into the list of a creature, or an actor, that had no such list is no longer lost, and a script that copies one no longer stops with "Assertion failure".
* Fallout 3 and New Vegas: read fixups (Quick Auto Clean, Apply Fixups, -fixup) no longer multiply an effect shader's particle birth ratio by 78 when a plugin made with today's GECK sets it to 1 or less. Records of the first form versions, which stored it that way, are converted as before.
* Sniff: a check that fails no longer stops "Check for errors" or hides the other errors of that file (contributed by robertgk2017)
* Sniff: "Update bounds" set the bounds of skinned Skyrim SE shapes to 0 (contributed by robertgk2017)
* Sniff: "Copy geometry blocks" copies the shaders of BSTriShape, and its transform only when that option is ticked (contributed by robertgk2017)
* Sniff: "Remove nodes" could remove the root node, and all unnamed blocks if the list of names had an empty entry (contributed by robertgk2017)
* Sniff: "Update Havok settings" changes the materials of packed strips in Oblivion and Fallout 3 meshes, and "Search for Havok material" no longer crashes on ragdolls (contributed by robertgk2017)
* Sniff: "Unskin mesh" lost shapes and nodes that are attached to a bone (contributed by robertgk2017)
* Sniff: "Merge shapes" didn't update the tangents of merged Oblivion shapes (contributed by robertgk2017)
* Sniff: the automation mode also saves the log and closes after an error (contributed by robertgk2017)
* Sniff: "Transform information" mixed up its Scale and Skip empty options (contributed by robertgk2017)
* Sniff: "Search and replace assets" lost the replacements in absolute Morrowind paths (contributed by robertgk2017)
* Sniff: "Group shapes" failed on shapes with a None link in Properties (contributed by robertgk2017)
* Sniff, and scripts that call RemoveBranch: taking a block out of a .nif file together with what only it uses no longer ends in an access violation now and then. "Unskin mesh" did in one of six of the skinned meshes of Oblivion and Skyrim LE that were tried.
* Fallout 4 saves: saves of game version 1.5 are read. xEdit looked for a list of light plugins in them, which came later, and read everything behind it from the wrong place.
* Fallout 4 saves: the kinds of extra data have their own names, as far as they are known. They had those of Skyrim's: the modifications of a weapon or armor stood under "Unknown53", keywords under "Unknown12".
* Fallout 4, Starfield: the magic effects of a record can be moved up and down, as in the other games
* Scripts: a magic effect of Fallout 4 or Starfield copied into a record is added to the effects there, as in the other games, also where the record has the same effect already; it replaced the first one
* Fallout 4, Starfield: a dialog topic, dialog branch or scene that is moved by the "Quest" at the top of the record names its new quest in its own field too, where that named the old one
* Script "List records referencing specific plugin": links to a part of a record, like the alias of a quest, are not listed as references any more
* Script "BASH tags autodetection": no Relev for a leveled list of Fallout 4 that differs from its master only in the older form of its entries
* Fallout 4, Starfield: "Build Reachable" takes the sound keyword mappings for used, and with them the sounds they name
* "Copy multiple rows to selected records" from a cell in a worldspace to an interior cell says that the row "Worldspace" can not be copied; it ended with an assertion failure
* Fallout 4, Fallout 76: the biped objects of a race's head and hair and its mount data have names
* Saving a master file with worldspaces while read fixups are on (Quick Auto Clean, `-fixup`): where the fixups alone had changed the size of a cell or of something in it, the worldspace kept its old table of cell places (OFST), and the game can crash on a wrong one. It is worked out anew now.
* Starfield: an empty text in a planet, a projectile or a bone modifier is written as the Creation Kit writes it; a copy differed from its original by one byte for each
* FO76 \ Conditions - HasActivePet, GetPetLevel, PlayerHasQuestInList, HasPlayerClaimedProgressionEntry, LocationHasEventQuest and two more functions have their names, and the keyword or form list such a condition names is a link; they were shown as unknown numbers
* Fallout 4 and later: a partial form copied as new record keeps what it holds itself, such as a location's lists of references, and its other record flags
* The tables of cell places in worldspaces (OFST, CLSZ; the game can crash on a wrong one) are worked out as the last step of a save: they could be wrong after a save that made a reference persistent or corrected a FormID in the plugin, after the last exterior cell was removed, and with "Write offset data" switched off while the worldspace was open. "Check for Errors" names a table that an earlier version left wrong; a save puts it right once something in the worldspace was changed
* Deep copies of cells and worldspaces: where the first reference of a cell lies in another cell by its position, the references behind it were left out of the copy
* Scripts: setting the "Cell" of a reference to the cell it already stands in changes nothing. In a plugin whose load order index is not the number of its masters the reference was lost; so was a cell with its "Worldspace", or a topic or response with its "Quest" or "Topic"
* An exterior cell whose "Grid" is changed goes to the block and sub-block of its new place, with everything below it. It stayed where it was, so that a reference moved there got a second, new cell. The script "Worldspace displacement" moves cells and their references that way; it left many new, nearly empty cells behind. "Check for Errors" names a cell that stands in another block than its "Grid" belongs to
* A reference whose X and Y are typed one after the other no longer leaves the cell of the place in between in the plugin (since 4.1.5r): a cell that was only made to take a reference goes again when the reference leaves it
* The script "Worldspace region move" lost references that lie a little beside their cell (since 4.1.5r). It, "Worldspace move references into another worldspace" and "Worldspace scale refs position" left cells in the plugin at a place each reference passed on its way. "Put master references in the same cell as overriding references" could name another cell or none where the two plugins have different masters
* Sniff: "Update Havok inertia" took the half sizes of a box for its full size, so its inertia came out 4 times and its penetration depth 2 times too small (contributed by robertgk2017)
* Sniff: "Update Havok inertia" gave thin convex and mesh shapes a penetration depth far larger than their thickness (contributed by robertgk2017)
* Fallout 76: the Specific Reference of a quest alias no longer has a space in front of its name. A script that reads it by the old name needs the new one (contributed by robertgk2017)
* Fallout 76: a quest alias that is neither optional nor filled is reported by Check for Errors and marked in the View tab, as in the other games. Its flags are shown directly in FNAM (contributed by robertgk2017)
* Sniff: "Update Havok inertia" treated a capsule at an angle as a shorter one along the nearest axis (contributed by robertgk2017)
* Sniff: "Update Havok inertia" ignored the rotation of transform shapes, so the inertia ended up on the wrong axes and the center could be off (contributed by robertgk2017)
* The reminder about unsaved changes no longer opens the list of files to save while an operation or a script is running, or while "Compare to..." or "Create delta patch using..." loads a module. A click on it does nothing until that is done (contributed by robertgk2017)
* The reminder about unsaved changes closes when it is clicked. It stayed open during the save and could still be there after it (contributed by robertgk2017)
* Log Analyzer: a double click on an entry does nothing while an operation or a script is running. It moved the selection in the navigation tree and opened the record in the middle of it (contributed by robertgk2017)
* Navigation tree: with a filter applied, records that a script removed no longer stay on screen until the mouse moves over the tree (contributed by robertgk2017)
* Scripts: AddElement and InsertElement refuse an entry when the list is full: one more in a list with a fixed size, such as the Skill Values of an NPC, moved all values behind it, and a leveled list with 256 entries was saved with a count of 0 (contributed by robertgk2017)
* Fallout 76: the quest alias flag "Unknown 26" is named "Matching Ref - Players Only" (contributed by robertgk2017)
* Sniff: "Update Havok inertia" calculated capsules as cylinders, so their inertia came out too high, the most for short and thick ones (contributed by robertgk2017)
* Sniff: a text key without text became an invalid one when a mesh was converted to JSON and back, which likely crashes Skyrim SE (contributed by robertgk2017)
* Sniff: the Universal fixer repairs text keys without a valid text, which likely crash Skyrim SE when the animation plays (contributed by robertgk2017)
* The script "Worldspace move references into another worldspace" finds a destination cell that only a plugin between the first and the last version of the worldspace has, and copies the last version of a cell. It stopped at the first, and copied a cell as the master has it, without what a plugin in between had changed.
* Fallout 4, Fallout 76: in a condition with GetEventData, Check for Errors takes an empty Event Data. In Fallout 76 it takes a global there too, and a leveled list of perk cards inside another, and the challenge categories World Pets and Bounty Hunts have names
* Oblivion: six waters of Oblivion.esm with shorter data than the others are read right: Blood, CamoranLava, CamoranLava02, OblivionOil01, SwampWater and MS31Water. Values stood under the wrong names, and the damage, such as the 50 of CamoranLava02, was not shown. A copy of such a water keeps its data as it is
* Rotations are shown and entered from 0 to 360 degrees again, in every game: -20.5 reads 339.5. Since 4.1.5r a rotation could be negative or above 360, and angles a full turn apart, or 0 and -0, made a conflict or an override of a reference that had not been turned. Some number fields have their default value again when they are added, instead of 0, such as the land height of a worldspace in Fallout 3, -2048 (contributed by robertgk2017)
* Fallout 4 and later: a partial form that is copied as override keeps its record flags, such as "Is Unique" of a cell in Starfield. The copy had the flag "Partial Form" alone. A partial form made from a full record with `-AllowMakePartial` gets the flags of that record, as in the Creation Kit
* Referenced By offers "Remove" only where one of the selected records can be removed, and "Mark Modified" only where one can be edited
* Morrowind: the fields of most records are read in whatever order they stand. Mods made with OpenMW-CS and other programs have another order than the Construction Set writes, such as the name of a path grid in front of its grid, or the sounds of a magic effect behind its description. xEdit left out what came too late, and so did a copy of the record
* Sniff: Fallout 4 meshes that connect to others, such as the parts of weapons (BSConnectPoint::Children), can be converted to JSON and back. The JSON lacked the name of that block and could not be read: "Cannot cast Array into String". Convert such meshes anew, JSON files made before can not be read. The points are named "Point Name" now
* Sniff: "Check for errors" and the Universal fixer find a string index below -1 in a damaged mesh and mend it, as they do with one that is too high
* Navigation tree: names, bold and colors follow each change at once. Records shown while plugins were still loading, also those of "Compare to..." and "Create delta patch using...", stayed without colors, and after an edit, "Mark Modified" or hiding a version, rows could keep the old look until the mouse moved over them, above all with a filter applied

## Definition Updates
* CREA/NPC_ \ ACBS \ Flags - Flag 8 is Has Base Sounds, for creatures in Oblivion, Fallout 3 and New Vegas and for NPCs from Skyrim on. It is set when the actor has its own sounds. Setting Inherits Sounds From clears it and removes the actor's own sounds, as the Construction Set does (contributed by robertgk2017)
* FNV \ Conditions \ GetPCMiscStat - Stats 16, 18, 19 and 23 have their New Vegas names: Health From Stimpaks, Health From Food, Water Consumed and Times Slept (reported on Discord)
* FNV \ CHAL \ DATA, SNAM, XNAM - The fields that depend on Type are decoded: Body Part, Weapon Actor Value, Creature Type, Type of Hit, Weapon Category, Misc Stat, and the target, item or list of the challenge. Changing the Type clears them (contributed by robertgk2017)
* FO4 \ NPC_ \ NAM7 - No longer required (contributed by robertgk2017)
* SF1 \ QUST \ Aliases - Orbit Altitude Mult is on ALAM of the ref collection aliases. ALFG is Extra Flags, with Force to Player location in Cruise Mode on location aliases. A change of that flag was shown as identical to master before (reported on Discord)
* SF1 \ BIOM \ Noise Scale, Texture Scale - Shown and edited as the scale the Creation Kit shows, with two decimals. The edit box opened with the stored value before
* SF1 \ BIOM \ Terrain Data \ Mask - Flow and Solid were swapped
* SF1 \ BIOM \ Terrain Data - Main Data, Alternate Data and the noise texture are grouped by mask, and saved in the order of the Creation Kit. A biome an older xEdit saved in its own order is shown the same way
* SF1 \ BIOM \ Noise Contrast, Alt Texture Coverage - Shown and edited as the values from 0 to 1 that the Creation Kit shows, also for scripts
* FO4 \ IMAD \ DNAM - Vignette Radius and Vignette Strength have their default of 2 in new records
* TES5, SSE, FO4 \ PERK \ Effects \ Perk Conditions \ Run On (Tab Index) - Shows the tab's name after its number, by the entry point of the effect: 1 (Weapon). It is edited as the number, and scripts get the number with GetEditValue and GetNativeValue as before (#602)
* FO4 \ OMOD, ARMO, NPC_, WEAP \ Properties \ Value 1 - Check for Errors names a record of a kind the property can not take, such as a material swap in Keywords. BodyPart, Type and ZoomDataOverlay are shown and edited by name (#955)
* FO76 \ CSTY \ CSGD, CSTD - Equipment Switch Score Falloff, a curve, and Tunnel Chance are read. Combat styles since form version 208 can hold them; a copy left them out
* FO76 \ RACE \ Commands - The commands of a camp pet have their type, name and emote. The emote was not read as a FormID, so it did not follow when masters changed (contributed by robertgk2017)
* FO76 \ RACE \ PGTF - Progression Track, a link to the PGTR of a camp pet (contributed by robertgk2017)
* SF1 \ INFO \ Responses \ Response Data \ WEM File - Shows the name of the voice file: 0060F139 instead of FE60F139. The first two digits are the plugin's place in the load order. They are kept as stored, but no longer make a line differ from its master (contributed by robertgk2017)
* FO76 \ PGTR \ Tiers \ Entries - Name, Category and Description are shown as texts. The name was called Entry ID and shown as a number, the other two were unknown (contributed by robertgk2017)
* FO76 \ PGTR \ Tiers \ Entries \ NAM6 - Rank Count, updated when a rank is added or removed (contributed by robertgk2017)

# What's New in xEdit 4.1.5t?

## Improvements
* Morrowind: plugins can now be edited. Start xEdit with -tes3 -edit, or name it TES3Edit.exe. Morrowind takes the tool modes Edit, View, Translate, Script, Check for Errors, Check for ITM, -setESM and -clearESM; Sort and Clean Masters, Check for deleted references and LOD generation are refused, and Build Reachable Info and Create Merged Patch do not work for Morrowind. Translate mode offers the text a player reads for translation: names, descriptions, books' texts, faction ranks, game settings' texts and dialogue responses; the names records refer to (IDs, cells, topics, regions), scripts and file names are not offered. When no plugin list is named on the command line and no `%LOCALAPPDATA%\Morrowind\Plugins.txt` is kept, xEdit takes the active plugins from Morrowind.ini's `[Game Files]`, reading `GameFile0`, `GameFile1`, ... until one does not name a plugin in the Data folder; the rules for the load order are unchanged. The editing was checked with xEdit's own checks and with an independent reader of the file format written from OpenMW's loader; no edited file was loaded in Morrowind, OpenMW or the Construction Set to test it.
* Morrowind: Create Delta Patch and "Merge into master..." work on Morrowind plugins. On the context menu of an editable plugin with an editable master, "Merge into master..." applies the plugin's changes, including the removals a delta patch records, to the master you select. A delta patch records what it removes and the deletions it keeps in a book record flagged Ignored (its ID is xEditDeltaPatchDeletions); the merge refuses a plugin that holds a deletion without such a list, a malformed or mismatched list, and a delta patch whose creation did not finish. In xEdit's round-trip tests, a delta patch between two versions of a plugin, merged into the first, gave the second (apart from a master that one version lists without using it), compared record by record with rules written from OpenMW's loader, land and path grids and each tested topic's response order included; the files can differ in their bytes and in the order of their top-level records.
* Morrowind: with Load BSAs on, xEdit takes Morrowind.bsa and the archives Morrowind.ini's `[Archives]` lists (`Archive 0`, `Archive 1`, ... until one is missing or empty), in that order, and no longer opens an archive because its name starts like a loaded plugin's.
* Morrowind: a plugin list named with -P: whose file name ends in .cfg is read as OpenMW's openmw.cfg (OpenMW keeps the one its launcher writes in `Documents\My Games\OpenMW`): its `content=` lines are the active plugins, in their order (masters still load before plugins). Plugins in OpenMW's other `data=` folders and OpenMW's own content files are not loaded; xEdit uses its one Data folder.
* Compact FormIDs handles records that other loaded plugins inject into the plugin it compacts. By default it still refuses such a plugin; with the expert option "Allow compact with injected records" on, injected records inside the compact range stay where they are and count as taken, and an injected record above the range refuses the compact, naming the record and the plugin that injects it (moving it would leave the game reading it as another plugin's record). With the second expert option, "Renumber injected records outside the compact range", those records are renumbered into the range instead, and the plugins that inject or override them are changed, as overrides of the compacted plugin's own records already are. Compact also refuses when a plugin it would have to change cannot be saved, and when a record's FormID does not fit the light or medium slot it is in.
* When an error stops a save while a record is prepared or written, the message names that record (contributed by robertgk2017)
* The bundled script "Assets manager" also takes Oblivion's (not Oblivion Remastered's) normal maps (_n.dds) for a mesh's textures, where they exist (contributed by robertgk2017)
* Scripts: a new element definition type, dtSubRecordRecursive, comes before dtString, so a script comparing DefType with a number for dtString or a later type needs the number one higher; the named constants need no change (contributed by robertgk2017)

## Bugfixes
* Starfield: an edit of a value in a perk's activity tree (such as an activity's Repetitions) is no longer lost; it stays and is written into the activity's Configuration, as editing that text directly already did.
* A placed object, actor or projectile that lacks its base object no longer stops xEdit with an access violation when its name is shown while fixups are off (in View mode, Oblivion's default, or with -nofixup); its name is shown without a base.
* Skyrim: a script property may name a movable static (MSTT); Check for Errors no longer reports it as a reference of the wrong kind.
* The Referenced By tab's context menu offers Apply Script only over a selection, and Compare Selected only over two or more selected records of one kind, in every mode. In View and Translate mode, or with nothing selected, both used to show whatever the previous menu or the default left, whatever was selected.
* The Referenced By tab's "Copy as disabled override into" is offered only when every selected record is a reference (a placed object, actor or projectile). It was offered for any record and set bit 11 of each copy's record flags, which on other kinds of record means something else or nothing (on a Fallout 4, Fallout 76 or Starfield location, "Interior Cells Use Ref Location for world map player marker"). A selection holding a navmesh no longer offers it either.
* Oblivion, Fallout 3 and Fallout New Vegas: editing a condition's Type through its list of boxes no longer clears its bits 3 and 4 (values 8 and 16), which these games do not name; the list shows them as unknown flags, as a flags field's list does.
* The View tab's right-click Edit of a flags value no longer clears, when you press OK, the set flags its definition does not name; only the listed flags change as their boxes say. The inline flags editor already kept them.
* Morrowind: a dialogue topic or response, a global, a game setting, a cell or any other record whose kind had no record flags of its own shows bit 12 of its record flags as Ignored and bit 5 as Deleted, as the other record kinds and every other game do. They showed as unknown flags, and Check for Errors reported an ignored record's flag as an error.
* Fallout 4, Fallout 76 and Starfield: Cleanup Injected no longer stops with an assertion failure on an AI package whose location names an injected record. The location is changed to "Near package start location", as in the other games, keeping its radius and collection index.
* Oblivion: the weapon spreadsheet shows each weapon's Speed, Reach, Value, Health, Weight and Damage in their own columns again. Since 4.1.5p each of those columns showed the field before it (Speed showed unused bytes, Value whether the weapon ignores normal weapon resistance, Damage the weight), so Reach and Damage were not shown at all, and an edit in one of those columns changed that other field.
* In Translate mode, editing a value in place or in the element editor, Ctrl+X and Ctrl+V, Ctrl+Up and Ctrl+Down, drag and drop in the View tab, dropping a column header on another, and the weapon, armour and ammunition spreadsheets now change only what can be translated, as the menus already did; they could change a weapon's damage, reorder a quest's log entries or copy a whole record. A drop that would add a value is refused there, as Add is. "Mark all files without ONAM as modified" is no longer offered in Translate mode.
* Morrowind: xEdit no longer adds a terminating zero byte when it stores a book's text, the description of a class, magic effect, race or skill, a game setting's name or string value, a dialogue response, its result script or a name its conditions check, a script's source or a start script's ID, whether by an edit or by a copy (Copy as override, Create Delta Patch, Merge into master). The game's own files and the Construction Set store these without one.
* The editor reports and skips an archive from the game's ini list that can not be opened, as it did for one found by a plugin's name; it used to stop the loading.
* xDump reports and skips an archive it can not open, from the game's ini list or found by a plugin's name, as the editor does; it used to stop the dump at that archive with "Unexpected Error".
* Morrowind: the navigation tree's Other menu no longer offers Build Reachable Info. Its rules for what is reachable are the other games' (quests, playable races and the like), so on Morrowind it marked no cell, reference, NPC or dialogue as reachable.
* Morrowind, Oblivion and Oblivion Remastered: the navigation tree's Other menu no longer offers "Mark all files without ONAM as modified"; xEdit builds no ONAM for these games' plugins.
* Oblivion and Oblivion Remastered: -setESM no longer saves ESM-flagged files just because they have masters of their own, such as the plugin's masters. It marked each such file so that its ONAM would be rebuilt, though these games' plugins have no ONAM.
* Morrowind: Quick Auto Clean reports a plugin's deleted references as a note that cleaning does not undelete and disable Morrowind references, not as a warning that they can not be undeleted, and Undelete and Disable References is no longer offered, as it can undelete nothing there.
* Morrowind: when a record loaded from a plugin lacked a model, a display name, AI data, an AI package or one of several other optional members, xEdit added the member with a default value once it had read the record's contents, and a later save wrote it into the record's plugin, or into a plugin the record had been copied to: an NPC without an AI package was given a Wander package, most kinds of object without a model the model path "Add Art File", and an NPC without them the race, class, head and hair of an Argonian Acrobat. xEdit no longer adds these members; a new record still starts with them.
* Fallout 76: the Overridden Forms (ONAM) xEdit writes into a file's header include the dialogue topics, dialogue responses, scenes and dialogue branches of its masters that the file overrides, as they already did for Skyrim Special Edition, Fallout 4 and Starfield; Fallout 76's own NW.esm lists its overrides of dialogue topics and responses there, and xEdit left them out.
* Scripts can no longer write a file loaded through Compare To, for example with SaveAs.pas; like the editor's own save, they now refuse it, so a change made to such a file in memory (by renumbering FormIDs, for example) can never reach a file on disk.
* The text boxes of the Log Analyzer and the Localization Editor, and text boxes created by scripts, show their text again. They stayed empty because the main window's message log and help text, which use another kind of text control, took the window class those boxes need.
* A plugin in which a world's World Children group appears twice, with other records between the two (seen in a file written by the Creation Kit), is read as one group again. The second group used to stay separate, so lookups through the world missed the cells it held; making a reference temporary, for example, created a second exterior cell at a grid the plugin already held. Repeated Block, Sub-Block and cell child groups are joined the same way, and saving such a plugin writes its worlds' offset data afresh.
* A plugin holding two top groups of one record type is joined into one as a repeated group is: a world's or a topic's child group present in both becomes one group, the joined group is sorted even when three or more are joined, and its worlds are marked so a save writes their offset data afresh.
* A plugin with 254 masters keeps the FormIDs of its own records above xxxFFF (Skyrim Special Edition, Fallout 4, and any game with light plugins enabled by option). xEdit read such a record as its last three hex digits, so it was shown, compared and renumbered under the wrong FormID, and a second record at that number was refused as a duplicate. A plugin with 255 masters now links the records of its last master.
* A file loaded through Compare To is refused, with a message naming the record, when one of its own records has an ObjectID too large for the light or medium slot it takes (such as a full version of a plugin compared with its light-flagged release); xEdit read such a record as a record of another plugin. Any other record whose ObjectID does not fit the light or medium slot it maps to (such as a record a plugin places in a light master above xxxFFF) is now reported with a warning when its plugin loads.
* Saving a plugin with "Simple records" turned off no longer fails with an access violation when a record holds a subrecord stored with no data where its definition expects a fixed size (such as the FaceGen data of some NPCs in Tale of Two Wastelands); such a subrecord is saved as it was, as it already was with "Simple records" on. Check for Errors now reports such a subrecord: "Expected N bytes of data, found 0".
* The mouse's Back and Forward buttons no longer move the main window to another record while a dialog is open or an operation is running; they used to change the selection and the View behind the dialog.
* Closing xEdit again while it asks "Cancel the current operation and close?" no longer opens a second copy of that question; the answer to the first one decides.
* "Save selected text" in the Messages tab saves a name typed without an extension as a .txt file, as it was meant to (it used to save the file under the name exactly as typed), and asks before replacing a file that already exists.
* Fallout 3 and Fallout New Vegas: a perk's Quest + Stage effect reads its stage as one byte again (as the game does; 4.1.5q had made it two bytes), so Check for Errors no longer reports vanilla perks such as Scrounger with "Quest Stage [52550] not found".
* Fallout New Vegas: a creature's Configuration flags read Not Pushable, Allow Pickpocket, Is Ghost, No Rotating To Head-track and Invulnerable at the right bits again (4.1.5r had moved the last four down by one, so Invulnerable showed as an unknown flag 31). Fallout 3 and Fallout New Vegas: a creature's flag 8 is named Use Template, as an NPC's already was, so Check for Errors no longer reports it as unknown.
* After Change Referencing Records, Change FormID, Renumber FormIDs or a script rewrites a reference, the conflict colours of the records whose references changed are refreshed; they used to keep their colours from before the change until the record was edited again.
* Morrowind: an interior cell with no water height (such as Tribunal's Mournhold cells) no longer reads a made-up Water Height of NaN; it was added to every interior cell that had neither a water height nor the older INTV field.
* The bundled scripts "Report masters" and "Base object variations" no longer end with "Invalid pointer operation": they freed their lists a second time when they stopped (Report masters when its master selection was cancelled or left empty, Base object variations every time). Base object variations now also stops when its prompt is cancelled instead of asking again for every selected record, and reports when there are fewer references than variations instead of failing with "Type mismatch".
* Morrowind: the bookmark scripts (Ctrl+1 to Ctrl+5 set a bookmark, Alt+1 to Alt+5 go back to it) no longer jump to another record after the load order changed, even to a record of another plugin. A Morrowind record's FormID depends on the load order, so a bookmark now also stores the record's signature and name (and a response's topic), goes back only to a record that still has them, finds a renumbered record again by its name, or says that it can not; a Morrowind bookmark set by an earlier version has to be set again. In every game, setting a bookmark with no record selected no longer erases the bookmark already in that slot.
* Morrowind: a script's Script Variables are shown in the order the script stores them, which is the order of its short, long and float variables (they were sorted by name, so a name no longer showed which variable it belongs to), and the Script Header's summary no longer labels the number of long variables as shorts and the number of short variables as longs.
* A script's RemoveNode now refuses what the editor's own Remove refuses: a file, a record or group of a plugin that can not be edited (such as the game master), a plugin's file header, and a record or group that can not be removed. It used to remove them from what was loaded (for a file, its entry in the tree, the file still loaded), and a plugin whose header it removed could no longer be saved.
* The bundled script "Remove excess references" removes only temporary references, as it says it does; it also removed the persistent references of interior cells.
* The bundled script "Skyrim - Filter by script" now refuses, with a message, only the games that have no Papyrus scripts (Morrowind, Oblivion and Oblivion Remastered, Fallout 3, Fallout New Vegas). Its game check never refused anything; it goes on working in every Skyrim, Fallout 4, Fallout 76 and Starfield.
* In scripts, Format's %d, %u and %x (and a * width or precision) accept every kind of whole number: a list's Count, IndexOf or Add, a record's FormID, a Byte variable, an integer field's native value. They used to stop the script with "invalid or incompatible with argument", as the bundled script "Fallout4 - Filter for precombined statics" did at its summary line. %s with such a number works as before. Passing a script array that holds a floating-point value to Format no longer fails with "Type mismatch".
* In scripts, Format and the functions like it print a floating-point number with its full precision: Format('%.6f', [Pi]) gives 3.141593 (it gave 3.141600, the number cut to four decimals), %g of a very small number no longer gives 0, and a number above about 9.2e14 no longer stops the script with "Type mismatch". VarArrayOf keeps such a number as it is. A script variable declared Currency holds an ordinary floating-point number in scripts, so it is now formatted with all its digits too; a Currency value from StrToCurr keeps its four decimals.
* In scripts, Format and the functions like it accept a date or a single-precision number for %f, %e, %g, %n and %m: Format('%.2f', [Now]) gave "invalid or incompatible with argument". An array whose first index is not 0, such as array [1..2], is passed to Format, VarArrayOf and VarArrayCreate whole and in order: it lost its last entry and read one before its first (an Integer array printed a stray number, a string array raised "List index out of bounds (-1)"), and a variant array with a negative first index damaged memory.
* In scripts, FmtStr, StrFmt, StrLFmt and FormatBuf give Delphi's results. FmtStr gave an empty text when called a second time into the same variable, FormatBuf returned a wrong count and left its buffer empty, and StrFmt and StrLFmt wrote the whole text into the buffer argument whatever its length, so a long text ended the script with an access violation; they now return the text and leave the buffer argument as it is.
* In scripts, a call with more than 33 arguments, a function declared with more than 33 parameters, an array type with more than 10 dimensions, and more than 33 values passed to Format, VarArrayOf and the functions like them now stop the script with an error ("Too many actual parameters", "Invalid array dimension"). They wrote past the script engine's fixed tables: a call with 34 arguments ended in an access violation, 64 values passed to Format or VarArrayOf raised "Type mismatch" or damaged memory without a message, and even an ordinary function with 33 parameters wrote one entry too far. A script that passed 34 to 64 values to Format and seemed to work now stops with the error. An array literal such as [1, 2, 3] of any length still works where it is not passed on as separate values.
* In scripts, copying one record variable to another (r2 := r), reading an array element or a field that is itself a record into a record variable, a procedure whose last statement copied a record, and a constant made from a function that returns a record (const c = wbGridCell(3, 4);) no longer end the script with "Invalid pointer operation" or an access violation that its try ... except could not catch: the copy freed the record the variable still held. Assigning one array to another is still not supported, and the error saying so can now be caught.
* In scripts, a Word or DWord holds what it holds in Delphi: a Word of 65000 and a DWord of 3000000000 no longer stop the script with an overflow, a function returning a Word or DWord no longer gives "Type mismatch", an array of Word no longer reads 65000 as -536, and an array of Boolean keeps its values (it stored nothing). A value that does not fit wraps as in Delphi (a Word of 0 minus 1 is 65535). A hex number from $80000000 to $FFFFFFFF is read as unsigned, as in Delphi: $FFFFFFFF is 4294967295, so it equals a DWord or a FormID holding that value and no longer equals -1, and it behaves as the same number written in decimal always has; where a script stores such a number in an Integer, uses it as a case label, or sets an Integer property from it, it now stops with an overflow error, as 4294967295 does, so write Integer($80000000) where a signed value is meant. Word and DWord values also work as arguments of external DLL functions, OLE objects, IfThen, ScaleValue, Sleep, CreateProcessWait and TBinaryWriter's Write, and copying a whole TwbVector keeps its coordinates.
* In scripts, calling a function declared to return a record (one declared in the script, or one of xEdit's such as TwbVector) now stops with "A function result of an Array or Record type is not implemented", which the script can catch, before the function's body runs, as passing a record as a parameter already did. Such a result never worked: the function handed back a record that had already been freed, so reading it gave "Record 'Unknown RecordType' not defined" or worse.
* In scripts, writing one character of a string (s[1] := 'x') works: it left the string empty, or damaged a copy of it, whatever the index. An index outside the string, in a write or a read, now stops with "Range check error" (a read used to return a stray character and a write to change memory outside the string), as does writing an empty string as the character.
* In scripts, Ord gives a character's code as in Delphi for a character in quotes, a character of a string (s[i]) and the result of Chr: Ord('a') stopped with "Type mismatch", and a quoted digit gave its number (Ord('5') gave 5, now 53). Ord(True) and Ord of a true comparison give 1 (they gave -1), and Ord of an empty string stops with "Range check error" instead of an access violation.
* In scripts, storing a record in a Variant (w := r, or Result := r in a function returning a Variant), in a record's Variant field, in an element of an array of Variant or in an object variable stops with "Incompatible types: 'Variant' and 'TMyRecord'", which the script can catch; it ended in an access violation, or wrote into memory it did not own, and Delphi refuses it when compiling.
* In scripts, assigning a record to a record of another type (an xEdit record such as TwbVector included), or to an Integer, string, Double, Boolean, Byte or Word variable or an element of an array of Word, stops with "Incompatible types: 'TOther' and 'TMyRecord'" (or 'Integer' and so on), which the script can catch. It copied the fields to the wrong places, wrote past the end of a TwbVector, or gave a meaningless number, string or True, and Delphi refuses it when compiling. As in Delphi, two record types declared alike are no longer interchangeable.
* In scripts, a record or an array used where a number, a string or an object is expected (passed to IntToStr, VarToStr or Length, stored in an element of an array of Integer, Double, Boolean, string or TObject, or cast with Integer(...), string(...), TObject(...) or another class), and a number or a string assigned to a record, to a record's record or array field or to an element of an array of records, stop with "Incompatible types: 'Integer' and 'TMyRecord'" (or 'TMyRecord' and 'Integer', 'Integer' and 'Array', and so on), which the script can catch. They gave the record's or the array's memory address as a number, a string read from the script engine's memory, a meaningless Double or True, an empty result or an access violation, or replaced the record with the number, and Delphi refuses each when compiling.
* In scripts, InsertIntoArray works on arrays of every element type: on an array of Integer or Double it stored a wrong value or put it in the wrong place (inserting 5 at index 0 into 3, 4 gave 3, 0, 5), on an array of Variant it could lose a string the array held, and on an array of Byte or Boolean, or one whose first index is not 0 (such as array [5..7]), it ended the script with "Invalid pointer operation". On an array of string, InsertIntoArray, DeleteFromArray and SetLength each ended the script that way. An insert the array refuses (such as a record into an array of Integer) now leaves the array as it was instead of one element longer, and SetLength with a negative length stops with "Range check error", as in Delphi, leaving the array unchanged.
* In scripts, SetLength on an array (of any element type, a dynamic array included) no longer stops the script with "Array to array assignment not implemented" after resizing it, and assigning an array, or a record holding an array, to itself works.
* In scripts, SetLength on a string resizes it: it left the string empty (SetLength(s, 1) on 'abc' gave ''), stopped with "Range check error" on a string holding a character such as é, and given an Integer, a Double, a Boolean, an object or a record it could end the script with an access violation. Such an argument, and an unassigned Variant, now stops the script with "Incompatible types".
* In scripts, DateTimeToString fills the string it is given: it left a declared string empty, and into a Variant holding a WideString it could corrupt memory and end xEdit. AnsiExtractQuotedStr returns the quoted part and leaves what follows it in the variable (on '"abc"x' with the quote '"' it gives 'abc' and leaves 'x'): it always returned an empty string, and given a string holding only the quote character it ended the script with "Invalid pointer operation". Delete and Insert keep the string type of a Variant they change (indexing it afterwards stopped with "Array type required"). Given an Integer, a Double, a Boolean, Null or an unassigned Variant, these four now stop with "Incompatible types" before changing anything: Delete changed an Integer silently (Delete(i, 1, 1) on 55 gave 5), and DateTimeToString and AnsiExtractQuotedStr could end the script with an access violation, as an empty quote argument to AnsiExtractQuotedStr did.
* In scripts, a var parameter given more than a whole variable (a record field, an array element, an object's property, a character of a string, a function call, or an expression such as s + 'x') now stops with "Only a whole variable can be passed as a var parameter" before the routine runs, which the script can catch. The value used to be written back to the variable the argument started with: Inc(r.n), SetLength(r.s, 1) and a script procedure's P(r.n) stopped after the call with the field unchanged, and Inc(sl.Capacity) replaced sl, Delete(s[2], 1, 1) emptied s and SetLength(s + 'x', 2) shortened s. A whole variable works as before; pass a field or an element through a local variable.
* Create Delta Patch and Merge into Master keep deletions. A record that the newer version holds deleted is now merged into the older version as that deletion, with its data: the merge used to remove the older version's record instead, or wrote the deletion without its data. A record that the older version held deleted and the newer one no longer has is now removed; the delta patch could not express that before. A delta patch made from now on lists the deletions it keeps in a subrecord of its file header that xEdit does not show; older delta patches and other plugins merge as before.
* Create Delta Patch no longer stops with "Load order FileID [..] can not be mapped" when the older version holds a record of a master that the newer version no longer lists; the delta patch lists that master.
* Create Delta Patch on a delta patch is refused at once, with a message. It used to copy the chosen file into the Data folder and load it as a new delta patch before refusing, and that file then stayed loaded, waiting to be saved.
* A delta patch whose creation did not finish (because it stopped with an error, for example when the newer version chosen is itself a delta patch) can no longer be saved: the save refuses it, the list of files to save leaves it out, and a script can not write it. It used to stay loaded and modified, offered for saving like a finished delta patch.
* -quickedit and -generateseq refuse the game's executable named as the plugin (-quickedit:Morrowind.exe, for example) with "Selected plugin ... does not exist" before any module is loaded, as they refuse a plugin that is not in the Data folder. Naming the executable used to make the module loading fail with "An error occured while loading modules".
* Morrowind: every string of every plugin is read and written in one code page: the one named with -cp: or -cp-trans:, else -cp-general:, else the language's (-l:, such as -l:russian for 1251; English, 1252, by default). A .cpoverride file beside a Morrowind plugin is ignored, with a message, since a plugin read in another code page than its masters would no longer match their cell and topic names. Only a book's text used to follow -cp: and the language, and every other string followed -cp-general:, so with one of those switches a plugin in another code page than 1252 showed either its books' texts or its other strings garbled, and an edit could not write the characters the wrong code page lacks.
* A list of strings without its terminating zero is read and saved as it is stored; saving a plugin holding one (seen with a Starfield Reflection string table written by xTranslator) could stop with an assertion failure, and the plugin was not saved. Starfield's Reflection string tables have no terminator. Check for Errors reports a list that needs one and lacks it (an Oblivion, Fallout 3 or Fallout New Vegas creature's model or animation list, or an NPC's animation list) as "String list has no terminator" (contributed by robertgk2017)
* Mark Modified trims the dialogue texts xEdit trims (a topic's name, a response's text and its prompt), as an edit does; a localized string, or text that does not decode in the plugin's code page, is left as it is. Such a text holding only spaces shows as empty (contributed by robertgk2017)
* Oblivion: the cleaning report (after Quick Auto Clean, or "BOSS/LOOT Cleaning Report" in the navigation tree) no longer lists BOSS entries, as BOSS is no longer maintained; the LOOT entries are listed as before (contributed by robertgk2017)
* The bundled script "Put worldspace references in the right cells" skips references in interior cells and references whose cell is not found (contributed by robertgk2017)

## Definition Updates
* Conditions - Add Comparison Value to the condition's extended sort key (contributed by robertgk2017)
* REFR \ XORD - Linked Occlusion Planes are four named FormIDs (Right, Left, Bottom and Top Plane) instead of an array, in Fallout 3, Fallout New Vegas, Skyrim, Fallout 4 and Fallout 76 (contributed by robertgk2017)
* PACK \ Procedure Tree \ PRCB - Flag 1 is Run Until All Children Complete, from the CK, in Skyrim, Fallout 4, Fallout 76 and Starfield (contributed by robertgk2017)
* PACK \ Package Template - The drop-down list offers only packages of the type Package Template, in Skyrim, Fallout 4, Fallout 76 and Starfield (contributed by robertgk2017)
* LCTN \ Persist Location and Special References - In the added and master lists, Grid X and Grid Y are set to 32767 when the reference's World/Cell is a cell rather than a worldspace, as the CK does, in Skyrim, Fallout 4, Fallout 76 and Starfield (contributed by robertgk2017)
* FormID filters - A FormID field's drop-down list offers only what its filter allows: a cell's regions only the regions of its worldspace, a door's teleport destination only persistent door references, a Skyrim quest alias's Unique Actor only NPCs flagged Unique (contributed by robertgk2017)
* TES5 \ PACK - Procedure Tree and Package Data reworked: a Random, Sequence, Stacked or Simultaneous branch holds its child branches, a branch's type is chosen from a list, and a Data Input index shows the input's name (contributed by robertgk2017)
* TES5 \ NPC_ \ CRIF - Check for Errors warns when an NPC's crime faction is not one of its factions, and the drop-down list offers only its factions (contributed by robertgk2017)
* TES5 \ XLRT - Location Ref Type of every kind of placed reference is a single FormID; more than one corrupts the record in the CK (contributed by robertgk2017)
* TES5 \ RACE \ Head Data - A race whose head data holds one gender only (NAM0, then MNAM or FNAM) is read; a NAM0 marker stands before each gender's head data, as the CK writes it, and the markers are named Male Head Data Marker and Female Head Data Marker (contributed by robertgk2017)
* FO76 - Progression Track (PGTR) records; Form Tags (FTAG) on many record types; a leveled NPC list entry's Chance None Global; a Pack-In with several child Pack-Ins; package types other than Package and Package Template are no longer named; Form Version 211 and HEDR 294 (contributed by robertgk2017)

# What's New in xEdit 4.1.5s?

## Improvements
* The What's New tab shows these notes with their formatting: code in a monospaced font on a shaded box, a rule under the main headings, italics, strike-through, links, and nested and numbered lists, in colours taken from the active theme, dark or light.
* The Vampyre Imaging Library is updated from its upstream project; LOD textures generated with it differ in their bytes from those of earlier versions.

## Bugfixes
* BSArchPro no longer shows an error at startup when it restores the file list of its previous session: a list saved by an earlier version carries zero bytes after its data, which are now ignored, and lists are saved without them.
* Remove is no longer offered for a plugin's Player Reference (PLYR) group while it holds a record: the record can not be removed on its own, and removing the group removed it anyway.
* Setting Persistent or Visible When Distant on a reference whose position names no cell is refused without changing the flag; the flag used to stay changed while the reference stayed in its old group.
* Cleanup Injected no longer asks to add masters that only a record it then skips would need, because its target already holds its own override of that record.
* Starfield: Cleanup Injected no longer removes a record's injected references when the record can not be copied into the injecting plugin (such as a record holding Reflection); the record is left as it was and reported as not cleaned.
* Starfield: copying a placed reference that can not be copied (such as one holding Reflection) no longer leaves an override of its cell, and for an exterior reference of its worldspace, in the target plugin; nothing is added, and the message names the reference and the plugin.
* Starfield: copying data that contains Reflection (such as a component's Houdini Data) into a record that does not hold it yet, with Copy multiple rows to selected records or a script's wbCopyElementToRecord, is now refused with a message saying so; it used to fail with an assertion error, or add an empty component and, for a whole component, report it as copied.
* Copying a value into a record that holds the same field in its other layout (such as a Skyrim reference's old and new water current velocities) now writes it into the record; it used to fail with an assertion error, and a script using the copy's result worked on an element that was no longer in the record.
* Starfield: a ship's Weapon Slot 1 - 3 show the blueprint part they name again, instead of only its number.
* A list no longer grows past its window's edge when Windows rescales the window after it was created (seen at 150% display scaling: the Module Selection list covered the OK button).
* Copy multiple rows to selected records and a drop of one spreadsheet cell onto another now ask to add the masters the copied values need, as a drop onto the View tab does; they used to write a null reference, or nothing. A record dropped onto a field of the View tab now asks only for the plugin that defines it, not for every master its own contents need.
* Copying a value that names a record its master does not hold (a reference Check for Errors reports as unresolved) now asks to add that master, as for any other reference; the copy used to ask nothing and then keep the target's old value or, for a list such as keywords, drop the target's entries and write a null entry.
* A condition's parameter or comparison global (and any other value that can hold either a reference or something else, such as a Starfield traversal) is now copied as it is when Check for Errors reports its reference as unresolved, of the wrong type or a null it does not allow, as other reference fields are copied; the copy used to write a null reference, or keep the target's old value, with an "Error assigning" message, and a Starfield traversal could end up pointing into a different master.
* Morrowind: a record that a plugin deletes the way the game does, with a DELE subrecord (such as a deleted reference), is now shown as deleted; it used to read as a live record.
* Morrowind: the Filter's persistence options now work. "Only persistent" judges a reference by where its cell stores it, and "only possible unnecessary persistent" uses the rule the game's files follow (a reference is persistent when its base has References Persist, it teleports, or its base is an NPC or a creature); they used to remove every reference.
* Morrowind: the Filter's Scaled Actors now finds scaled references to NPCs, creatures and leveled creatures; it used to find none.
* A Filter by base record signature now also keeps a reference that sits in a top-level group of its own (in Morrowind, a reference that comes before any cell in a plugin); it used to drop it.
* An invalid value typed into a field in place (such as letters into a number on the View tab) no longer leaves the editor stuck: the error is shown, the edit closes with the field unchanged, and the field can be edited again. Before, no field in that view could be edited again, and a drop-down editor stayed on screen.

## Scripting
* A script can no longer remove a Player Reference (PLYR) record by removing it through its group (RemoveElement, RemoveByIndex) or by removing the group itself (Remove, RemoveElement, RemoveByIndex); Remove of the record itself already refused it.
* The checked script editing functions now refuse to delete a plugin's file header, change its signature, assign or copy into it (ElementAssign, TemplateAssign, wbCopyElementToRecord), assign a whole plugin (ElementAssign), reverse or reset it, attach an element into it (AddElement / InsertElement), insert anything before it, add a master entry outside the master functions while master editing is off (Add, or a value setter naming a missing Master Files), or remove the parts of it the editor itself does not remove (such as its HEDR, Author, Interior Cell Count, or a master entry while master editing is off); setting the deleted flag on a file header that is not deleted (named Temp ID Owner on Skyrim) no longer deletes it.
* A script's AddElement or InsertElement of an element that still belongs to a container is refused instead of leaving it in both.
* A script's RemoveElement or RemoveByIndex of an element the container holds directly now removes it the way Remove does: an array subrecord's count field (such as KSIZ for KWDA) is set to 0, and the removal is kept when the plugin is saved, also with RemoveByIndex(..., False). A script's Remove of an array subrecord such as KWDA on a record loaded from a plugin now also sets its count field to 0.
* A script's RemoveElement or RemoveByIndex with an index now removes the entry that ElementByIndex gives for that index; in a sorted list such as keywords whose stored order differs from the sorted one, it could remove a different entry. IndexOf now gives the index ElementByIndex uses.
* A script that still holds a flag element after the flag was cleared no longer gets an access violation reading its value or whether it can be edited: it reads as cleared and can not be edited.
* A script that holds a flag element no longer gets an access violation reading it after another flag of the same value changed: while its own flag stays set, the element keeps answering it.
* wbCopyElementToRecord and wbCopyElementToFile can now copy an element that is, or sits inside, one of several alternative layouts of a list entry or a field (a land's texture layers, a quest's aliases, a scene action's type-specific data, a Morrowind NPC's packages, a Starfield component's data); every such copy used to fail with an assertion error and leave the empty entry it had created. An alternative the target's own type field does not name (a Timer into a scene action of type Dialogue) is refused with a message, as is one that contains Starfield Reflection data.
* Starfield: a script that copies a cell or reference into a plugin without first adding the masters it needs (such as wbCopyElementToFile without AddRequiredElementMasters) no longer leaves a traversal naming a record in a different master when the traversal's own master is missing: it is left null, with an "Error assigning" message, as other references are.

# What's New in xEdit 4.1.5r?

## Skyrim Special Edition: save ESM-flagged plugins again

Since game version 1.7, Bethesda's Update.esm lists overridden INFO, DIAL, DLBR and SCEN records in its file header's ONAM. xEdit now accepts these and writes them into the ONAM of the ESM-flagged plugins it saves, for Skyrim Special Edition, Skyrim VR and Enderal SE. An ESM-flagged plugin that overrides such records and was saved by an earlier xEdit has no ONAM entries for them: load it and save it again with this version.

## TL;DR

About 1,250 commits since 4.1.5q. The Merged Patch is rebuilt as a three-way merge, Create Delta Patch and Merge into Master now round-trip, world space offset tables are written on save, Morrowind gains NAME links and Referenced By, and hundreds of crashes, data-loss paths and malformed-archive failures are fixed. Underneath, the engine no longer depends on the user interface or on one global game, and xEdit builds with Delphi 13.

### Key highlights
* Merged Patch - entries are now merged three-way against each plugin's own master, so a plugin only counts where it actually changed something
* Create Delta Patch and Merge into Master - a delta patch between two versions of a module, merged back into the first, now gives the second
* World spaces - valid OFST tables, and CLSZ on Fallout 4 and later, are written on save by default
* Morrowind - NAME references are links, Referenced By works, and Check for Errors knows Morrowind's identity rules (Morrowind is still view only in this release)
* Saving - a failed save no longer leaves a damaged file or reads as saved
* Closing and cancelling - the editor stays safe when you close it, or press keys, while something is running, and a Windows session end behaves like a normal close
* BSArch - full PlayStation GNMF archive support, Bethesda's texture chunking, no more forced texture compression, and malformed archives are refused instead of crashing
* Definitions - Fallout 76 updated to HEDR 266 and Form Version 209, Starfield soundbank names reworked, and many fixes across all games

### Contributors
ElminsterAU, robertgk2017, Jonathan Ostrus (jbostrus), eckserah, fireundubh, sheson, and thanks to Cobb for assistance.

## Major Features

### Merged Patch
* A plugin's entry is now taken only where that plugin changed it against its own master; if two plugins change the same entry, the later one wins
* Identical additions made by two plugins count once; if they differ, the later plugin's addition wins
* A compatibility patch is compared with the merge of its masters, so its removals and reversals count
* Entries are paired by what they are, across changes of count and between entries that share a key
* Now merges Starfield's nested NPC perks and container items, a Fallout 76 NPC's inventory, and Oblivion NPC and race spells
* A delta patch can be merged; a plugin and its own Compare To copy are not merged with each other
* The keyword lists, which never merged, were removed

### Create Delta Patch, Compare To and Merge into Master
* A delta patch between two versions of a module, merged into the first with Merge into Master, gives the second, in either order
* Create Delta Patch ignores Allow Make Partial, and no longer runs after a failed or terminated delta load
* Compare To and Create Delta Patch work against a Starfield update module
* A Starfield delta patch that would change the module's type is refused with a message before its masters are loaded
* A record created in a delta patch belongs to the delta patch's module from the start, and Clean Masters keeps that module and its masters
* A file loaded through Compare To can never be saved

### World space offset tables
* A valid OFST cell-offset table is written for every world space on save, by default, with a new Options checkbox; on Oblivion only in the file that creates the world space
* On Fallout 4 and later the CLSZ cell-size grid is written with it
* The in-memory tables are updated too, so the View tab shows what was written, and a stale table can no longer be saved

### Morrowind (view only in this release)
* NAME references behave like FormID links: leveled list entries, a reference's base record, cell names and the other record references
* Referenced By tracks NAME references, and a note says when the list may be incomplete
* An INFO is identified by its topic and INAM
* Check for Errors reports a record's shared key, a bad grid and a blocked identity, and checks leveled lists for cycles using the game's own lookup rules
* A faction's relations are shown as reaction and faction name
* Records and references are counted and placed the way the file holds them

### Views and windows
* Right Click > Edit in the View tab now opens every editable field: the single-line dialog for fields with an in-place editor, the multi-line editor for the rest (contributed by robertgk2017)
* Add a clipboard copy menu to the View tab's column header (#1495, contributed by Jonathan Ostrus)
* Hiding is now per view rather than global, and Hide Never Show is a setting
* The Options dialog shows the collapse options as a grouped checkbox tree
* The View tab refreshes itself when it goes stale, and its header keeps the theme's look with only its captions coloured
* A visible zebra stripe on dark styles, and the window colour on the spreadsheets under a VCL style
* Referenced By now uses the same Virtual TreeView as the rest of the editor, and Ctrl+C copies the selected records' load order FormIDs (Ctrl+Alt+C their names)
* Show the enchantment in Oblivion's spreadsheets and the enchantment and amount in Skyrim's weapon spreadsheet; Skyrim's spreadsheet keyword dialog appears again

### Light and medium plugins
* Compact FormIDs takes a goal: light or medium
* Renumber and Inject hold a light- or medium-flagged file to its flag's range
* Detect OblivionESL.dll as light plugin support for Oblivion, and what Daytripper4.dll enables on Fallout 4 VR

### Engine
* The conflict walk, the editor's data operations (Copy Into, Renumber, Clean Masters, Merge into Master, Quick Auto Clean and more) and Create Delta Patch moved out of the user interface into the engine
* The engine no longer has a current game or context: every record reaches its own game definition and context
* Saves are loaded through a save context on top of the game context, and are no longer treated as plugins
* The resource cache is built on its own thread while plugins load
* xEdit now builds with Delphi 13 (Community Edition included)
* Virtual TreeView, JCL, vcl-styles-utils, JsonDataObjects and lz4-delphi updated from their upstream projects

## Bugfixes

### Saving
* A failed save no longer commits, reads as saved, or leaves a file behind, and a failed Save As keeps the target's bytes
* A plugin whose save file cannot be created is reported and the rest of the batch goes on; if the save was part of closing, the close stops
* Keep a file's edits when its write resets the modified state
* Only the editor's own save marks a plugin saved; no script export does
* Keep a replaced plugin's time exactly, and report a failed update of it
* Remove a .seq file the plugin no longer needs
* Fix main records losing all their subrecords when storage was invalidated during initialisation

### Masters, FormIDs and copying
* Reference the game master for a hardcoded FormID in a module without the extended range
* Renumber skips FormIDs other files injected, and a FormID change that does not fit the target's slot is refused
* Refuse a new record, or a changed FormID, with ObjectID 000
* Sort Masters handles a master listed twice and a master whose index among its type changes
* Refuse a module that is its own master
* Cleanup Injected skips and reports a cleanup whose target already holds the record
* Follow load order for a record's winner and its next master
* Copy no more entries than an array's maximum, and report lists over it in Check for Errors
* A record a script assigns to itself keeps its data
* Copy to Selected and Copy multiple rows to selected records no longer write into a record that is not editable (a game master's, a Compare To copy's, the hardcoded file's), which could empty its keyword and other lists; with no target left they show a message
* Dropping or row-copying one plugin's Master Files onto another file header, or dropping a whole file header onto another, no longer writes a master with an empty name, which left a plugin that could not be loaded

### Loading and caches
* Rebuild a reference cache that cannot be read or does not match its file, and save it atomically
* Refuse a strings file, a record or compressed data that runs past its end
* Skip .git folders when listing a loose data folder
* Unregister a failed plugin's records from its masters
* A game's Steam install folder is found with a full reader for Steam's library and app manifest files: it no longer depends on how they are laid out, checks every library, and a missing or malformed file no longer stops the search (contributed by Jonathan Ostrus)

### Closing, cancelling and background work
* The editor is safe against close requests, shortcuts and timers arriving while a nested operation runs; a close during a cancellable operation asks first, then stops it
* A Windows session end shows the same save dialog as a normal close, and Cancel refuses it
* A script can not start while the background loader runs
* Crash fixes for closing with a given tab active and for a close during reference building
* A force cancel waits until Add Masters, Clean Masters, Sort Masters or a Change FormID has reached a safe point
* The game link and Oblivion's Pluggy link retry a read that fails for a moment, and keep running after a refused close

### Checks and display
* Conflict results: FO3 / FNV navmesh triangle edges are compared, and landscape normals are Benign only when the height map is identical
* Check for Errors no longer loops on a cyclic parent chain or NPC template chain
* Fix an access violation in condition-alias resolution for INFO records
* Stop offering Remove on a record's Record Header
* The View tab's column header menu no longer offers Remove on a file header, which left a plugin that could not be saved
* Remove in the Referenced By tab no longer removes a record of a file that can not be edited, such as the game master's; a selection that includes one is refused with a message
* Visible When Distant and Not Visible When Distant in the navigation tree no longer change a reference of a file that can not be edited, such as the game master's; a selection that includes one is refused with a message
* Cleanup Injected no longer changes a record of a file that can not be edited, such as a Compare To copy's
* Filtering the Referenced By list no longer leaves a row selected that you did not select, so a following command can not act on the wrong record
* A double at its maximum or minimum shows as Default or Min
* The navigation tree no longer sometimes paints its last row a second time on the empty row below it
* Fix a RichEdit EOutOfResources error when adding lines (contributed by sheson)

### Command line and unattended runs
* An unattended run logs a failure and exits non-zero instead of showing a dialog
* `-autoload` and `-autoexit` work in script mode; a missing or unreadable script fails the run
* `-autoload` and `-autoexit` work in MasterUpdate, MasterRestore and OnamUpdate
* MasterUpdate, MasterRestore and setESM start again, `-SortAndCleanMasters` is accepted, and a plugin can be named by full path or with `.ghost`
* A `-M:` My Games path gets its trailing backslash

## Definition Updates

### All Games
* MGEF \ DATA - Organize and fix Union handling (contributed by robertgk2017)
* REFR \ XTEL, CELL \ XCLR, VMAD \ ScriptPropertyObject - Add FormID filters (contributed by robertgk2017)
* ALL - Convert Dialogue Text handling to a definition flag, and make MODT cpBenign (contributed by robertgk2017)
* Conditions - Add Run On to the CTDA sort key (contributed by robertgk2017)
* NAVI - Prune invalid NVMI entries (contributed by robertgk2017)
* REFR \ XRDS - Hint when the Light Radius is too small (contributed by robertgk2017)
* ACHR / REFR \ Persist Location - Add an error check (contributed by robertgk2017)
* Array definitions can now state a maximum count: leveled lists are limited to 255 on TES5 / SSE, FO4, FO76 and SF1
* Partial Form support finished; a definition flag says what a partial form keeps (contributed by robertgk2017)
* OBND - Object Bounds are compared as benign: a difference in them alone is no longer a conflict (contributed by robertgk2017)
* INFO - Responses show their voice file name in TES4, FO3, FNV and TES5 / SSE, and Response Number is named alike in every game (contributed by robertgk2017)

### FO3/FNV
* FNV - Fix the group order to what the GECK writes, and add a cell region conflict check that follows hNVSE (contributed by robertgk2017)

### TES5
* Add SCOL support and FormID checks for a Unique Actor, NPC template, actor flags and location references (contributed by robertgk2017)
* PERK - Num Ranks must be non-zero, confirmed by Cobb (contributed by robertgk2017)
* ALCH, SCRL, AMMO - Add VMAD, from Cobb (contributed by robertgk2017)
* NIF - Community Shaders PBR shader type and features (contributed by robertgk2017)
* TES4 \ ONAM - Accept INFO, DIAL, DLBR and SCEN overrides, which the 1.7 Update.esm lists, in Skyrim SE, Skyrim VR and Enderal SE (contributed by robertgk2017)
* SNDR \ CNAM - Descriptor Type is required and defaults to Standard; the game crashes without it (contributed by robertgk2017)

### FO4/FO76
* Fix object mod properties using the count as their count callback (contributed by robertgk2017)
* FO4 VR - Support for Daytripper4.dll light files (contributed by robertgk2017)
* Fallout 76 - Update Form Version to 209 and HEDR to 266, with many newly decoded fields (contributed by eckserah and robertgk2017)
* Fallout 76 - Fields and signatures for the latest game files (contributed by robertgk2017)

### SF1
* Soundbank handling reworked: Wwise GUID indexing and lookup, additional soundbank files, and a switch or state shown with its group (contributed by Jonathan Ostrus and robertgk2017)
* ONAM lists overrides of every master type and no own records
* QUST - Swap FULL and Base Form Components order (contributed by robertgk2017)

## Scripting

* Resolve a script's units relative to the running script, so a script in a subfolder can use its own units (#1496, contributed by fireundubh)
* Add functions for an array's aligned rows and an aligned add
* Add `GetIsUpdate` and `SetIsUpdate`, and argument count checks on the file type getters and setters and the element value setters (contributed by robertgk2017)
* A script can no longer write to a record or a file that is not editable
* A script's Remove, RemoveElement and RemoveByIndex can no longer remove a plugin's file header, which left a plugin that could not be saved
* A script's RemoveElement by index or by element, and RemoveByIndex, now remove a main record or a group the way Remove does; before, the removed record stayed listed and a later removal could crash
* Script functions refuse a wrong list, object or index with a message instead of crashing
* `KWDA` and `KSIZ` resolve for scripts on wrapped keywords
* Add scaling to the UI of the Find cell in worldspace script (contributed by Jonathan Ostrus)
* Remove duplicate references - a reference that anything references is kept (contributed by robertgk2017)
* Remove identical to previous override records - skip NAVI and handle LCTN records better (contributed by robertgk2017)

## SNIFF

* Check For Errors: report vertices in the MOPP collision check, fix the Moveable mass message, and add Community Shaders PBR shader checks (contributed by robertgk2017)
* Universal Fixer: fix a wrong layer on bhkCompressedMeshShapeData and remove flags a Community Shaders PBR shader disallows (contributed by robertgk2017)
* Apply Transforms: fix BSTriShape vertex flag detection (contributed by robertgk2017)
* Update Havok Inertia: account for the minimum penetration depth (contributed by robertgk2017)
* Unskin Mesh: refuse BSTriShapes; access violation fixes (contributed by robertgk2017)

## BSArch

* Full support for PlayStation GNMF archives (contributed by robertgk2017)
* Stop forcing compression of Skyrim SE and DDS archive textures: only a warning, which says to ignore it if you use an appropriate engine fixes mod
* Chunk a texture by its mips' area, as Bethesda's archives do, and size each chunk as its own mip
* Share packed data only between entries with the same compression and the same cubemap marker
* Malformed archives are refused instead of crashing or decoding forever: file names, folder names, entry sizes and offsets, header counts, texture chunks, compressed data and LZ4 frames
* A write or an unpack that fails now fails, rather than leaving an empty or partial file
* Read legacy DDS pixel formats and FourCC codes as Microsoft's loader maps them, and recognise a DX10 cubemap marked only in its miscFlags
* Refuse texture arrays, volume and 1D textures in BA2 packing
* Always add the Voices flag if an .mp3 file is included, and fix the Misc files flag in new FO3, FNV and TES5 archives (contributed by robertgk2017)
* Fix an abnormally large saved-space figure after packing with shared data, and set max texture chunks to 1 for Xbox .ba2s (contributed by robertgk2017)

## xDump

* Skyrim saves are no longer misparsed after their header, and a crash on New Vegas saves is fixed
* Finds a game's install folder, reads its ini and picks its language the same way the editor does
* Fallout 4, Fallout 4 VR, Fallout 76 and Starfield references are dumped with the cell they are in, as the editor shows them (contributed by robertgk2017)

# What's New in xEdit 4.1.5q?

## TL;DR

Development continues with ~250 commits since 4.1.5p, focused on Starfield .esp editing and small/medium master support, a major Referenced By tab overhaul, regular-expression filtering, BSArch Xbox-texture and compression-library work, and a large Fallout 76 record expansion.

### Key highlights
* Starfield - .esp editing is now enabled (with restrictions), including editing of modules that use small or medium masters; modules with a blueprint master can't be saved, and blueprints can't be masters
* Referenced By tab overhaul - filtering, sticky/column sorting, alt-navigation, Ctrl+A select-all, and selection counts
* Regular-expression (PerlRegex) filtering in the main window, module selection, and view filter, with a typing delay
* BSArch/Archive - Xbox texture support, Find Identical Assets, shared-file space reporting, and integration of libdeflate/lz4/xxHash as submodules
* Fallout 76 - large record/subrecord expansion (new TEPF, TRAP, and CMPT records; Enlighten, rewards, and many decoded fields) plus updated Form/HEDR versions
* Starfield - Freelanes updates, Reflection organization, and recent-DLC record additions
* Scripting - new wbSelectedFiles, TStrings extensions, ScriptProcessSignatures, and an adapter refactor for faster host-function dispatch
* SNIFF - new operations (Find Textures, Merge Properties, Transform Information), Xbox texture and .BSA/.BA2 support, and many fixer/tweaker additions

### Contributors
robertgk2017, Jonathan Ostrus (jbostrus), eckserah, Bobbyclue, fireundubh, Cecell, ElminsterAU, sibir, sheson, c6, GammaMetroid, and thanks to Cobb and Ianpatt for assistance.

## Bugfixes

* Fix access violation in the DIAL/DLBR/DLVW branch-quest reachability error check (null QNAM or unresolved quest)
* Ensure ChildGroups are removed when a containing MainRecord is removed
* [FO4] Don't remove XWEM on Fallout 4 - the engine reuses that subrecord for an unrelated purpose
* Fix DoubleBuffered handling for UI controls (VirtualTrees)
* Reset a union's result to its Default Value (and update sibling unions) when switching the active member
* Implement dfHasZeroTerminator handling for TwbStringDef
* Fix REGN RDAT type lookup to walk up to the Region Data Entry container
* [TES4] Fix ESM ordering
* [TES3] Fix Less/Greater-than operators being reversed in the INFO condition enum

## Major Features

### Starfield - .esp editing and small/medium master support (contributed by Jonathan Ostrus and robertgk2017)
* Starfield .esp editing is now enabled, with restrictions: an .esp may be loaded as a master for editing but cannot be saved as a master, and the small/medium flags cannot be set on .esps
* Edit modules that are, or use, small or medium masters; setting or removing the small/medium flag within xEdit is intentionally disabled (changing a published master's flag is destructive - export from the Creation Kit instead)
* Support Starfield's larger master limits - up to 252 full, 4095 light, and 254 medium masters in one file
* Master removal/cleaning reworked: the engine requires the full master chain, so adding a master also adds its required up-chain masters, and those are no longer removed during cleaning (other games are unchanged)
* Disallow saving modules that have a blueprint master; blueprints may not be masters to other modules
* Disable creating Update files in Starfield until they are supported

### Referenced By tab (contributed by Jonathan Ostrus)
* Added filtering of the Referenced By list, plus alt navigation and Ctrl+A to select all (#829, #851)
* New sorting: click the Record column to sort by the displayed name, click again to sort by the fully-qualified load-order FormID; click the File column to sort by the displayed "[index] name", click again for the raw filename
* Hold Ctrl while clicking a column header to reverse the sort; a chevron in the caption shows the direction
* The caption now shows counts, e.g. "Referenced By (45 / F: 10 / S: 1)" - total / visible after filter / selected
* Show the selected count on the 'Compare Selected' popup-menu entry (#851)

### Regular-expression filtering (contributed by robertgk2017 and Jonathan Ostrus)
* Added PerlRegex support for filters
* Regular-expression filtering in the main window and module-selection file filter boxes
* Added a typing delay so the view filter no longer reapplies on every keystroke
* The Enter key now starts filtering from any element on the filter form

### Other
* Add invalid-filename character detection (contributed by Jonathan Ostrus)
* New non-template modules now also receive the game master when Always Load Game Master is set (contributed by Jonathan Ostrus)
* Container Item summaries now surface the referenced FormID as a clickable link (e.g. '5x ItemName'); Component summaries likewise in FO4/FO76 (contributed by Jonathan Ostrus)
* Strip a typed plugin extension from new-file input so 'MyMod.esp' no longer becomes 'MyMod.esp.esp' (contributed by Cecell and Jonathan Ostrus)
* Add a game-mode selection dialog instead of forcing the Fallout 4 default (contributed by Jonathan Ostrus)
* Log which masters are removed during Clean Masters (contributed by Jonathan Ostrus)
* Master handling for non-Starfield games: an option to require the full master hierarchy when adding a master, and the `EnforceAllMasters` CLI argument to apply that enforcement to any game mode (contributed by Jonathan Ostrus)
* #988 Show the filename in square brackets in the column header when comparing records (contributed by Jonathan Ostrus)
* #950 Hold Shift to skip the EDID-change prompt when copying as new, single or multiple selection (contributed by Jonathan Ostrus)
* #1022 Support the command-line argument `GenerateSEQ:filename.ext` (contributed by Jonathan Ostrus)
* #1458 Alt+click a view-tree node to fully expand just that node's subtree (contributed by Jonathan Ostrus)
* Replace TMemo with TRichEdit in three bundled edit-script dialogs (Assets Browser, NIF batch texture replacement, RegEx Workbench), where TMemo is aliased to TSynMemo (contributed by sheson)
* Integrate libdeflate, lz4, and xxHash as Git submodules for archive compression/hashing

## Definition Updates

### All Games
* CELL \ DATA - Update flags (FO3/FNV/TES5/FO4/FO76/SF1)
* REFR \ XPRM - Make defs consistent across games (FO3/FNV/TES5/FO4/FO76/SF1)
* REFR \ XAPD - Convert Parent Activate Only to Boolean (FNV/TES5/FO4/FO76)
* REGN \ RDAT - Make the last 2 bytes wbUnused(2) (FO3/FNV/TES5/FO4/FO76/SF1)
* File Header \ ONAM - Make dfCollapsed and dfExcludeFromBuildRef (FO3/FNV/TES5/FO4/FO76/SF1)
* DIAL \ INOM/INOA - Make dfCollapsed
* DIAL/DLBR/DLVW - Reachability adjustments and a new error check (TES5/FO4/FO76/SF1)
* SCEN \ VMAD - Sort Phase Fragments, which the CK writes in random order (TES5/FO4/FO76/SF1)
* wbConditions \ IsOwner - Display the Player when the Owner parameter is NULL (confirmed by Ianpatt)
* Preserve a single space in dialogue text
* MESG - Update defs and move shared callbacks to Common
* SOUND \ SDSC - Make Required and disallow NULL, verified against the CK (TES5/FO4/FO76)
* INFO \ ENAM \ Reset Hours - Set float digits to 2 (TES5/FO4/FO76/SF1)
* IDLE \ DATA \ Flags - Rename Parent to Loose, confirmed by Cobb (TES5/FO4/FO76)
* PERK \ Effects \ DATA - Quest Stage is a 2-byte integer (FO3/FNV/TES5)
* QUST \ Aliases - Update Fill Type handling; add error detection for non-optional unfilled aliases and event-started quests missing from the Story Manager (TES5/FO4/FO76/SF1)
* HDPT - Updates (TES5/FO4/FO76/SF1)
* PACK \ PSDT - Fix the schedule enum for form version >= 122 and make the definition consistent across games (contributed by Jonathan Ostrus)

### Common
* MODT - 3rd Counter is SRGB Count
* WTHR \ Cloud Textures - Add back missing layers #29-#31 (M0TX/N0TX/O0TX) (contributed by Jonathan Ostrus)
* Refactor LSCR/LNAM into shared Common defs - TES4/FO3/FNV (contributed by sibir)
* wbEnchantment - Add dfStructFirstNotRequired
* wbLandLayers - Switch AfterLoad to ToStr to show the default landscape texture used
* Add TwbDivFDef class
* VMAD - Move shared functions to Common (TES5/FO4/FO76/SF1)
* Move LGDI rank handling to Common defs (contributed by Jonathan Ostrus)
* Convert Common variables to functions (removes the DefineCommon procedure)
* Remove redundant wbPosRot/wbDATAPosRot aliases in favor of wbVec3PosRot
* Move two functions from wbImplementation to wbInterface to break a unit-dependency cycle

### TES4
* CSTY \ CSTD - Fix OptionalFrom
* wbConditionVariableNameToInt - Fix exceptions/handling (TES4/FO3/FNV)

### FO3/FNV
* Update the FO3 condition function list (contributed by c6)
* EXPL - Add a missing flag and cleanup
* RCCT \ DATA - Convert to Boolean with AfterLoad to hide unused bits (FNV)

### TES5
* BOOK - Update data flags AfterSet; BOOK/LIGH handling cleanup
* PERK \ Effects - Alignment fix
* FACT \ DATA - Update flags list
* LIGH \ DATA \ Flags - Add Flag 15 (Linear) for Community Shaders
* REFR \ Water Current Velocities - Add a missing Union name; make water-current defs consistent across TES5/FO4/FO76
* NNAM is not required - setting the Loading Screen NIF to NONE in the CK removes NNAM entirely (TES5/FO4) (contributed by sibir)
* WEAP - Decode the Embedded Weapon flag, node, and Actor Value, previously marked unused (#1491, contributed by GammaMetroid)

### FO4
* BNDS \ DNAM - Change default values from Edit to Native (fixes copying as override)
* MESG \ TNAM - Should not be marked required

### FO4/FO76
* IMAD \ Depth Of Field - Add a Form Version check for NAM5 and NAM6
* wbOBTSReq - Set Include/Property Count as cpBenign (also OMOD)

### FO4/FO76/SF1
* NOCM - Add EDID, SetRequired/DefaultEditValue, and match the corrected FO76 structure
* INNR \ Naming Rules \ Ruleset \ Count - Make cpBenign and dfSkipImplicitEdit

### FO76
* Add the new TEPF record type
* Large record/subrecord expansion (contributed by eckserah; also touches Fallout 4 and shared Common defs):
  - New records: TRAP and CMPT (Camp Title); the existing PLYR (Player Reference) gained Base and position/rotation fields; plus many newly decoded subrecords
  - Rewards (XPCT/CODG), Enlighten (ENLM/ENLT/ENLS), Auto UV (AUUV), Physics Sync (PHST), and DMGT status subrecords
  - Additional blend modes, ZTestFunc values, and template flags (shared Common defs); ACBS (FO4 + FO76 NPC_) and LVLI flag updates
  - New challenge types, keyword/icon types, and DEST stage handling
* BPVB - Move to the end of the Body Part struct
* CELL VISI and wbAmbientColors fixes; updated QUST info (contributed by eckserah)
* Update Form and HEDR versions; decode a few more unknowns

### SF1
* Reflection support organization; recent-DLC sub-records added (some still unknown); Form Version is now 581
* Freelanes updates (contributed by Bobbyclue, robertgk2017, and Jonathan Ostrus): a new condition, a perk entry point and entry function type, BGSAdaptiveTriggerData/BGSQualityUpgrade components, package groups, terminal backgrounds, and a REFR FNAM flag
* New records GWED (Gravity Wielder Effect Data) and TDED (Track Damage Effect Data), with matching MGEF archetypes (Gravity Wielder, Track Damage) linked via Assoc. Item
* SCEN struct fixes; LGDI - define rank/quality tiers and handling (keywords, re-roll/pick and quality-upgrade costs) (contributed by Jonathan Ostrus)
* PERK \ PRUC - Define as Quantum Essence Upgrade Cost (contributed by Jonathan Ostrus and Bobbyclue)
* Decode perk upgrade challenges - small tweaks are supported, but full editing is best done in the Creation Kit (the JSON keys can be confusing) (contributed by Jonathan Ostrus)
* TERM Art Theme - correct terminal-background indices (Terran Armada is now 11) (contributed by robertgk2017 and Jonathan Ostrus)
* Fix Location Alias fill-type name; QUST Reference Alias - add a Match Conditions named struct
* Add the new DLC .esm files to the DLC list
* Add a Geometries root asset folder for Starfield .mesh files

## Scripting

* Add `wbSelectedFiles` and several TStrings/TStringList extension methods (AddPair, Contains, LoadFromFile/SaveToFile, and more) (contributed by fireundubh), and update `wbSelectedFilesToFileNames` to return file objects and support group nodes (contributed by Jonathan Ostrus)
* Add the `ScriptProcessSignatures` variable to restrict Process() to a comma-separated signature list, main records only (contributed by Jonathan Ostrus)
* Expose `IwbElement.ContainingSubRecord` and `TwbAsset.AssetTypeByExtension/Folder`
* Replace wbNormalizeResourceName with TwbAsset.GetAssetName
* Skip empty Initialize/Process/Finalize functions; sort procedure implementations and registration calls (contributed by fireundubh)
* Refactor the script adapter into interface-specific units with O(1) hash-based host-function dispatch (contributed by fireundubh)
* Add missing declarations and fix argument lists in the scripting API reference (xEditAPI.pas) (contributed by Jonathan Ostrus)
* [Assets Manager] Refactor onto the new TwbAsset class with optimizations; Oblivion book-image handling; Skyrim NPC FaceGen .nif detection now respects template/CharGen flags and the race FaceGen Head flag; don't report RACE .egt files on Skyrim; Papyrus source handling fixes
* [Undelete and Disable References] Move undeleted references to Z = -30000 and set their enable parent to the player ($14) with the opposite-of-parent flag

## SNIFF

* Update to version 1.9.2
* Reorganized operations: added Find Textures, Merge Properties, and Transform Information; reworked Havok Search Material; added an operation-list filter; removed several standalone operations (Change Partition Slot, Find Several Strips, Priority of Controlled Blocks, Rename Controlled Blocks, Rename Strings)
* Add support for .BSA/.BA2 archives, and for Xbox textures in Find Textures
* [Universal Fixer] Fix bhkCollisionObject flags; stricter Solver Deactivation for clutter/related collision layers; remove non-standard and control (0..31) characters from texture paths; remove the Set_Local flag when unneeded; fix Accum Root Name on NiControllerSequences
* [Universal Tweaker] Add "Round" and "Mul and Round" options (round, or multiply by a value then round the result)
* [Check For Errors] Expanded checks - collision/MOPP and collision order, multiple-strip geometry, _0/_1.nif morph-model mismatches, vertex-color alpha/HDR, invalid SHADER_NOLIGHTING, invalid Manager/Accum Root Name on NiControllerSequence, and zero ragdoll Cone Max Angle (jittering)
* [Optimize Animations] Support .nif files, not just .kf
* [Update Havok Inertia] Handle Compressed Mesh Chunks that are not tied to a Chunk Transform
* [Update Ragdoll Constraint] Option to convert all constraints to bhkMalleableConstraint
* [Apply Transforms] Skip the root block; remove bad handling of skinned BSTriShapes
* [Unskin Mesh] Ignore BSTriShapes
* [Vertex Color Painting] Add a shape-name filter and skip-color option; fix loop control in Remove mode
* [Copy Geometry Blocks] Optionally copy shader data and texture set
* [Real Time Reflections] Add a Blend Intensity setting
* [Add NiLODNode] Choose between NiRangeLODData and NiScreenLODData
* [Havok Information] Selectable list for additional fields
* Particle-system handling and consistency-flag fixes; bhkCMSDChunk field-name updates
* Move Windows-version detection to MSHeap

## BSArch

* Add Xbox texture support: BSArch unpacks Xbox-format textures (shared core); BSArchPro also packs and converts PC textures to Xbox format
* Add a Find Identical Assets function (find duplicate files)
* Account for and show shared-file count and saved space when packing; sort identical files first
* Support packing from multiple sources combined with '+' (including existing .BSA/.BA2 archives), enabling archive merge/override workflows
* Support split archive packing by size (-split:N GB), producing numbered archives when the limit is exceeded
* Add a Filter argument to selectively pack assets by name or extension
* Set Compressed where applicable; fix the compression type per game mode; handle empty and NOR error texture paths in .nifs
* The pack '-z' flag now accepts a compression type (-z:zlib|lz4|lz4f); omitting the type uses the game default
* Fix File/Folder hashing in games pre-Skyrim
* Return a non-zero exit code on error; fix a false DDS warning (BSArchPro)
* Fix luminance DDS texture-format detection

# What's New in xEdit 4.1.5p?

## TL;DR

This is one of the largest xEdit releases ever with ~700+ commits from 10+ contributors.

### Key highlights
* Fixed several critical bugs (#1276 nav tree staleness, #1379 OMOD reference null, #1437 deep copy injection failure)
* Massive definition updates across all supported games (TES3/TES4/FO3/FNV/TES5/FO4/FO76/SF1)
* FaceGen data decoded for TES4/FO3/FNV - FGGS/FGGA/FGTS now properly handled
* FO76: Added complete FISH record definition, updated for latest game version
* Starfield: Preliminary reflection support, extensive form flags and subrecords, blueprint load order handling
* TES5: Community Shaders detection, water current velocity updates, package improvements
* SNIFF: Major updates from Zilav (16-bit float handling, FO4 BSVersion > 130 support, new operations)
* Scripts improved (Assets Manager overhaul, Weather Editor fixes)
* Performance: Speedup for ReportRequiredMasters

### Contributors
ElminsterAU, robertgk2017, Zilav, Jonathan Ostrus, Kuroitsune, eckserah, FalloutCascadia, Bobbyclue, and special thanks to Arthmoor, Sibir, Wall, Cobb, and Aers for assistance.

## Bugfixes

* #1276 - Stale nav tree after override removal
* #1379 - Reference of copied property in OMOD record becomes null when double-clicked
* #1437 - Deep copy as override fails to copy when a record is injected in another plugin
* #1369 - FileByLoadOrderFileID now accepts string argument (contributed by Jonathan Ostrus)
  - Takes format expected as result from GetLoadOrderFileID
  - Pass 'FE 001' for modules showing `[FE 001]`, or '08' for '[08]'
  - Use IntToHex programmatically for simple integer values
* (contributed) - Fix external compare button failing if tab is detected as modified
* (contributed) - Fix Lite Mode dropdowns not selecting existing values position in compiled list
* (contributed) - Fix typo in delta patch message
* (contributed) - Add NULL back to landscape layers (technically wrong, but prevents thousands of errors in Game Masters)
* [TES4/TES4R] Fixed sorting by date issue (internal, not in a published release)
* [TES4R] QuickAutoClean - Fix not setting UDR'd references enable parent to Opposite State
* [Common] wbLandLayers - AfterLoad to fix NULL textures (credit to Arthmoor for helping figure it out)
* [Implementation] TwbFile.BuildReachable - DLVW Records should always be marked as reachable
* [Implementation] TwbMainRecord.Init - Move AfterLoad Execution to After Required Sub-Record processing

## Major Features

* [SF1] Proper support for BluePrint load order handling
* [TES4/TES4R] Don't force ESM before ESP in load order
* Support multiple CountPath
* xEdit - Automatically add game master as a Master when creating new files
* xEdit - Add Detection/Handling for SkyrimVRESL adding support for ESL and Update flags
* xEdit - Prevent removing the Game Master in Clean Masters
* Speedup ReportRequiredMasters
* Documentation: ModGroups Support for Load Order Rule Derivation

## Definition Updates

### All Games
* Remove wbCounter AfterSets in favor of SetCountPath
* DIAL/INFO - Add response summary key, misc cleanup
* DIAL/INFO - Add AfterLoad/AfterSet to Trim Leading/Trailing whitespace from dialogue prompts/responses
* wbLandLayers - Texture signature does not accept NULL
* NAVI/NAVM - Made more consistent across games, decoded bounds and approx location
* MSTT/DATA - Updated handling/Decoded for FO3/FNV
* ADDN/COLL - Add NamedIndex support (TES5/FO4/FO76/SF1)
* SCEN - Housekeeping, move functions to Common (TES5/FO4/FO76/SF1)
* Moved many duplicate functions to shared Common definitions unit
* Conditions - Fix Alignment Sort Keys for CIS1/CIS2

### Common
* wbFloatColors - Add DefaultValue and Range Constraint handling
* wbByteColors - Add ability to set Default values
* wbVec3 - Fix summary key
* wbNavmeshCoverFlags - Starfield has an additional flag
* Move wbFurnitureEntryTypeFlags to Common
* Move wbFacegen to Common
* Move wbDOBJObjectsAfterLoad to Common
* wbClmtTime - Fix out of range error loop
* wbModelInfo - Update NewModelInfo handling, drop unneeded counter callbacks
* wbNavmeshTriangleFlags - FO76 has a new flag

### TES3
* WTFEIN - Definition update

### TES4
* CELL\XCLL - Updated float handling/range constraints (credit to Sibir)
* PACK/PSDT - Update Month names to match CK
* SOUN - Add AfterLoad
* TREE - Add missing Record Flag and update names to match CK
* WATR - Add ByteColors Defaults and Missing Record Flag
* EFSH/DATA - Fix OptionalFrom

### TES4R
* CELL - Add wbSimpleRecords check for XLRL

### TES5
* LIGH - Update Community Shaders support for Inverse Square Lighting, and some DontShows to match CK
* Add detection for Community Shaders flags in CELL/LIGH
* STAT - Enforce Has Distant LOD flag when adding LOD models
* STAT\DNAM - Set Default Value on Max Angle
* WTHR - Define Old Cloud Textures, clean up
* WATR - Clean up, add defaults and required per CK
* PACK - General cleanup, define enums for schedule data
* PACK - Update Hour handling and set defaults
* PACK - Package Target/Location FormID references do not accept NULL
* PACK\PKDT\Interrupt Flags - Set Default Value and hide Unknowns
* PACK\Procedure Tree/Data Inputs - Add DontShow if a Package Template is set
* PACK\XNAM - Set Size to 1 Byte
* RGDL - Initial implementation from FO3/FNV
* EFSH - Decode DATA from Cobb
* SOPM - Updated handling from Cobb
* SNDR - Update FNAM/LNAM Handling, add GNAM FormID Signature check
* MOVT\SPED/INAM - Update Float Handling
* FURN\MNAM - Flag decoding from Cobb
* COBJ\CNAM - Add FormID Reference Signature checks
* wbXSCL - Normalize to range 0.0 through 10.0
* PERK\wbPerkEffects - Tweak Alignment Sort Keys
* QUST\Aliases - Cleaned wrong sub-records from Location Alias and other misc cleanup
* REFR - Update Record Flags
* CELL/REFR - Update Water Current Velocity data
* NPC_ - Update Template Actor handling (also FO4/FO76/SF1)
* NPC_\Packages - Add error detection for Quest owned Packages (also FO4/FO76/SF1)
* wbConditions - Update Parameter Types and Defs (also SF1)
* wbConditions - Correct special handling of GetCrimeGold parameter (also FO4/FO76/SF1)
* wbConditions - GetInfamy condition functions have the same special handling as GetCrimeGold (also FO4/FO76/SF1)
* wbConditions - Add TRGT signature support for Reference parameters (also SF1)
* FSTS - Update Counters/Arrays from Cobb (also FO4/FO76/SF1)
* REGN\RGDS - Decode 2nd Unknown as a FormID pointing to an LTEX

### FO3
* WATR - Set Default Values and Adjust required sub-record handling
* WTHR\Cloud Textures - Fix default value handling

### FO3/FNV
* INFO\INCC - Correction to None display
* wbIdleAnam - "Loose File" flag identified by Wall
* MSTT/WEAP/CELL - Decode and confirm unused fields
* WEAP\DNAM - 2 Fields confirmed as Unused
* CELL\XCET - Confirmed as Unused
* DOBJ/DATA - Add FormID signature checks

### FO4
* Multiple ACHR subrecords defined (happens when swapping base)
* STAT - Add VMAD (set on one record in vanilla master)
* Update map markers from Nuka World DLC (contributed by FalloutCascadia)

### FO4/FO76
* CVPA - Fix Sorting/Alignment
* NAVI/NVMI - Category changed to Flags
* MGEF\SNDD - Add Alignment Sort Key

### FO4/FO76/SF1
* ARMO/WEAP\DAMA - Move wbDamageTypeArray to Common, adjust for FO4

### FO76
* Update Form and HEDR Version
* NPC_\QNAM - Fix Colors type
* Add FISH record with complete definition (contributed by eckserah)
* Update hardcoded AVIF for latest version (contributed by eckserah)
* Multiple updates for LIVE/PTS including new condition functions (contributed by eckserah)
* NAVI/NVMI - New condition functions and record types
* wbNVNM - Fix union size check

### SF1
* Updated basic Reflection support/organization
* Preliminary Reflection Support - Editing still blocked
* Extensive form flags and subrecords across many record types
* LCTN - Mark unknowns as benign, add BaseFormComponents
* PNDT - Fix CNAM/EOVR handling, remove Required from CNAM, decode EOVR\Worldspace\[2], add NULL to INAM\Atmosphere Valid Sigs
* QUST\Aliases\ALCO - Add Project to list of valid FormIDs
* ReferenceRecord - Added XALG Sub-Record

## Scripting

* [Assets Manager] - Major overhaul
  - Add detection of texture paths in Book Descriptions
  - Add TES3 Support
  - Add TControl ScaleValue Support
  - Only do generic Model checks for games that haven't made it redundant
  - Fix reading LOD .nifs on STATs
  - ARMA Check for Weight Slider Flag
* [Weather Editor]
  - Fix Color Panels not showing when Themes applied
  - Add TControl ScaleValue Support and StyleElements
* [Apply Custom Scripted Filter] - Add missing options from Apply Filter Form, and organization
* [Find ESP Plugins which could be turned into ESL] - Add ESM check for New Cells warning
* General - Add TControl StyleElements options and ScaleValue function
* Expose CreateHashTES3 and CreateHashTES4 functions

## SNIFF

* Update to version 1.7/1.8 with file structure reorganization
* Major updates from Zilav including:
  - Better handling of 16-bit float numbers
  - Minimal support for FO4 meshes with BSVersion > 130
  - New operations added
  - Updated existing operations
  - Removed obsolete operations
* Move MSHeap to first Uses unit in project file
* Move Proc units to Sub-Folder
* [Check For Errors]
  - Expanded Shader Types/Flags checks
  - Check BSEffect/BSLighting controllers on wrong shader type
  - Check BSTriShapes in facegen (should be BSDynamicTriShape)
  - Check texture slots being set but not used
  - Skip Parallax shaders for white vertex colors
  - Check mismatched partition counts
* [Universal Fixer]
  - Expanded Shader fixes including Own_Emit, EnvMap_Light_Fade
  - Remove empty BSXFlags
  - Update Motion System for collision layers
  - Add MultiLayer Parallax checks
  - FixAnim - Detect and fix mismatched names on Object Palette entries
  - FixShaderProperty - Add MultiLayer Parallax Shader Type/Flag checks
  - Fix handling of Vertex_Alpha flag when removing Tree_Anim
* [Vertex Color Painting] - Skip Parallax and Tree_Anim shaders for Remove

## FaceGen Standardization

* [TES4/FO3/FNV] Decoded FGGS/FGGA/FGTS for FaceGen data (contributed by Kuroitsune)
  - Note: The sliders in the official tools simply amplify the effect; the actual data stored are just the movement of the morph keys
  - The EGM/EGT store the associated rigging

## Additional Changes

* Forms - Add wbTwiddleHeight helper procedure to make UI Scrollbars appear correctly
* Feature - Hold shift when adding to record group to add multiple
* Fix Script window Line/Col reporting wrong values
* Prevent file saving if "Optimized" File Flag is set
* Expanded "Filter for Unnecessary Persistent Refs" handling
* Temporarily disable flagging all UDR'd ACHR/ACREs as persistent
* Update SEQ File message in MainForm
* [Implementation] Change DIAL/DLBR/SCEN reachability check
* BSArch - Allow .fuz files to be compressed (ship compressed from Bethesda)
* NIF - Add basic UserVersion2 = 132 Support (not fully tested)
* LOD/SNIFF - Update wbNormalizeResourceName
* Various fixes for previous merge
* Move Argument for those that know what they are doing

## Contributors

This release includes contributions from:
* ElminsterAU
* robertgk2017
* Zilav (major SNIFF updates)
* Jonathan Ostrus (jbostrus)
* Kuroitsune
* eckserah
* FalloutCascadia
* Bobbyclue
* Arthmoor (assistance)
* Sibir (assistance)
* Wall (information)
* Cobb (decoding work)
* Aers (information)

# What's New in xEdit 4.1.5o?

## Bugfixes / Minor Changes

* #1425 - Multiple Definition updates. Scripts may need updates.
    * [TES4/TES4R] CREA - Remove AfterLoad, wasn't actually needed and was causing an issue with Delta Patches.
    * [TES4R] CELL \ XTLI - Decoded as Thread Level.
    * [TES4R] REFR \ XAAG - Appears to be a GUID, decoded as such for now. Scripts should Get/Set edit value as proper GUID string.
    * [SF1] SurfaceTreePatternSwapInfo_Component fix for decoding error
    * [TES5/FO4/FO76/SF1] QUST - Added auto collapse and summaries to VMAD, Stages, Objectives, and Objective Targets
    * [ALL] Conditions - Add proper Sort Keys to enable correct Alignment.
    * [ALL] Conditions - When changing function it should not update the view for relevant field types.
    * [ALL] CREA/NPC_ \ ACBS - Update Level handling to respect the range constraint enforced by the Game/CKs.
    * [ALL] Fix crash when right clicking container children.
    * UI - Renamed Overlay to Update on the Module Selection Form.
    * UI - Added more collapse view toggle options (still not complete)
    * xEdit - Force file flags based on file extension for all game modes where applicable.
    * xEdit - Fix endless loading due to GRUP headers in modules have a size too small for their own data.
    * xEdit - Fix Copy as Wrapper handling for Leveled Lists 

# What's New in xEdit 4.1.5n?

## Oblivion Remaster support

Added support to load Oblivion Remaster content. There is a new game mode argument TES4R to facilitate this.

## Bugfixes / Minor Changes

* #1415 - Multiple Definition updates. Scripts may need updates.
    * Feature: Add option in filter dialog for element contains text.
    * Scripting/API: Add new function RecordFromFileByFormID to get a record interface.
    * [SF1] Added EFRM and EORI which are present on Surface
    * [SF1] Component DAT2\Block Height Adjustments added names for entities.
    * [SF1] Component DAT2\Surface Tree Pattern Swap partiall decoded.
    * [SF1] Component DATA\Overlay Designated Placement Info decoded.
    * [SF1] Renamed Rows/Columns headers for component Block Height Adjustments and SFPT sub-records. Which were backwards and mislabeled in cases. This will impact scripts.
* #1412 - Multiple Definition updates. Scripts may need updates.
    * [TES3] Major decoding work
    * [TES4] ARMO - Group Model Sub-Records
    * [TES4] CLOT - Group Model Sub-Records
    * [TES4] CREA \ NIFZ - Change name to Model List to make CK
    * [TES4R] CELL - New XLRL and XTLI subrecords
    * [TES4R] REFR - New XAAG and XACN subrecords
    * [FO3/FNV/TES5/FO4/FO76] ARMO - Group Model Sub-Records
    * [FO3/FNV/TES5/FO4/FO76] ARMA - Group Model Sub-Records
    * [TES5] RACE - Update Tint Masks array
    * [FO4] IDLM - Add PNAM/QNAM mutually exclusive sub-records with AfterSets and DontShows
    * [FO4] INGR - Add PTRN Sub-Record
    * [FO4] REFR - Add XPWR Sub-Record
    * [FO4] ReferenceRecord - Add wbRagdoll and XHLT
    * [FO76] PLYT - Add ANAM/BNAM names
    * [SF1] ARMA - Group Model Sub-Records
    * [SF1] COBJ \ CIFK - Decoded as Instanced Filter Keyword
    * [SF1] INFO - Add TPIC, same as previous games.
    * [SF1] WRLD \ CNAM - Exclude from being set when no Parent Worldspace is set.
    * Scripting/API: Add gmTES3 as a recognized wbGameMode

## Scripting improvements

`function RecordFromFileByFormID(aeFile: IwbFile|string; aiFormID: integer|string): IwbMainRecord` can be used to get a main record interface.
The file can be specified using a file interface or a string consisting of the module filename.
The FormID can be specified using an integer value or a string.
You can mix and match.

Examples
```pascal
var
  eFile : IwbFile;
  rec   : IwbMainRecord;
Begin
  eFile := FileByName('Skyrim.esm');
  rec := RecordFromFileByFormID(eFile, $0000000F);
  rec := RecordFromFileByFormID(eFile, '0000000F');
  rec := RecordFromFileByFormID('Skyrim.esm', '0000000F');
end;
```

# What's New in xEdit 4.1.5m?

## Bugfixes / Minor Changes

* #1410 - [FO76] Updates for LIVE and PTS as of Feb 2 2025 version 0.2.1707.0
* #1400 - Scripting API
    * Scripting/API: Add functions GetValue and GetElementValues to return resolved values such as decoded hashes.
    * Scripting/API: Allow adding masters with silent argument to prevent message log notification.
    * Scripting/API: Add procedure AddMastersIfMissing to add multiple masters to a file with option to sort or silent add.
* #1398 - [SF1] QUST\QDUP added from patch 1.14.74
* #1396 - [TES3] Major decoding work.
* #1393 - Multiple Definition updates.  Scripts may need updates.
    * [ALL] Leveled Lists had "Reference" renamed to a list specific name. Scripts will need updates.
    * [TES4] wbConditionFunctions - Add 3 missing OBSE Functions
    * [TES4] - Collapse wbEffects to a single Variable
    * [FO3/FNV] IDLE - Update ANAM
    * [FO3/FNV] NAVI - Decoded the rest of NVMI, Added Summaries/Sorting
    * [FO3/FNV] PACK - Cleanup Type Specific Flags
    * [TES4/FO4] FLOR \ PFIG - Updated accepted form ids
    * [TES5/FO4/FO76/SF1] NAVI - Made more consistent across the games
* #1392 - [SF1] PERK\ATAN definition update

## Scripting improvements

`function GetValue(aElement: IwbElement): string` and `function GetElementValues(aElement: IwbElement; asPath: string): string` can be used to get the display value of an element. Useful for things like decoded texture hashes and such.

`procedure AddMastersIfMissing(aeFile: IwbFile; akList: TStringList; abSortMasters: boolean = True; abSilent: boolean = False)` can be used to add multiple masters from the passed TStringList, optionally silent without message log notification.

`procedure AddMasters(aeFile: IwbFile; akList: TStringList; abSortMasters: boolean = True; abSilent: boolean = False)` and `procedure AddMasterIfMissing(aeFile: IwbFile; asMasterFilename: string; abSortMasters: boolean = True; abSilent: boolean = False)` have been expanded to accept boolean arguments for abSortMasters and abSilent.

# What's New in xEdit 4.1.5k?

## Bugfixes / Minor Changes

* #1384 - [TES5] AVIF definition updates. Scripts may need updates.
    * CNAM decoded for Skill category
    * ICON decoded for Image Filename as listed in CK
    * Perk Tree\FNAM decoded as boolean for Parent Required
* #1377 - Multiple Definition updates
    * [ALL] WRLD - Updated Required Tags and Default Values
    * [ALL] WTHR - Updated default values and set Required where applicable from the CKs
    * [FO76] PERK\DATA - Resolves crash
    * [FO4/FO76] NOTE - Cleaned up definition
    * [SF1] RSPJ names updated to match CK
    * [SF1] RSPJ\FVPA Updated allowed signatures.
    * [SF1] Add .ccc file support
    * [SF1] WRLD\NAM7 - Fix typo in name
    * [SF1] REFR\Water Current Sub-Records Decoded
    * [SF1] WTHR - WSLS/WSLD Decoded
    * [SF1] PNDT\EOVR - Decoded new sub-record
    * [SF1] INGR - Decoded Ingredient Record
    * [SF1] NOTE - Decoded Note Record
    * [SF1] ZOOM - Update field names to better match CK
    * [SF1] AMDL - Added BaseFormComponents, New Flag, and Updated field names
    * [SF1] PROJ - Added new Flags
    * [SF1] AFFE - Support Add to Event
    * [SF1] DIAL - Add additional vehicle support
    * [SF1] PACK\PDTA - update for new target types
    * [SF1] TERM - Fully decoded. May affect scripts.
    * [TES5] SCEN\DNAM - Fixed Typo
    * [TES4] WEAP - Small tidy-up
    * [TES5] IMGS/MATO - Definitions updated
    * [TES5] INFO - DATA Decoded sub-record
    * BSArchPro - Fix files in Music folder being erroneously moved to Sound + Compressed Check

# What's New in xEdit 4.1.5j?

## Bugfixes / Minor Changes

* #1373 General Definition Cleanup
    * [ALL] WRLD and WTHR definition updates. Names changed, may affect some scripts.
    * [ALL] OFST\CLSZ\VISI - Updated the World Columns\Rows Counter functions to better handle floats
    * [SF1] WTHR\CLDC - Decoded

# What's New in xEdit 4.1.5i?

## Bugfixes / Minor Changes

* corrected fixup for broken internal FileFormIDs in Starfield
* #1372 - Multiple Definition Updates
    * [TES5] DLVW\ENAM - Decoded full Enum
    * [TES5/FO4/FO76/SF1] DLVW - Cleaned up the record across the games
    * [TES5/FO4/FO76/SF1] NAVM/NAVI - Exception Fix
    * [ALL] WTHR definition update - names changed, may affect some scripts.

# What's New in xEdit 4.1.5h?

## Bugfixes / Minor Changes

* Initial support added for medium Masters
* Navmesh code integer overflow fix.
* [SF1] - Multiple Definition Updates
    * LCTN\LCEC definition update
    * Add GetGamePlayOptionCurrentValue to CTDA conditions.
    * add AVMP parent subrecord to AVMD and correct group name to match CK AVMS instead of just AVM
* [FO4] Correct LIGHT\WGDR - SNAM order
* [FO76] - Multiple Definition Updates
    * Added new event CBGN: Caravan Begin Event
    * Added FURN and GMRW to the quest stage decider
    * Fixed IsPreviousMeleeAttackEvent condition function.
    * Added GetLanguage, IsNextClipLastShot, WornInOrOutOfPowerArmorHasKeyword, IsPlayerInBestBuildCamp, GetIsInExpedition, IsCaravanAvailable, and IsUsingAltCurveTable condition functions
    * Added IsNextClipLastShot entry point.
    * L1 is Location1, L2 is Location2, L3 is Location3
    * Modify NVNM to check for length and if it's empty it's a marker.
    * Added Item Rarity category for keywords.
    * Added Weight Mult armor property
    * Added WeightMult, AmmoConsumption, Overheating, OverheatRateUp, and OverheatRateDown weapon properties
    * Added Quest to ARMO
    * EPF2 can be a curve table if the type is Float
    * Added Caravan quest type.
* #1367 - Multiple Definition Updates
    * Spurious VTEX removed from games that don't support it.
    * [SF1] Vehicle data decoded
    * [FO4] Fix sub record order of ALCH\DEST position.
    * [FO4] MSTT\DATA and STAT\DNAM have default values set.
    * [ALL] WRLD definitions updated
    * [ALL] Put better/more readable names on the various WRLD sub-record common defs.
    * [ALL] Weather record definition changed to using a shared definition so some names may have changed.
    * [ALL] LAND Definition Complete Cleanup/Refactor, some  names changed for better readability
* #1353 - Overhaul code refactor to move duplicated code into common shared functions.
    * Updated Worldspace Arrays
    * Decoded/Defined CLSZ, and VISI.
    * Cleaned up the definitions for Large Refs, MHDT, OFST, CLSZ, VISI across the games.
    * [FO4/FO76/TES5/SF1] NPC_\WNAM renamed "Skin" to match the CK.
    * [TES5] ARMO and ACHR: Add Visible When Distant flag
    * [TES5] ACHR: Add XLOD sub-record
* #1368 - Fixed not finding ModName ini

# What's New in xEdit 4.1.5g?

## Bugfixes / Minor Changes

* #1325 - [SF1] GPOG/GPOF decoding for Game Play options
* #1326 - [FNV] Additional code to handle Epic release of Fallout New Vegas with special folder naming.
* #1328 - Internal code update to use generic shared color functions. May affect some scripts.
* #1330 - Allow Referenced By view to remain while quickly scrolling records.
* #1331 - [FNV] Update CTDA data for ShowOff v1.80
* #1332 - Multiple Definition Updates
    * Adjust RTF Whats New document text to match current theme at time of loading editor.
    * multi select copy as new will observe all prefix/suffix add/remove requests
    * Provide message log for number of masters removed.
    * [FO4/FO76] update Object Template "Addon Index" element name to be less ambiguous as "Parent Combination Index"
    * [FO4] Fix Variable type properties on scripts causing corrupted view on VMAD
    * [SF1] fix StarID lookup check code
* #1337 - Multiple Definition Updates
    * [FNV] Update CTDA data for JIP LN NVSE Plugin v51.30
    * [FNV] Add CTDA data for AnhNVSE v1.3.1
    * [FNV] Update CTDA data for JohnnyGuitar v5.07
    * [FNV] GetArmorARAlt technically accepts any item FormID, but only makes sense with ARMO.
    * [SF1] Fix typos in SF ESL/Overlay errors
* #1351 - Scripting: New TemplateAssign function assigns templates by name

# What's New in xEdit 4.1.5f?

## Fallout 4 NG support

Added support to archive handling to read and extract from v7 and v8 BA2 files.

## Bugfixes / Minor Changes

* #1304 - Multiple Definition Updates
    * [SF] LIGH - mark fields unused instead of unknown, 
    * [SF] OMOD - fix extraneous null character on name, add enum for types
    * [FO4/FO76] SPGD - Mark fields as unused instead of unknown
* #1306 - [TES5VR] Fix TES5VR Backported ESL not correctly allowing extended low form range.
* #1307 - Scripting: Fixed math functions
* #1309 - [FNV] NPC Assertion Fix
* #1314 - [TES5/SSE] Add Obstacle Flag to DOOR, FURN, TREE
* #1316 - [TES5/FO4] Overhaul SCEN Definition
* #1318 - [TES5/FO76] VOLI - Show color when the rgb values are collapsed
* #1319 - [FO76] Definition updates for recent game update.
* #1320 - [FO3] Spelling correction

# What's New in xEdit 4.1.5d?

## Bugfixes / Minor Changes

* #1301 - [SF] Update TMLM to restrict UNAM/TNAM based on terminal menu type
* #1302 - [SF] Update for new FXPD record and MUST/MSTF subrecord
* #1303 - [ALL] Added Steam VDF parsing to find installation paths for supported games
* #1294 - Scripting: Restored previously replaced script functions
* #1296 - [FNV] Update CTDA data for SUP & ShowOff
* #1293 - [TES5/SSE] Additional decoding for Dialogue View

## Steam VDF Parsing

Support for detecting the Steam libraries and reading installation paths for supported games directly from Steam. This will
only work for games purchased through Steam. Not shortcuts for games added to the Steam game list. This should alleviate
most occurrences where xEdit will fail to locate a game if it was moved after install, or if an update removed the registry
entries.

# What's New in xEdit 4.1.5c?

## ESL supported in Skyrim VR

When using TES5VREdit, if the installed "Skyrim VR ESL Support" SKSE plugin is detected, xEdit activates now ESL support.

## Bugfixes / Minor Changes

* #1273 - [TES5/SSE] Update Navmesh/NAVI definitions/decoding
* #1277 - FNV: Update CTDA data for newest NVSE plugins
* #1279 - [TES5/SSE] Update Offset Data 
* #1280 - [TES5/SSE] Update Location LCEP/ACEP 
* #1282 - [TES5/SSE,FO4] Update Landscape 
* #1283 - Scripting: Added more math functions 
* #1284 - Miscellaneous scripting changes
* #1285 - [SF] new BNAM subrecord on header from patch 1.9.51 
* #1286 - Misc Flag, Unknown Decodes; Typo Fixes
  * [FO4] ARMA Flag Unknown 9 -> Has Sculpt Data
  * [FO4] SCEN Flags Unknown 5, 9 -> Has Player Dialogue, Pause Actors Current Scenes [FO4] RFGP PNAM ? Pack-In
  * [FO4/76] SCCO XNAM -> Coordinates for use in the CK's visual layout [TES5, FO4/76] Misc typo fixes
* #1287 - [SSE] Update XCLC in CELL
* #1290 - [TES5/SSE] Water currents 
* (reported on discord) - spurious access violations

# What's New in xEdit 4.1.5b?

## Extended FormID Range in Skyrim Special Edition

Support for Extended FormID Range (001-7FF) has been added for Skyrim Special Edition modules with a header version of 1.71.
This works exactly the same as Extended FormID Range support for Fallout 4 with header version 1.0.

### Important

Modules that have masters with version 1.71 should themselves be version 1.71 modules, otherwise there will be errors when trying to reference or override any records with a FormID that falls into the Extended Range (001-7FF).

## Bugfixes

* #1249 - [TES5/SSE] made LCTN definitions properly formversion aware
* #1254 - Report Error when a NULL Faction is in the Function GetCrimeGoldViolent/GetCrimeGold/GetCrimeGoldNonviolent
* #1260 - REFR Overrides are placed in wrong cell if X or Y position is exactly -n*4096.0
* #1266 - SSEEdit64 4.1.5 access violation
* (reported on discord) - array access in scripts can result in incorrect RangeCheck errors on 32bit
* (reported on discord) - conflict status is not properly reset if a record is removed
* (reported on discord) - [SF] PLDT\Radius is incorrectly defined as Integer instead of Float
* (reported on discord) - ONAM in the File Header is always missing it's first entry
* (found by developer) - [SF] corrected SCEN record definitions to account for changes in Starfield 1.8.83.0
* (found by developer) - TwbLocalizationHandler is not thread-safe
* (found by developer) - Removing records might not always update the conflict status in the navigation treeview
* (found by developer) - "Check For Errors" on a node which has children only checks the children, not the record itself

## Minor Changes

* #1196 - Feature Request: Extend F2 to assigning editable elements
* #1245 - [SF] more TMLM definition
* #1248 - Information tab updates
* #1249 - [BSArchPro] warning about compressing strings
* #1255 - [SF] additional TERM decoding
* #1259 - [SF] People don't know how to properly create Quest Aliases
* (reported on discord) - [SF] added PRDS to PROJ definitions

## Important

Any ESM flagged (implicit or explicit) module which contains overrides of temporary records and has previously been saved by xEdit must be resaved to correct the incorrect ONAM written by previous versions. This includes any modules cleaned by QAC. Failure to do so means that the game engine will ignore the override that is missing from ONAM.

## Partial Form Support

Initial support for Partial Forms has been implemented:

* Records marked as Partial Form are ignored in conflict status determination.
* The Partial Form Flag is correctly displayed as a Record Flag on all Records that support it.
* The Partial Form Flag can only be set on records where it is likely safe to do so.
* Setting the Partial Form Flag will remove all subrecords except EditorID.
* Removing the Partial Form Flag will restore the subrecords from the highest visible master.
* The `-AllowMakePartial` parameter, which only works if you know what you are doing, will allow QAC to mark ITM records that can be Partial Forms as such, if they can't be removed because they have children.

### Warning

The safety of using Partial Forms in different contexts in the various game engines is still under exploration. Marking a record as Partial Form might result in engine bugs and unexpected behaviour.

# What's New in xEdit 4.1.5a?

## Bugfixes

* #1027 - [FNV] TESClimate Moons / Phase Length field is read from the .esm incorrectly
* #1240 - Conflict colors are not refreshed when filter is re-applied
* #1242 - GBFM Component Data - Property Sheet
* #1243 - [SF] WEAP\WVAR\Value - Min/Max typo

## Minor Changes

* #1243 - [SF] Added some more summaries
* #1244 - [SF] improved RACE record definition

# What's New in xEdit 4.1.5?

## Starfield

After a monumental effort of over 400 hours by me (ElminsterAU), along with the extensive contributions from numerous other contributors, this version now includes support for Starfield, with editing enabled.

To start xEdit in Starfield game mode, use the `-sf1` parameter or rename the exe to `SF1Edit.exe`.

### Initial Module Selection

#### Reliance on Plugins.txt

SF1Edit, consistent with its approach for all previous games, will source the initial selection of active modules from the `plugins.txt` file.

#### Ignoring sTestFile1 to sTestFile10 Entries

`sTestFile1` to `sTestFile10` within the `StarfieldCustom.ini` file will be disregarded by SF1Edit when determining which modules to initially select.

### The Immensity of Starfield's Game Data

Starfield is not just large; it's massive. Given its size, only the 64-bit version of xEdit can handle the game data.

#### First-Time Setup
On the initial start, the process of building reference information will consume memory in the 4 to 5 GB range. This setup will take over 10 minutes to complete. Although xEdit allows users to browse while this process is ongoing, it is strongly advised to refrain from any operations until the complete loading process has concluded.

#### Subsequent Startups
For subsequent launches, the cached reference information should load in just a matter of seconds.

### Known Engine Bugs and Flawed Design Decisions

Through rigorous testing and scrutiny (through decompilation) of the current game engine, a variety of bugs and design choices have been identified that negatively affect the modding capabilities of the game. It's crucial to note that the list below is not exhaustive; there are likely many undiscovered issues remaining.

#### FormID Fields Missing Mapping Code

Various record types contain FormID fields that lack the necessary engine code to map them from their file-internal FormIDs to the global, load-order adjusted FormIDs commonly displayed in xEdit and the game itself. Specific instances have been confirmed for the following records:

- Material on Impact Data Set (`IPDS`) records
- Start Scene -> Scene (`LCEP`) in Scene (`SCEN`) records
- Keyword (`KNAM`) in Sound Keyword Mapping (`KSSM`) records
- Adjacent Snap Nodes (`NNAM`) in Snap Template Node (`STND`) records
- Surface Block Array in Surface Pattern (`SFPT`) records
- Surface Patterns arrays in Surface Tree (`SFTR`) records

#### Pack-Ins (PKIN) Anomalies

Overriding Pack-Ins (`PKIN`)—even with an exact byte-for-byte copy—results in unpredictable behavior.

#### Generic Base Form (GBFM) Crashes

If `GBFM` records overridden in `BlueprintShips-Starfield.esm` are copied as an override from `Starfield.esm` into a new module listing both `Starfield.esm` and `BlueprintShips-Starfield.esm` as masters, the main record will crash to the desktop. Copying these records from `BlueprintShips-Starfield.esm` seems to prevent this issue.

#### Fragility in FormID Formats with ESL Flagging

Compared to previous games, changes in the format of file-specific FormIDs have been observed when any masters are flagged as ESL. This alteration significantly compromises the internal structure of all affected modules. Should the ESL flag status of a master change in either direction, dependent modules will become misreadable—unless all masters revert to their original ESL state.

To elaborate on the term "misreadable": While the file remains structurally valid, allowing the game, CK, and other tools to read it, the association between the contained records and their respective modules becomes scrambled. As a result, a FormID that once referenced, or a record that overrode a record in ModA, may unexpectedly appear to belong to ModB. This shift could potentially lead to overriding or referencing entirely different records of completely different types.

In addition to this fragility, this new design lacks clear advantages and adds a layer of complexity for any tools designed to support Starfield module files with ESL-flagged masters. As of the time of writing, no known tools support this new format. Consequently, no files that would be affected by this change are currently in circulation, offering Bethesda an opportunity to reverse this ill-advised alteration.

#### Caution Against Using sTestFile1 to sTestFile10 for Module Loading

Utilizing the `sTestFile1` to `sTestFile10` entries in the `StarfieldCustom.ini` file for the purpose of loading module files is highly discouraged. Doing so can create a chaotic environment where custom module files are loaded in an unexpected sequence, possibly interleaved with official files. This can lead to a variety of issues, including but not limited to, game crashes, data corruption, and other instability problems.

#### Plugins.txt Not Processed

The current game engine, as published, does not process `plugins.txt` for loading modules. It is highly recommended to use the "Plugins.txt Enabler" mod, along with a mod manager that supports `plugins.txt` for Starfield (e.g., MO2), to use module-based mods in the game.

#### General Observations about the current state of modding support in the game engine

It is evident from analyzing both the data structures in the provided module files and from decompiling game code that modding capabilities were not a consideration in the development of the game engine up to now. This can also be inferred from the fact that there has been no quality assurance testing of modding functionality from Bethesda, as various current engine bugs that appear in the context of using mods would have been obvious showstoppers. Any existing modding capabilities appear to be incidental, stemming from the engine's legacy code base and the required work needed in that context to maintain functionality within the confines of editing `Starfield.esm` using the internal version of CK2.

This does not mean that Bethesda won't or can't still fix this. It is simply a statement about the state as it is right now.

### Limitations (Implemented to Mitigate the Impact of Identified Engine Bugs and Design Flaws)

To navigate around the array of engine bugs and less-than-ideal design decisions, SF1Edit 4.1.5 imposes the following limitations:

#### Reflection-Based Data Streams

Records that contain data streams reliant on reflection—a programming technique unrelated to in-game visual reflections—cannot be copied as overrides. This limitation stems from the fact that these data streams are yet to be fully decoded. They may contain FormIDs that would require remapping when copied to a different module.

#### Unmapped FormID Fields

Any FormID field that is not mapped by the game engine can only contain a non-null value under specific conditions:
- The module containing this field must list `Starfield.esm` as its first master.
- Even when `Starfield.esm` is the first master, the FormID field can only take on values formatted as `00xxxxxx`, where the `xxxxxx` references a record belonging to `Starfield.esm`.

#### Pack-Ins (PKIN)

Due to their unpredictable behavior when overridden, Pack-Ins (`PKIN`) records cannot be copied as overrides in SF1Edit 4.1.5.

#### Modules with ESL or Overlay Flags

Modules with either the `ESL` or `Overlay` flags set cannot be saved in SF1Edit 4.1.5.

#### Modules with Masters Having ESL or Overlay Flags

If a module has a master file that carries either the `ESL` or `Overlay` flags, SF1Edit 4.1.5 will neither save nor read such a module.

#### Game Masters Must Be Loaded

The module selection dialog box in SF1Edit will prohibit the deselection of `Starfield.esm` and `BlueprintShips-Starfield.esm`. These files are essential and must be loaded at all times.

#### Game Masters as Required Masters for New Modules

When you create a new module, SF1Edit will automatically add `Starfield.esm` and `BlueprintShips-Starfield.esm` as masters. The "Clean Masters" function will not remove these modules, as they are considered obligatory.

#### Official Game Modules Are Read-Only

Be aware that the official game modules—namely `Starfield.esm`, `OldMars.esm`, `Constellation.esm`, and `BlueprintShips-Starfield.esm`—are read-only. You will not be able to make modifications to these modules.

### The Case for Exclusively Supporting .esm Files in Starfield

The publication of mods in the .esm format is strongly encouraged, a practice that should ideally extend to most previous Bethesda games. However, the widespread use of .esp modules for older titles renders a complete switch impractical for those games.

For Starfield, we stand at a unique juncture where a unified effort can set the standard that all published mods should be .esm files. That means that SF1Edit will, for the time being, only support the creation and saving of .esm modules.

#### Technical Justifications:

1. Loading Sequence and Conflict Resolution: The game engine necessitates that all `ESM`-flagged modules load before non-`ESM` modules. When mods are released in mixed formats (`ESM` and non-`ESM`), it creates two distinct categories that cannot intermingle. Consequently, this severely limits the ability to resolve conflicts through load order adjustments.

2. Resource Limitations: Temporary references like `REFR`, `ACHR`, etc., are treated differently in `ESM` and non-`ESM` modules. In `ESM` modules, these records are loaded into memory only when the player approaches them (within the `uGrid` range), offering a more efficient use of resources. In contrast, non-`ESM` modules load all these temporary references at the start of the program, keeping them in memory throughout the game's runtime. The game engine only has a fixed, finite number of reference handles available for use, regardless of the system on which it is running. Every loaded reference will use one of these handles, hence it is imperative that all modules with temporary references are `ESM` modules, to prevent issues from running out of reference handles.

3. Consistency and Debugging: Non-`ESM` mods are always loaded as persistent, which might not reveal certain bugs during testing. If a user later attempts to convert such a mod to `ESM`, unforeseen issues may emerge. Hence, both the development and testing phases for mods with temporary references should occur in the `ESM` environment.

Combining these factors leads to a logical conclusion: all mods, especially those with temporary references, should be released as `.esm` modules. The `.esm` file extension ensures that the game engine sets the `ESM` flag, providing users with the assurance that their entire load order is compatible and can be freely adjusted.

#### SF1Edit's Stance

In line with these considerations, SF1Edit will, for the time being, only support the creation and saving of `.esm` modules.

#### Additional Note

As an added benefit, this approach makes it easier to identify potentially problematic modules that were created and released prior to the availability of appropriate tools, as most of these will likely be in `.esp` format.

## Updated Developer Message

We've updated the Developer Message. Please take a moment to read it.

## View Pinning and Drag'n'Drop from the Navigation Treeview

In the top-left corner of the View tab (left of the filter) is a pin button. Pressing this button locks the View tab, allowing you to scroll through the left-hand Navigation Treeview without updating the View to a different record.

You can then drag and drop records from the Navigation Treeview onto compatible FormID-containing elements inside the View tab. For arrays of FormIDs, you can also drop a record onto the array itself, adding a new element with the dropped record's FormID as its value. Multi-selection of multiple records for simultaneous drag and drop is supported if the target is an array.

## Fallout 76 Support

Support for Fallout 76 has been included primarily for inspecting game data and creating delta patches to track changes in game data with each update. Module-based mods are not supported by Fallout 76.

To start xEdit in Fallout 76 game mode, use the `-fo76` parameter or rename the exe to `FO76Edit.exe`.

Special thanks to Eckserah for continually updating the Fallout 76 definitions to keep pace with the game's constant changes.

## TES3: Morrowind Support (View-Only Capability)

xEdit 4.1.5 incorporates support for TES3 (Morrowind), with the current functionality limited to viewing game data.

### Initialization

To access this feature, launch xEdit in Morrowind game mode using the `-tes3` and `-view` parameters. Alternatively, rename the executable to `TES3View.exe`.

### Accommodating FormID Differences

Morrowind's file structure diverges significantly from the architectures of later Bethesda games, particularly concerning the absence of FormIDs—a core element in xEdit's design. To bridge this gap, xEdit generates "virtual" FormIDs for all TES3 records, enabling coherent interaction within the xEdit environment.

### Virtual Groups for Easier Display

Unlike later games, the TES3 file format doesn't categorize records into groups. To improve navigability, xEdit artificially creates "virtual" groups, aligning them with the organization expected in modern Bethesda titles.

### Handling CELL Records and References

In TES3, individual references (like `REFR`, `ACHR`, etc.) are embedded within a `CELL` record, contrary to the practice in later games where such references are stored as individual records in a child group of the `CELL`. To facilitate more straightforward viewing, xEdit extracts these embedded references and places them into a "virtual" child group under the `CELL`, each denoted as a distinct `REFR` record.

## Summaries and Collapsible Nodes in the View Tab

### Collapsing and Expanding Nodes

Within the View tab, each node provides a collapsible interface. You can toggle these nodes using the `[+]` or `[-]` symbols located to the left of the node name. Alternatively, keyboard shortcuts `+` or `-` can also be employed for the same purpose. The state of each collapsed or expanded node is remembered on a per-record basis but may be reset when navigating away from the current record.

### Bulk Operations with Ctrl Key

For bulk operations, hold down the `Ctrl` key while toggling a node. This action will collapse or expand all nodes of the same type—useful for handling array elements, for example. This state is temporarily remembered and will be applied when navigating to other records. However, this setting is session-specific and will be lost upon restarting the program.

### Default Settings and User Customization

Certain container elements in the View tab now default to a collapsed state. Users can modify this default behavior by accessing the Options within the View tab, allowing customization on a per-element-type basis.

### Element Summaries

To enhance usability, many types of container elements now feature summaries that display crucial information from the hidden elements when the node is collapsed. The process of defining these summaries is ongoing, and user feedback is highly valuable for identifying additional types of summaries to implement.

### Record-Level Summaries

In addition to container-level summaries, some records also feature overarching summaries. These are particularly useful for records lacking a defined name and are displayed in the left-hand navigation tree under the "Name" column.

### Visual Indicators for Color

Where a summary represents color attributes, a visual sample of the color is rendered within the summary for immediate reference.

## Model Information Decoding

### Understanding MODT Subrecords

The `MODT` subrecords, along with other subrecords sharing the same format, are now fully decoded. These subrecords primarily contain model-related information extracted from the .nif files. While the presence of this information doesn't appear to be critical for the game's operation—meaning that missing or incorrect `MODT` data doesn't seem to cause in-game issues—it is believed to serve optimization and read-ahead purposes.

### Texture File Hashing

Among the multiple data points, these subrecords include path and filename hashes for the texture files utilized in the model. To render these as actual filenames and paths within xEdit, the program constructs an index comprising all files in the loaded archives as well as loose files in the data folder, each matched with its respective hash. This capability, however, is limited to the files and paths that exist on the user's machine.

### Significance for TES5/SSE

Full support for decoding `MODT` is especially crucial for TES5/SSE. These games introduce complexities because they actually employ two different, mutually incompatible, formats of this subrecord based on the form version. In the past, when xEdit displayed this subrecord merely as an undecoded byte array, it enabled users to copy this data between records with different form versions using drag-and-drop actions. This practice led to the risk of causing in-game crashes because the data within a record may not align with the format expected by the game engine based on the form version of that record.

### Automatic Conversion and Error Checks

To mitigate such issues, xEdit now automates the conversion of Model Information when copied between records with differing form versions. This ensures that the subrecord data aligns with the appropriate format dictated by the form version of the receiving record. Furthermore, xEdit's error-checking functionality will identify any instances where a subrecord contains data that is incompatible with its form version.

## Effective Dialog Response (INFO) Order Inside Dialog Topic (DIAL)

### Introduction to Virtual Subrecords: INOM and INOA

The `DIAL` record now features two new, virtual subrecords—`INOM` and `INOA`. It's crucial to understand that these subrecords are not part of the actual file format. They are neither saved by xEdit nor can they be modified by users.

### Importance of INFO Order

The sequence in which `INFO` records appear under each `DIAL` within the game engine is of paramount importance. This is because the game engine evaluates these `INFO` records in their presented order when selecting the next dialog response.

### Complexity in Sorting Rules

Determining this order is far from straightforward. The rules governing the sort order of these records are complex and are further complicated when only some records are overridden in individual modules. This sorting depends on multiple factors:
- The initial order of the `INFO` records in the files
- The content of the `PNAM - Previous INFO` subrecord within each `INFO` record
- The load order of modules affecting any of these records

Because it is virtually impossible for humans to manually determine this resulting order, xEdit now automates this process and reconstructs the sort order for you.

### INOM Subrecord

The `INOM` subrecord displays the order of the `INFO` records, considering only the masters (recursive) of the module in which they are contained. This is most likely the order that the mod author would see when editing that module in the official editor, such as TESCS or [GE]CK.

### INOA Subrecord

On the other hand, the `INOA` subrecord shows the order of the `INFO` records when taking into account all currently loaded modules in their load order, up to the current module. Importantly, the content of the `INOA` subrecord in the winning override (i.e., the rightmost column in xEdit) will reflect what the game engine perceives when initiated with the same modules in the same order as they are presently loaded into xEdit.

### Implications for Mod Interactions

With the introduction of `INOM` and `INOA`, mod authors and users can now more easily identify potential issues in the final dialog response order due to interactions between multiple mods.

## Bugfixes

* #826 - FO4 VMADs with complex script properties now parse completely
* #864 - Subgraph data is now correctly created/overridden
* #888 - Plugins with no masters can now resolve references to hardcoded records
* #897 - Fixed Assertion Failure when using Referenced By to jump to INFO
* #904 - Fixed issue where any mod referred to in INOM and INOA would be added to a mod's master list on override
* #908 - Fixed issue where overriding a creature in FO3/FNV mode didn't properly copy NIFZ and KFFZ sections
* #954 - Fixed IMAD unknown flags in 4.1.3h
* #1060 - Fixed issue where changing values in override didn't update record color on the left side
* #1223 - [SF] Adding Entries to a complex AVMD can result in an exception
* #1234 - [FO4] "MGEF \ Magic Effect Data \ DATA - Data \ Assoc. Item" expects wrong reference type.
* #1235 - Overflow converting Cardinal to Integer when using SetLoadOrderFormID on ESL load order ID
* (reported on Discord) - Fixed JvInterpreter, in 64bit, contains a bug that can result in AVs when accessing arrays
* (reported on Discord) - Fixed Copy as Override (with overwriting) shouldn't allow targeting the source
* (reported on Discord) - Fixed Tab order on Element View/Edit Form is wrong
* (reported on Discord) - Fixed QAC not working
* (contributed) - Various improvements and fixes to .nif handling
* (contributed) - [FO4] Enhanced BSMP decoding
* (contributed) - [FO4] Added LVSP (Leveled Spells) support
* (contributed) - [FO3/FNV] Improved decoding of IMGS

## Minor Changes

* #856 - Added the ability to apply xEdit script to selected refs in the Referenced By window
* #1090 - TES4: Add support for ACRE\XLOD
* #1096 - FO4: MO*F are first-person/facebone flags
* (reported on Discord) - Added an optional 4th `aSilent: Boolean` parameter to `AddRequiredElementMasters` script function
* Updated themes to versions that came with Delphi 11.3
* Compiled with Delphi 11.3
* (contributed) - Added option to copy paths and names when right-clicking on an element (under Clipboard)

## Update Skyrim SE - Generate Large References.pas

* Now uses cell coordinates instead of the position of the reference
* Primitives are not added as large refs by default
* Improved speed

# What's new in xEdit 4.0.5?

## Bugfixes

* #1002 - FNAM Scene Flags (Stop on Quest End -> Stop Quest on End)
* #1012 - [FO4] Condition GetIsID does not accept an Enchantment ID
* #1016 - [TES5/SSE] Quests/QNAM in SMQN shouldn't show as benign conflict
* #1034 - Incorrect encoding for cyrillic symbols for Player Dialog Prompts
* #1036 - QAC reports with multiple dirty checksums produce invalid LOOT masterlist entries
* (reported on Discord) - .strings files may not be saved if there were no changes to the .es? file
* (contributed) - CalculateFaceNormals always failed with assert
* (contributed) - fixed some scripts failing because of case sensitive comparison of element names
* (contributed) - removed duplicated script "Find plugins which could be turned into ESL.pas"

## Minor changes

* (contributed) - SSE: LIGH was missing LNAM -> LENS
* (contributed) - updated CTDA for latest xOBSE
* (contributed) - updated CTDA for latest xNVSE
* (contributed) - added hotkey actions Ctrl+C, Ctrl+Alt+C, and Del to Referenced By tab

# What's new in xEdit 4.0.4?

## Bugfixes

* #777 - [Skyrim SE/LE] - Unknown Map Marker TNAM value 59
* #788 - For Oblivion Copy as overrides fails for MGEF
* #792 - Flipped indexes in display of blocks and sub-blocks
* #803 - after cleaning, some new worldspaces from DLCs may not load their temporary records correctly
* #813 - Unknown field in Script Fragments decoded by Creation Kit error log
* #823 - FO3: Anchorage.esm & PointLookout.esm need Mark Modified applied during QAC
* #848 - Records with hardcoded FormIDs show as new records instead of overrides/injected
* #853 - FNV - cleaning dead money master erases map geometry
* #855 - After cleaning dlcnukaworld.esm, items in Nuka-Town market vanish
* #860 - tooltip always disappears after a second
* #863 - FO4: DefaultObject forms (DFOB) should override via EditorID
* #871 - Updates for Static Collections [FO4]
* #875 - TES4Edit 4.0.3 not able to copy Magic Effect Records
* #886 - Crash by confirming add of *no* master
* #880 - Minor problem with double clicking during module selection
* #894 - [Skyrim] Several RACE subrecords are not marked as required
* #909 - xEdit should double apostrophes in generated LOOT masterlist entry names
* #912 - TES4Edit crashes when trying to load Nehrim.esm
* #914 - RNAM subrecord of INFO needs to be treated as case sensitive
* #916 - DR displayed incorrectly in Armor and Armor Addons for F3/NV
* #919 - For REFR, Linked Rooms Count needs to be updated whenever the Linked Rooms are changed
* #926 - [FO4] Load order is being ignored
* #946 - GetNewFormID only allows 0 argument when it needs IwbFile as the input
* #949 - [TES4] Oblivion.esm shows as edited when using VQSC mode
* #953 - Time passed wrong for long running scripts
* #959 - Quick Auto Clean should force-enable "Remove OFST Data"
* #964 - SLGM and FLOR refs are completely valid for pack data
* #965 - Game master automatically re-added after clean masters removes it (when no masters left)
* #972 - NPC_ 'Geared Up Weapons' should only show 1 byte
* #973 - GetIsID condition with Hazard argument is reported as an error
* #974 - xNVSE inline variable declarations comes up as error in error checking
* (reported on Discord) - .esl extensions don't always force loading as ESL correctly when the module is not ESL flagged
* (reported on Discord) - [TES4] EDID and ESCE incorrectly report "Expected 4 bytes but found 0" when running "Check for Errors" on MGEF
* (reported on Discord) - EnderalSE mode incorrectly performs exact instead of partial matching when loading .bsa for loaded modules
* (reported on Discord) - Long running operations like filters and scripts can't be aborted
* (reported on Discord) - 64 bit version does not handle extended FormID range in FO4 correctly
* (reported on Discord) - saving a file without changes could discard previously queued saves for that file, resulting in data loss
* (reported on Discord) - loading a masterless file alone can crash xEdit if it contains references to hardcoded records
* (found by developer) - Need to force InternalEdit for AfterSet handlers

## Minor changes

* #827 - Allow SSEEdit to Minimize during processing
* #901 - "Unhide all..." option in column context menu
* #902 - Option to ignore MHDT conflicts when using Very Quick Show Conflicts (use `-IgnoreWorldMHDT` parameter)

## Enderal Special Edition

Initial support for Enderal Special Edition has been added.

xEdit can be renamed to `EnderalSEEdit.exe` or started with `-enderalse` as parameter.

## QuickEdit

By starting xEdit with a `-quickedit:somefile.esp` parameter, only that file (and it's required masters) will be initially selected in the Module Selection Form.

It is possible to list multiple files, e.g. `-quickedit:dawnguard.esm dragonborn.esm`.

This parameter can be combined with `-autoload` (see below).

# What's new in xEdit 4.0.3?

## Bugfixes

* #649 - Right pane filter bug
* #654 - [FO4] Check for Errors: reports error when a region / object list has SCOL entries
* #659 - When comparing records, right-clicking to Expand All produces a contextual menu that hangs the Expand All functionality
* #669 - CELL at 0,0 may be spuriously added to worldspaces during cleaning.
* #670 - [FO4] Damage magic effects mislabeled subrecord
* #674 - Invalid ITMs may be reported in rare cases when form versions differ
* #676 - Ghosted ESPs and Modgroups
* #678 - AccessViolation while generating conflict status in rare cases
* #691 - [FO4/FO76] Copying CELL data into a file can cause landscape collision to be re-enabled when it shouldn't
* #694 - scheduled save from save failure not removed on subsequent successes
* #695 - Typo in Weap>DNAM>Animation Type: Balistic -> Ballistic
* #682 - The path bar covers the forward and back buttons if the window is too small
* #696 - Double Listing of "Decrease Equip Time" in Weapon Mod Effect
* #697 - Cannot apply scripts using Classes, SysUtils, StrUtils or Windows units
* #708 - "Clean masters" function doesn't remove all masters at first use
* #718 - access violation when holding delete
* #720 - wrong order for FNAM and LNAM in MUST
* #721 - The MTNM field in RACE record is written with unnecessary terminating 0 byte
* #729 - LODGen can fail with references that have NULL or unresolvable Base FormIDs
* #732 - New CK leaves Base record listed for deleted REFRs, should not be marked as error
* #733 - changing the form id of an overridden record doesn't update the link between original and override until restart
* #734 - right side window's record overrides don't focus on currently selected mod
* #737 - Ambiguity in Skyrim's QUST definition
* #747 - Ambiguity in Skyrim's PACK definition
* #748 - Changing ANAM in Skyrim's PACK does not update the CNAM prompt
* #750 - form id override's id changes while the original fails in case id number's changed to an existing id
* (reported on Discord) - cleaning Dragonborn.esm can make Boars non-aggressive
* (reported on Discord) - crash in NAVM when triangle edge is flagged as edge link, but the number stored in the edge field can't look up a valid external NAVM via the Edge Links table
* (reported on Discord) - VeryQuickShowConflicts may very rarely not show certain conflicts
* (reported on Discord) - Hardcoded (FormID < 800) records are not handled correctly in modules that don't have the game master as a master
* (reported on Discord) - adding a new module after having performed a "Compare To" puts the new module at the wrong load order
* (reported on Discord) - error when copying nif blocks with skinning
* (reported on Discord) - double click on integer and float elements does not show in-place editor if they are inside a union
* (reported on Discord) - in very rare cases, a change might not result in the file being marked as having unsaved changes
* (reported on Discord) - changing the FormID of a record might not always update the FormID of the "Children of" group for that record
* (reported on Discord) - Module selection misbehaves for modules with missing masters
* (reported on Discord) - [TES5/SSE] BOOKs teaching SPELs should not allow NULL
* (found by developer) - TdfElement.LoadFromResource does not report if the resource can't be found
* (found by developer) - Quick [Auto] Clean allows selecting the game master (which makes no sense)
* (found by developer) - [FO4] incorrect subrecord order in CELL
* (found by developer) - injected records are not showing up in drop down of FormID in-place editor
* (found by developer) - orphaned "Children of" groups can cause Asserts when trying to display them in the nav tree view

## Minor changes

* #637 - [FO4/FO76] TTEB - Unknown in RACE record is "Blend Operation"
* #679 - [FO4/FO76] VISI and PCMB subrecords decoding
* #722 - suffix removal during formid copying
* #731 - [FO4] "Unknown 11" in the "Data-Flags" subrecord of CELL records is "Hidden from Interior Cell List"
* [FO3/FNV] Flag 0 in BOOK means "Scroll"
* [FO3/FNV] make "RuntimeScriptProfiler xSE Extension Log" available
* Report error records in PrepareSave with full path instead of just their name
* Show tooltip hint for View column headers
* Show indices for unsorted SubRecord Arrays
* [TES5/SSE] added ENCH to Knowable Forms
* Allow assigning to deleted records
* Experts can activate an option which enables an extended FormID space (`001`-`FFF` instead of `800`-`FFF`) when compacting for ESL
* Check for Errors now reports invalid ObjectID in light modules and HITMEs

## Shortened Parameters

Some parameters can be specified in a shortened way now:
* `-quickshowconflicts` as `-qsc`
* `-veryquickshowconflicts` as `-vqsc`
* `-autogamelink` as `-agl`
* `-quickclean` as `-qc`
* `-quickautoclean` as `-qac`

## Changes to QuickAutoClean

As a fix for a problem in Dawnguard.esm (see details below in previous version) QAC was marking all records in a to be cleaned file as modified, which made xEdit assemble these records from parsed data instead of just writing out the bytes that were read when the file was loaded.

This resulted in problems when cleaning Dragonborn.esm (and possibly other files).

xEdit is now only marking all records as modified in `Dawnguard.esm`

This behavior can be controlled with 2 parameters:
* `-NoAutoMarkModified` prevents mark modified from being applied to `Dawnguard.esm` (resulting in the Soul Cairn error described below)
* `-ForceMarkModified` always applies mark modified to the cleaned file (if there was anything to clean)

# What's new in xEdit 4.0.2?

## Ko-Fi

A number of users asked for a way to support xEdit development without using Patreon and/or PayPal.

It is now possible to support xEdit development with both one time and monthly donations via Ko-Fi, charged directly to a credit card using stripe.com (or via PayPal) in AU$.

The Ko-Fi Page is linked via the Ko-Fi button in the top right corner of the main form.

## GamerPoets Videos

A new "Videos" button has been added in the top right corner of the main form.

This will open a YouTube playlist with xEdit specific videos by GamerPoets.

## Bugfixes

* #634 - [FO4] Unknown Perk Entrypoint 157
* #636 - Adding a script fragment to a Quest's VMAD record doesn't update the fragmentCount field
* (reported on Discord) - xEdit remembers (unwantedly) if the main form was minimized when it was last closes and restores that state
* (reported on Discord) - When the same file is saved twice within the same second, it results in an error while renaming .save files on shutdown
* (reported on Discord) - [FNV] Unused at the end of BMDT is wrongly defined as variable size (should always be 3 bytes)
* (reported on Discord) - Collapsing of record storage (used when adding/removing/sorting masters) can under certain circumstances result in an assert while trying to save the file later
* (reported on Discord) - "Deep Copy as Override" does not check records in child groups when looking for masters that need to be added to the target
* (reported on Discord) - When using `Insert` key in the View, it is not possible to use Ctrl to flip the "Focus newly added elements in View" option
* (reported on Discord) - [SSE] DATA in WATR is Unused
* (reported on Discord) - Without theme, the icons in the top right corner have a black background (thanks shad0wshayd3 for the fix)
* (found by developer) - Saving `.esm` or `.esl` files without ESM flag for SSE stripped ONAM instead of writing it as required (the game treats files with these extension always as having ESM)
* (found by developer) - `AddMasters()` can be called with names that are not valid module files
* (found by developer) - The navigation treeview unnecessarily checks nodes of them main game masters for changes
* (found by developer) - [TES5/SSE] Words of Power in SHOU should not be alignable
* (found by developer) - [FO3/FNV] Some strings that are translatable are not flagged as such
* (found by developer) - [FO3/FNV] Sort FLST should be disabled by default
* (found by developer) - Duplicate "Children of" GRUPs should report a non-fatal error instead of asserting

## Collapsed Conditions

Collapsed Conditions now display the condition in an easily readable compact 1 line format.

Conditions are now collapsed by default. An option has been added to control this.

## Collapse Arrays with Benign Conflict Priority by Default

A new Option "Collapse Arrays with Benign Conflict Priority by Default" has been added (defaults to true).

When this option is active, Arrays with a Conflict Priority of Benign will be initially collapsed.

## Manual Cleaning functions are deprecated

Manual Cleaning functions ('Apply Filter for Cleaning', 'Undelete and Disable References', and 'Remove "Identical to Master" records' are considered obsolete with the introduction of 'Quick Auto Clean' mode and will now only show a message explaining this.

More information about Quick Auto Clean can be found in this What's New document (in multiple places below, use the search function).

## [Very] Quick Show Conflicts, Quick [Auto] Clean, and Auto Game Link Sub Modes

These sub modes of Edit mode can now be accessed using the name of the exe in addition to use of parameters.

To use these modes, you can rename the as e.g.:

* Very Quick Show Conflicts: `FO3EditVeryQuickShowConflicts.exe` or `TES4EditVQSC.exe`
* Quick Show Conflicts: `SSEEditQuickShowConflicts.exe` or `TES5EditQSC.exe`
* Quick Auto Clean: `FNVEditQuickAutoClean.exe` or `FO4EditQAC.exe`
* Quick Clean: `TES4EditQuickClean.exe` or `SSEEditQC.exe`
* Auto Game Link: `FO4EditAutoGameLink.exe` or `FO4EditAGL.exe`

These sub modes will now show in the Window Caption of the Main Window, to make it easy to see that xEdit has been started in one of these modes.

## Auto Load for Quick [Auto] Clean

The `-autoload` parameter can be used together with `-quickautoclean` or `-quickclean` parameters.

It is then necessary to specify the module that should be cleaned on the command line.

e.g.: `SSEEdit.exe -quickautoclean -autoload update.esm`

## Auto Exit

The new `-autoexit` parameter can be used together with a number of different modes (e.g. Quick [Auto] Clean, LODGen, Script) to have xEdit automatically close after the operation is finished.

## Enderal

Initial support for Enderal has been added.

xEdit can be renamed to `EnderalEdit.exe` or started with `-enderal` as parameter.

A known problem currently is that if Enderal was installed in one location and then later moved to a different location with Steam, Steam does not update the registry with the new installation path and xEdit will be unable to find Enderal's Data path.

## Fallout 76

Definitions have been updated to account for increased form version in 1.0.4 and 1.0.5 patches.

## Sorting of INFO records

Problems with INFO sorting have been fixed and INFO sorting is automatically enabled by default for all games where it applies. (There should normally never be a need to turn it off, and turning it off can result in files being written that will not result in the correct INFO order when read by the game engine or CK.)

Background Info: INFO records resolve their PNAM (previous INFO) reference at the moment they are loaded, for this to work correctly the referenced INFO record must have been loaded before. To achieve this, INFO records need to be sorted according to their PNAM before being written to file.

The Sort INFO option has been split into "Sort INFO" (default to True) and "Fill missing PNAM" (default to False, to preserve the previous behavior were Sort INFO was turned off by default).

The navigation treeview now by default shows the INFO children of DIAL records in the order derived from their PNAM values (the same order that they are also displayed in CK and the order in which they are processed by the game) instead of sorted by FormID. This can be changed using the context menu on the FormID column header of the navigations treeview.

New parameters have been added to control these two options (overriding whatever has been set in the options when used): `-SortINFO`, `-NoSortINFO`, `-FillPNAM`, and `-NoFillPNAM`.

## ONAMUpdate Mode

ONAM is the signature of a subrecord in the file header that's used to list all overridden records in temporary CELL children groups in the file. It is required for ESM flagged files to allow support for loading temporary records on-demand by the game engine. xEdit already automatically correctly writes ONAM for ESM flagged files.

ONAMUpdate mode can be used to have xEdit fully automatically create ONAM subrecords also for all non ESM flagged files. The purpose is to support a new option in SSE Engine Fixes to make the game load all files as if they were masters. Further information about this can be found in SSE Engine Fixes.

There is no reason to use ONAMUpdate mode if you aren't going to use that function in SSE Engine Fixes.

To run xEdit in ONAMUpdate mode, you can either rename it to `SSEONAMUpdate.exe` or start it with the `-ONAMUpdate` parameter.

A new Option "Always save ONAM" has been added (defaults to true). When this Option is active, xEdit will write ONAM when saving not ESM flagged files. (Without the Option, saving a non-ESM flagged file will strip out ONAM.)

When running ONAMUpdate mode, this option will be turned on and is saved in the settings file.

The option can be forced on using the `-AlwaysSaveONAM` parameter.

## .bsa/.ba2 Handling

xEdit specific code for `.bsa`/`.ba2` has been completely replaced with the code from `BSArch`.

This change adds support for TES3 `.bsa` archives as well as support for additional texture formats for FO4 and FO76 texture `.ba2` archives.

It also fixes some issues where certain `.bsa` files (e.g. extra voices when language in Steam has been set to Polish for TES5) could result in an endless loop while starting xEdit.

## Expert Options

Some Options have been moved to a new Experts tab which is only visible if you Know What You Are Doing.

## Shrinking SpeedButtons

On the "UI Settings" tab, a new "Shrink SpeedButtons in the top right corner of the main form" Option has been added. The option is also available in the context menu of the buttons. (Thanks to shad0wshayd3 for improving the implementation.)

Selecting this option will remove the captions from the Help / Videos / NexusMods / GitHub / Discord / Patreon / Ko-Fi / PayPal buttons.

# What's new in xEdit 4.0.1?

## Bugfixes

* #618 - 3.3 and 4.0.0 fail to update records when changing form IDs (breaks auto-renumbering, merging)
* #619 - Assertion failure when running REPLACE MODEL FILE NAME script
* (reported on Discord) - attempted reporting of encoding error might result in endless loop and crash
* (reported on Discord) - back/forward mouse buttons do not work in 64bit
* (reported on Discord) - Legend Form can show up with 0 size under some conditions
* (reported on Discord) - [FNV] TCFU in INFO should be called "Follow Up"
* (reported on Discord) - [TES5/SSE] "PlayerKnows" condition does not accept WOOP parameters
* (reported on Discord) - broken `.bsa`/`.ba2` crashes the loading instead of just giving an error message
* (reported on Discord) - Remove ITM should not apply to injected records
* (reported on Discord) - "Dialog Topic" and "Worldspace" Groups can be very slow to expand
* (reported on Discord) - Script access to TSearchRec is broken in 64bit
* (found by developer) - the View tab is initially visible without a record having been selected in the navigation treeview
* (found by developer) - main records do not correctly cache that they have already searched for a child group
* (found by developer) - if the focused navigation treeview node is moved outside the current visible nodes, it is not scrolled into view automatically
* (found by developer) - certain scripts with `for` loops or `case` statements might fail with `Integer required` error in 64 bit

## PayPal Button

By popular demand, a PayPal button has been added for people that prefer to make a one-off donation instead of pledging on Patreon.

## NexusMods and GitHub buttons

When a new update is available, the caption of the NexusMods and GitHub buttons will now be bold and underlined.

# What's new in xEdit 4.0.0?

## What's New

A "What's New" document has been created and is embedded inside the exe file.

It is automatically shown on program start. By checking the "Don't show until changed" checkbox, it is no longer shown on future starts until the What's New document has changed (because xEdit was updated).

### Table of Contents

The TOC button in the top left corner of the What's New Form (also when docked in the What's New Tab) can be used to show or hide a Table of Contents.

`Double Click` or `Enter` in the TOC will scroll the selected header into view.

Width of the TOC is adjustable with a splitter.

State (visible or not) and width of the TOC is saved and restored when the Form shows again.

### Search

A search edit has been added to the What's New Viewer.

`ALT + S` or `CTRL + F` focus the search edit.

`F3` when the main text is focused keeps searching from the current cursor position.

`Enter` when the search edit is focused keeps searching from the current position if the search text has remained unchanged, or starts for the start if the search text has changed.

### Zoom

A zoom trackbar has been added to the What's New Viewer.

Zoom can be controlled with `CTRL + 0, +, or -`.

## UI Themes

xEdit now supports a number of build in UI Themes. They can be activated either through the "Theme" sub menu in the system menu (icon on the top left corner) of the main window, or via the UI Theme tab in the Options.

The UI Theme tab in the Options provides a preview of the selected theme.

In both the Theme menu and the UI Theme tab, the themes are separated into Light (darker text on lighter background) and Dark (lighter text on darker background) themes.

Themes require desktop composition to be enabled. The option to select themes is hidden if the system requirements are not met.

## Theme awareness for conflict colour

xEdit is now aware of the current colour scheme (be it the standard windows colours or from an explicitly selected Theme) as Light (darker text on lighter background) and Dark (lighter text on darker background) and will automatically use modified (lighter/darker) text and background colours based on the colours specified in the Options for signaling conflict status.

## Legend for conflict colours

At the top right corner of the View tab is now a Legend button which toggles the visibility of a Legend tool window which shows all possible combinations of Conflict This (text colour) and Conflict All (background colour).

While the Legend form is open, when changing the focused cell in the View treeview, the matching cell (Conflict This/Conflict All) in the Legend window is focused.

## High-DPI aware

xEdit is now flagged as High-DPI aware and the UI should generally scale correctly when the scale factor is set to > 100% in the windows settings. A known limitation is that window caption bars and some other elements are not scaling correctly when custom themes are used.

## "Hamburger" Menu

A "Hamburger Menu" button has been added to the top left corner of the main window. This button opens a menu with (currently) the following entries:

* Localization
* GameLink (if present)
* Save
* Options

More menu items that are unnecessarily (= not depending on context) in different context menus may get moved to this menu in the future.

## ESL support

xEdit now fully supports the ESL flag in the file header (as well as the .esl extension which implicitly always sets the ESL flag).

ESL flagged modules will be loaded into a "light" slot and will have their FormIDs mapped into the FExxx space. Exactly like the game engine. This means it is now possible to have up to 253 "full" modules (00 to FD) and 4096 "light" modules (FE000 to FEFFF) loaded at the same time.

The ESL flag does not affect load order (light modules can load before full modules, the first digits of the FormID are NOT a reliable way to determine load order anymore).

xEdit will prevent files from being saved with set ESL flag if they are not compatible (contain new records with an ObjectID, that's the last digits in the FormID, > $FFF) and will warn on loading incorrectly ESL flagged modules.

ESL support can be controlled with two parameters:
`-IgnoreESL` will load all modules into full slots, ignoring the ESL flag and the .esl extension
`-PseudoESL` will load all ESL compatible modules into light slots, even without the ESL flag and the .esl extension. This works even for games that do not have ESL support in the game engine.

## Fallout 76 support

Fallout 76 mode can be enabled by renaming the exe to `FO76Edit.exe` or starting it with `-fo76` as parameter.

All records have working definitions. Reference building is supported and it is possible to fully load SeventySix.esm with fully build references without errors.

Fallout 76 support is generally ready to the point that anyone should be able to use it to look at SeventySix.esm without much of a chance for error messages or crashes.

But significant amount of work remains to further refine the record definitions and identify the many new "Unknown" values that have been added.

## Referenced By Caching

Referenced By information is now being cached after being build. The cache files only need to be rebuild if the CRC of the module or application changes.

Refs are only saved to cache if reaching a threshold of more than 500 records in the file or ref building is taking more than 2 seconds.

The message log shows if referenced information is build or loaded, and if build, if it has been saved.

As Referenced By information is now always automatically build for the {game}.esm file as well, the first start after an update can take a few minutes, but all further starts will be able to read in the cached information in seconds.

The cache files have the extension .refcache and are stored by default in "Data\{game} Cache\". The actual used cache path is shown in the messages log.

The cache system can be controlled with these parameters:
`-DontCache` = completely disables ref caching
`-DontCacheLoad` = don't load cache files if present, but save if possible
`-DontCacheSave` = don't save cache files after building refs
`-C:{path}` = path to use for cache files

## Multi-threaded building and loading of Referenced By information

The process of building or loading Referenced By information during start is now performed in multiple threads and will scale well with the number of CPU cores available. This can significantly speed up startup time.

## Application and module CRC32 information

The CRC32 of the application file is shown at the top of the messages log
The CRC32 of loaded modules is shown during the loading and in the navigation treeview.

## Improved language and codepage support

Module files for the supported games store their strings generally ANSI (one byte per character) strings. This requires that the correct codepage (mapping between characters and their byte values) is used. Previous versions of xEdit had very limited support for accessing module files that didn't use the same ANSI codepage as the system ANSI codepage of the local system.

xEdit no longer simply uses the system ANSI codepage, but instead uses specific encodings for certain classes of strings.

These changes allow explicit control of all used codepages, and make xEdit's behavior independent from the ANSI system codepage of the local OS.

### String classes

There are different classes of strings in regards to codepage:

* General strings - These are values like file names, developer comments, internal names that are never visible to the player.
* VMAD properties of type string or array of string - These only exist in Skyrim and later. They are strings stored in the module file, but in a distinctly different way then other strings.
* Localized strings - These are strings stored in external `.strings` files when a module is localized.
* Translatable strings - These are strings stored in the module file that a player of the game might get to see. For Oblivion, Fallout 3, and Fallout New Vegas, these are string fields explicitly marked as such in the xEdit record definitions. For Skyrim and newer, this also includes any localizable string (strings that will be stored in the external `.strings` files when a module is localized) if the module is not actually localized.

General strings now always explicitly use codepage 1252 (ANSI - Latin I). This can be overridden using `-cp-general:<codepage>` where `<codepage>` is either `utf8` or a codepage number. It should normally never be necessary to override this.

VMAD properties are always explicitly stored as UTF8. There is no way to override this. All supported games always expect these strings to be UTF8 and any other codepage would result in errors.

Localized strings are accessed based on the language name that's part of the filename of the `.strings` files.

### Languages

For Skyrim (not SE) and older, the following language names are recognized:

* arabic - 1256
* chinese - UTF8
* czech - 1250
* danish - 1252
* english - 1252
* finnish - 1252
* french - 1252
* german - 1252
* greek - 1253
* hungarian - 1250
* italian - 1252
* japanese - UTF8
* norwegian - 1252
* polish - 1250
* portuguese - 1252
* russian - 1251
* spanish - 1252
* swedish - 1252
* turkish - 1254

For SSE, the following language names are recognized:

* english - 1252

For Fallout 4 and Fallout 76, the following language names are recognized:

* en - 1252

### Defining codepage for language in settings file

It is possible to set the codepage used for a language (new or overriding a default from the list above) by modifying the settings file (shown as "Using settings file:" in the messages log on start).

There is currently no UI support for this, but the settings file can be opened in a text editor and a `[cpoverride]` section can be added or modified like this:

```
[cpoverride]
english=utf8
klingon=6666
```

The specified value must be `utf8` or a valid codepage (which `6666` isn't, that was just an example).

The specified codepage will affect any place where a codepage is derived from language.

### Default language

xEdit used to always default to "English" ("En" for Fallout 4) as language if not explicitly specified on the command line using `-l:<language>`. While it is still possible to use that switch to override the language selection, xEdit will now attempt to get the correct language from the `<game>.ini` file, from the iLanguage key for Oblivion, and the sLanguage key for any later games.

### Localized strings

xEdit will automatically use the correct codepage for localized strings, even when the language is switched at runtime using the localization context menu.

The fallback for localized strings in unknown languages is always UTF8. (SSE, FO4, and FO76 always use UTF8 for anything except english.)

The codepage for these files can be overridden byte creating a text file with the same name as the `.strings` file, but the extension `.cpoverride` instead. e.g. `Skyrim_English.cpoverride`. The file should contain a single line with the desired codepage.

For localized strings, while this language setting affects the initial choice of which `.strings` files are being used for localized modules, this can be changed at runtime using the localization context menu.

### Translatable strings

Translatable string use the same codepage as localized strings, but based on the language defined at program start (either from the `<game>.ini` or explicitly using `-l:<language>`) For games before Skyrim, the same list of language names and codepages as listed above applies. Changing the language through the localization context menu after xEdit has started will *not* change the codepage being used for translatable (but not localized) strings.

The codepage used for translatable strings can be globally overridden (has priority over the language selection) using the `-cp:<codepage>` or `-cp-trans:<codepage>` command line parameter where `<codepage>` is either `utf8` or a codepage number. `-cp` is supported for backward compatibility, `-cp-trans` is preferred.

The codepage can further be overridden on a per module basis by creating a `.cpoverride` file with the same name as the module, like described above for `.strings` files. e.g. `Dragonborn.cpoverride`.

Alternatively, the codepage for translatable strings can now be overridden by placing the text `<cp:xxxx>` somewhere in the description (in the file header) of the module. `xxxx` can be `utf8` or any valid codepage number, e.g. `1252`. codepages with less than 4 digits must use leading 0s, e.g. `<cp:0930>`.

### Log entries

The following entries near the top of the message log provide information about the used language and codepages:
```
Using language: russian
Using general string encoding: 1252  (ANSI - Latin I)
Using translatable string encoding: 1251  (ANSI - Cyrillic)
Using VMAD string encoding: 65001 (UTF-8)
```

When `.strings` files are loaded, the used encoding is shown in the log:
```
[00:00] Background Loader: [Skyrim_russian.STRINGS] Using encoding: 1251  (ANSI - Cyrillic)
```

When a `.cpoverride` is in effect, it's specifically noted:
```
[Dragonborn_English.STRINGS] Using encoding (from override): 65001 (UTF-8)
```

When a module has a `.cpoverride` applied to it, it is also recorded in the log:
```
[00:04] Background Loader: [Dragonborn.esm] File loaded (CRC32:A9F83BFF)
[00:04] Background Loader: [Dragonborn.esm] Using encoding (from override): 65001 (UTF-8)
[00:04] Background Loader: [Dragonborn.esm] Start processing
```

When a module has `<cp:XXXX>`specified in its description, it is also recorded in the log:
```
[00:12] Background Loader: [CpOverrideTest.esp] Using encoding (from File Header Description): 65001 (UTF-8)
```

## Load order handling

The load order handling has been rewritten completely from scratch and should now exactly mirror the behavior of the game engine for all supported games.

Specifically, for TES4, FO3, and FNV load order is derived from file modify times.
For TES5/SSE and FO4 from the order in `plugins.txt`.
For TES5 (which does not contain inactive modules in its plugins.txt) the load order for inactive modules is supplemented from `loadorder.txt`.

For SSE and FO4, files with the `.esm` and `.esl` extensions are always treated as having the ESM flag set, even if it is missing in the file.

The load order is:
1. `{game}.esm`
2. `Update.esm` - SSE
3. Official DLC in hardcoded order - SSE and FO4
4. `{game}_VR.esm` - SkyrimVR and Fallout 4 VR
5. Creation Club files in hardcoded order - SSE and FO4
6. ESM flagged files
7. non-ESM flagged files

If during loading of modules in this order a module is being loaded for which one or more required master module is not already loaded, then the required module is loaded first. This allows non-ESM flagged files to be pulled forward into the ESM block.

## New Module selection dialogs

The selection dialogs for modules (used for selecting active modules at start and target modules during adding masters, "copy as ... into" and similar operations) has been completely rewritten.

It is now using a treeview which allows you to see the required masters.

There are columns for File Order (giving the exact reason for the position in the order), ESM flag, ESL flag (for SSE and FO4), Load Order (for active modules) and FormID Prefix.

The visible modules can be filtered using an edit above the treeview.

Modules with missing masters are shown with ~~strike-through~~ and can't be checked.

For selecting modules to be loaded, checked modules will implicitly check all required masters (shown with [.] instead of [X]).

You are able to save and load named presets of checked modules.

Double Click or Ctrl+Enter will check only the selected module and automatically close the dialog with OK.

When used for "Copy as ... into", template entries allow you to specify the desired extension and initial ESM/ESL flag values for a new file.

When used for "Copy as ... into", the previous selection is remembered.

## Optional 'Selection Forms require holding CTRL for double click'

A new option 'Selection Forms require holding CTRL for double click' has been added. Defaults to false.

With this option active, CTRL must be held down for Double Click to be accepted in the Module, Mod Group, and (old style) file selection forms.

## Fully implemented .ghost support

.ghost files are treated everywhere (except for actual file access) as if they didn't have the .ghost extension.

If a normal file and a .ghost file exist, the .ghost file is ignored.

Except in the save dialog, the UI does not show the .ghost extension.

## Completely reworked ModGroups support

ModGroups is a feature that has been in xEdit for a long time, but has gotten very little attention in the past.

This version totally overhauls the ModGroups support, adding many new features as well as providing complete UI integration for creating, editing and managing ModGroups.

A ModGroup is a way to tell xEdit that certain (non-winning) overrides of a record can be hidden (because the still visible versions account for all the changes already). By hiding away these versions they no longer participate in conflict detection which can be used to prevent false positives from showing up.

A ModGroup can never hide the winning override or the original master record.

A setup where all real conflicts have been resolved by patches and all false positives hidden by ModGroups will show an empty navigation treeview after applying a "Filter to show conflicts". With this as the starting point, adding one new mod to an existing setup with 100's of mods will result in only the conflicts caused by the addition of that new mod to show up when running "Filter to show conflicts". This makes it very easy then to adjust the load order, created targeted patches to resolve real conflicts, and finally again create new ModGroups to hide away any false positives.

### New ModGroup Selection dialog

When the background loader is complete, a new ModGroup Selection dialog is shown. This dialog is very similar to the new Modules Selection dialog and has most of its features.

The dialog is based on a treeview, so you can directly expand the individual ModGroups to see their contents.

You can filter the treeview to more easily find a specific ModGroup.

A system for saving and loading presets is available.

### Enable/Disable and Reload ModGroups

The context menu on the View treeview has options to disable or enable ModGroups, as well as a function for reloading all ModGroups and show the ModGroup selection dialog again.

### Creating ModGroups

There are two ways to create ModGroups in the UI.

The first is by selecting 2 or more modules in the navigation treeview, and then using the "Create ModGroup..." function in the context menu, or pressing Ctrl+M with the navigation treeview focused. This will create a new ModGroup consisting of the previously selected modules and open it in the ModGroup Editor.

The second is when looking at the View tab with at least 3 records visible (master + 2 overrides). The context menu on the header of the view treeview has a "Create ModGroup..." function, which can also be called by pressing Ctrl+M while the View treeview is focused. This function will then show a Module Selection dialog listing all modules that contribute override records to the current View and where you can check the modules that should be part of this new ModGroup. After confirming the desired modules a new ModGroup will be created and the ModGroup Editor will be opened.

### ModGroup Editor

The ModGroup Editor shows the list of modules that are part of the ModGroup.

New modules can be added by pressing Insert.
Modules can be moved up or down by pressing Ctrl + Cursor Up / Cursor Down.
CRCs can be added to a module by pressing Shift+Insert when that module is selected, or just Insert if one of the existing CRCs if that module is selected.
A selected module or CRC can be deleted by pressing Delete.

If one or more CRCs has been added to a module, then the CRC of the currently loaded module must match one of these CRCs, otherwise the module is treated as if it wasn't present.

Each module has a number of flags:
* Optional - All modules NOT flagged as optional must be present for the ModGroup to be valid.
* Target - Override records in this module can be hidden.
* Source - A override record in this module will cause the overrides with the same FormID to be hidden from all modules flagged as Target and listed above this Source in this ModGroup.
* Forbidden - If this module is loaded, the ModGroup is invalid.
* Ignore LO - If not flagged, then the module must be loaded in the same order as listed in this ModGroup. There are two possible flagged values for this column:
    * Always - The load order of the module does not matter at all.
    * in Block - all consecutive modules with this flag form a Block. Any module above the block must be loaded before any module in the block. Any module after the block must be loaded after any module in the block. The modules inside the block can load in any order.

The flags can be toggled by focusing them and pressing space, or by clicking on them with the mouse.

Before a ModGroup can be saved, it must be given a name. There are two functions to make this easier:
* Pressing Ctrl+N while having a module selected will set the name of the ModGroup to the name of the module (minus extension).
* Ctrl+C can be used on any listed module to copy its name to the clipboard which can then be pasted into the Name edit.

After confirming the ModGroup Editor with OK, a Module Selection will be shown with all modules that are part of the ModGroup to select in which .modgroups file this ModGroup should be saved.

After saving a ModGroup the "Reload ModGroups" function will be automatically triggered and the newly added ModGroup has automatically been checked.

### .modgroups files

.modgroups files are files with the same name as a module, but the extension .modgroups.

These are text files that contain one or more ModGroup entries.

The exact format is described in the online help.

Only .modgroups files that have the same name as a module that is present will be loaded.

ModGroups from .modgroups files that do not belong to a currently loaded module will not show errors if they are invalid.

### Editing ModGroups

As long as at least one ModGroup exists, a "Edit ModGroup..." function is shown in the context menu of the navigation treeview.

It first shows a ModGroup Selection dialog, then loads the selected ModGroup into the same ModGroup Editor as is used for creating new ModGroups.

### Deleting ModGroups

As long as at least one ModGroup exists, a "Delete ModGroups..." function is shown in the context menu of the navigation treeview.

The ModGroup Selection that is then shown allows selecting one or more ModGroups for deletion.

### Updating CRCs

As long as at least one ModGroup exists, an "Update CRC in ModGroups..." function is shown in the context menu of the navigation treeview.

This function first shows a Module Selection with all modules that are part of ModGroups with either no CRC or missing the current CRC.

After that a ModGroup Selection is shown with all ModGroups that are missing the current CRC of one or more of the previously selected modules.

After choosing which ModGroups to update, the missing CRCs will be added to all checked ModGroups.

## Compare Selected

The Compare Selected context menu entry now shows the number of currently selected records as `Compare Selected (x)`.

## Auto "Compare Selected"

A new option 'Auto "Compare Selected" when multi-selecting less than [x] records' has been added. Defaults to 5. Can be disabled by setting to a value smaller than 2.

When multi-selecting less than the specified number of records in the navigation treeview, the "Compare Selected" function is automatically triggered, showing the selected records side by side in the view tab.

When more records than the specified limit are selected, "Compare Selected" can still be triggered via the context menu on the navigation treeview, like before.

## Rewritten "copy [multiple] to selected records"

The "Copy to selected records" function (available in the context menu of the view treeview) has been rewritten.

It can now only be used when in "Compare Selected" mode. In return, it now behaves exactly the same as dragging the value from the focused cell to the other cells in the same row in the view treeview. This solves all previous problems with the function.

A new "Copy multiple to selected records" functions has been added, it allows performing "Copy to selected records" for a selection from all top level entries in the current view to be performed in one operation.

## Resetting settings on start

xEdit can be started with `-resetsettings` to have it automatically reset all settings.

Holding Shift+Ctrl+Alt when starting xEdit triggers a dialog asking if all settings should be reset.

In either case, the existing settings file is being backed up and all settings are reset to their default values.

## Allow direct saving

New command line parameters have been added that allow directly saving over an existing file (instead of saving in a temporary file and waiting until xEdit is closed to rename the file) by preventing the use of memory mapped files.

`-AllowDirectSaves` will load all non-official (official = game master, official dlcs, CCs) modules without using memory mapped files
`-AllowDirectSaves:a.esm,b.esl,c.esp` will load only the listed modules without using memory mapped files. The list may include official modules.

## "Show Unsaved Hint" replaces previous "Auto Save" option

When "Show Unsaved Hint" is checked in the Options (on by default) then if there are any unsaved changes older than 10 minutes a balloon hint is being shown under the Hamburger Menu, listing the unsaved files and how long they have been unsaved.

Clicking the hint will show the usual save selection dialog.

Clicking the [X] in the hint or ignoring it for 15 seconds until it disappears on its own will snooze it for 10 minutes.

## Reset Modified flag for elements on Save

A "Reset Modified (Bold) on Save" Option has been added (defaults to true).

With this option active, saving will reset the modified flag for elements (which caused them to show in Bold).

## Editing in view treeview

Double Click in the view treeview now activates the in-place editor for Integer (includes FormID), Float, and Flag fields, and opens the editor form for everything else.

Showing the in-place editor for fields with large drop down lists of potential values (especially FormIDs) has been hugely (multiple orders of magnitude) sped up.

## Element Editor Form

The Element Editor Form (opened by Double Click in the View treeview on string fields) now accepts Enter to insert line breaks and supports Ctrl+F to search in the text.

## Apply filter

A huge speed up in applying certain filters has been achieved.

"Apply Filter to show Conflict Losers" has been renamed to "Apply Filter to show Conflicts" and changed from showing [ctConflictLoses] to showing [ctIdenticalToMasterWinsConflict, ctConflictWins, ctConflictLoses].

The 3 "Apply Filter..." menu items functions have been extended with 3 "Apply Filter... (selected files only)" functions. These behave the same as the original functions, except that only selected files are added to the treeview before the filter is being applied. This will not change the filter outcome for the nodes that have been added to the treeview, and will simply prevent nodes from files that weren't included in the selection from showing up in the result. This can dramatically speed up the filter process. e.g. when applying a filter for cleaning, it's not necessary to apply that filter to any file except the one that should be cleaned.

When a filter is applied, the navigation treeview is "fossilized" (always has been that way). This means that all nodes in the treeview, visible or not, have been created at the time the filter was applied, and the treeview will not react to structural changes (like adding new records to a file) while the filter remains applied. This was not well understood by most users before. To prevent confusion, a hint is now shown above the navigation treeview explaining this while a filter is active.

When "Apply filter for Cleaning" is executed, ModGroups, "Show Master and Leafs", and "Quick Show Conflict" mode are automatically disabled.

The "By BaseRecord" check list box will now only contain records that can actually be base records (= placed in a CELL by a reference record).

When a check list box is focused, +, -, and * keys can be used to trigger "Select All", "Select None", and "Invert Selection".

If a preset has been selected in the Filter Options dialog, and the options have been changed after loading the preset, a confirmation dialog will now be shown to confirm if these changed options should be saved back into the preset.

## Reachable information

This function has been present in xEdit for a long time, but seems to have become non-functional.

It is now possible to build reachable information for all games supported by xEdit.

A record is considered "reachable" if a normal player, starting a fresh game with the current load order, and without using the console or other tricks, is able potentially to somehow interact with that record.

Once reachable information has been build, it is possible to filter for reachable/unreachable records using the usual "Apply Filter..." function.

Correct generation of reachable information requires a lot of fine tuning of the record definitions and is still a work in progress. It currently works probably best for SSE.

## Editing "Master Files" in "File Header"

Previous versions allowed to freely editing Master Files in the File Header. Because adding or removing MAST sub records directly will not renumber the FormID's stored inside the file, this would lead to behavior that is unexpected (and usually destructive in nature) for people that don't have a deep understanding of the internal workings for module files.

xEdit will now by default prevent any direct changes to Master Files. The correct way to add a master is to use the "Add Masters" function in the context menu of the navigation treeview. The correct way to remove a master is to make sure the file no longer contains any references to the master in question and use the "Clean Masters" function in the context menu.

To allow direct editing of the Master Files again, xEdit must now be started with `-AllowMasterFilesEdit` in addition to `-IKnowWhatImDoing`. Please only use that parameter when really required and when you actually do know what you are doing.

## Improvements to adding, sorting, and cleaning masters

"Add Masters..." now uses the new Module Selection form.

"Sort Masters" has been renamed to "Sort Masters (to match current load order)" to make its function more clear.

"Clean Masters" has been renamed to "Clean Masters (= Remove all unused Masters)" to make its function more clear.

All 3 functions should perform much faster and use much less memory. They will also no longer leave Elements that needed to be internally updated (but which don't have their visual value changed) visually marked as modified.

## Optional "Show File Header Flags"

A new "Show File Header Flags" option has been added.

When this is active, the ESM, ESL, and Localized flags are shown for file nodes in the navigation treeview.

## PlayerRef [PLYR:00000014] as visible record in {game}.exe

PlayerRef (FormID 00000014) is now a visible record in the {game}.exe module (instead of being treated as a special hardcoded value internally).

This makes it possible to track the Referenced By information for this record.

## Hardcoded.dat files updated

The `Hardcoded.dat` files have been updated to include more records and they are now embedded inside the exe.

It is possible to override the data contained in the exe by placing a `{GameName}.Hardcoded.Override.dat` beside the exe.

## Tips updated

The Tips shown at program start have been updated to take into account changes made to xEdit.

The Tips no longer require the external file EditTips.txt and are now embedded in the exe.

## Copy to Clipboard on navigation treeview

Ctrl+C on the navigation treeview will copy the contents of the first column of the selected nodes to the clipboard.
Ctrl+Alt+C will copy the following value of the 3rd column.

## [Very] Quick Show Conflicts

xEdit can be started with the following parameters:

`-quickshowconflicts` - after confirming modules to be loaded, automatically load all valid mod groups and "Apply Filter to show conflicts", where any row with exactly 2 columns is always only considered as override
`-veryquickshowconflicts` - same as above, but automatically loads the modules as specified in plugins.txt without showing the module selection dialog (except if CTRL is held when starting), the filter will never show the game master, and all records with less than 2 overrides are filtered without further checking conflict status

## Quick [Auto] Clean

xEdit can be started with the following parameters:

`-quickclean` - after selecting a single module, the module and required masters are loaded, a filter for cleaning is automatically applied for the selected module only, and "Undelete and Disable References" and "Remove "Identical to Master" records" are executed for the selected module.
`-quickautoclean` - same as above, but the "Filter, UDR, Remove ITM" sequence is repeated 3 times, automatically saving the file after each iteration, and finally "BOSS/LOOT Cleaning Report" is executed.

Quick Clean mode automatically turns off "Simple Records" (to ensure the largest number of possible ITMs are recognized) and sets "I Know What I'm Doing" mode (to prevent the edit warning).

A user reported that after cleaning Dawnguard.esm, parts of the soul cairn worldspace do no longer load in the game. This is an old issue that's already present in 3.2.1 and probably before.

To fix this issue, xEdit is now marking all groups and main records as modified before saving when using Quick [Auto] Clean. This forces these elements to be individually saved, instead of simply writing out the bytes from the original file.

This means that using Quick Clean will now produce a different CRC than using the old manual method (explicitly applying filter and explicitly performing UDR and remove ITM).

## Drag'n'Drop of whole record in view treeview

In the view treeview, it is now possible to copy the contents of the whole record by dragging the header (showing the file name) of one column onto another.

## Mouse shortcut for "Jump To" in the view treeview

`Ctrl + Click` on the view treeview header performs a "Jump To" on that record.

## Nav mesh improvements

For TES5/SSE and FO4, triangle edges with edge links are now considered equal if they resolve to the same triangle number in the same external nav mesh, even if the edge link table index stored in them is different. (Requires "Simple Records" to be turned off.) As the CK has the habit of shuffling around the order of the entries in the edge link table, even when there were no actual changes to the edge links, this will significantly increase then number of NAVM ITMs that xEdit can detect, greatly reducing the conflict surface of cleaned mods.

For TES5/SSE and FO4, comparison of vertices in triangles is now based on the vertex coordinates instead of the vertex number.

Record definitions have been improved and standardized for all games with nav meshes.

It is now possible to Ctrl+Click on Triangle numbers in NAVM (both internal triangle numbers as well as edge links in triangle edges) to jump directly to the triangle in question, just like with FormIDs.

## Program shutdown can be interrupted

When the dialog for saving changed files is shown when closing the program, closing that dialog by pressing the [X] in the top right corner, will now interrupt the closing of the program, instead of behaving like the OK button has been pressed.

When an error happens during saving on program shutdown, the closing of the program is interrupted instead of simply continuing.

## "Compare to..."

The "Compare to..." function now handles modules with HITMEs (FormIDs with a ModID HIgher Than Master Entries) better.

It will now remember the last folder (even across session).

## "Create delta patch using..."

A "delta patch" is a module containing only the records that have changed between two versions of another module.

It is, effectively, the reverse of "Merge into Master". If you have two versions of a module and produce a delta patch, then using the "Merge into Master" process of merging the delta patch into the first version of the module will result in the 2nd version of the module.

Creating a delta patch works similar to using "Compare to...". After loading the old version of a module normally, the "Create delta patch using..." function asks for a newer version of the same module and the name of the to be created delta patch.

It will then make a copy of the newer version into the data folder, using the specified name and .esu as extension (= Elder Scrolls Update, an extension that TES4Gecko introduced for delta patches).

This copied file will then be loaded using the same method as "Compare to...". Any record existing in the old version of the module and not in this new version will be copied and then flagged as deleted. Any record that is identical (using the same rules as ITM detection) between the two modules will be removed from the delta patch.

This leaves the delta patch with only the records that have changed between the two versions of the module.

It is recommended that the delta patch is saved and xEdit closed after creating it.

Like with "Compare to..." last folder will be remembered (even across session).

One of the most important uses of a delta patch is when a module that another module uses as master has been updated.

Suppose you have ModA and ModB, and a CompatPatchAB. ModA got updated and you want to figure out if CompatPatchAB must be updated.

Create a delta patch between the old and new version of ModA, then restart xEdit and load: ModA, DeltaPatchA, ModB, CompatPatchAB.

It is now easily possible to go through the records in DeltaPatchA (which contains only the records that have been changed in the updated version of ModA) and see side-by-side the old values in ModA, the new values in ModA, and the values in CompatPatchAB. Wherever a value has changed between ModA and DeltaPatchA, this value can be dragged over from DeltaPatchA to CompatPatchAB.

"Create delta patch using..." can also be used to turn an .esp replacer into a patch.esp (rename outside xEdit after creating it) which can be used on top of the original .esp.

This is especially useful in cases where for the same original .esp there are two or more .esp replacers with different functions that you normally can't use together. By changing the .esp replacers into patch.esps they can be used at the same time together with the original .esp. (May require the creation of another patch if there are conflicts between these different patches that need to be resolved.)

## .esu as fully supported module file extension

.esu is now supported as file extension for modules, equivalent to .esp

.esu is a file extension that the game engine doesn't recognize, which makes it suitable for files like delta patches that shouldn't normally be loaded into the game.

## Buttons to open Help, NexusMods, GitHub, Discord, or Patreon pages

Buttons have been added to the top right corner of the main window to open:

* Help - Online help for xEdit.
* NexusMods - The NexusMods page for xEdit, adjusted for whatever game mode xEdit is currently running as.
* GitHub - Where you can find the latest development version of xEdit, as well as report issues.
* Discord - The xEdit Discord server. Real-time chat with other xEdit users and developers. Everyone is welcome.
* Patreon - ElminsterAU's Patreon page for xEdit. Your support is absolutely essential to ensure ongoing future development of xEdit.

## Update check

### GitHub

xEdit will automatically perform a check for a newer version on GitHub

This can be turned of with the "Don't check for GitHub update" option.

If an update is available, a balloon hint will be shown under the GitHub button on start.

### NexusMods

xEdit will automatically perform a check for a newer version on NexusMods

This can be turned of with the "Don't check for NexusMods update" option.

If an update is available, a balloon hint will be shown under the NexusMods button on start.

If xEdit is an even minor version (e.g. 4.0.x, 4.2.x, ...) when it is started for the first time (after this change) then update checking on GitHub is initially disabled (but can be turned on in the Options).

## Patreon reminder balloon hint

A balloon hint is shown to highlight the Patreon button.

If the button is clicked or the hint closed with the [x] then it will not be shown again for a while.

The "I'm a patron or donor" option can be used to disable the hint if you have pledged on Patreon or directly donated on NexusMods to permanently disable the hint.

Please consider supporting xEdit development. Future updates as extensive as this one directly depend on the level of support from the modding community.

## Column width modes

The Column width modes (changeable via context menu on the view treeview) have been overhauled.

All Columns have a minimum width of half the standard width specified in Options.

Available options are now:
* Standard - All columns use the initial standard width specified in Options. Column width can be adjusted and will only reset when moving to a different record
* Fit All - The title column (first column) uses the standard width, the remaining space is equally distributed among all columns. The column size is automatically adjusted if the window is resized
* Fit Text - The width of the columns is automatically adjusted to fit all text currently visible on screen. The column widths are updated automatically when scrolling.
* Fit Smart - Combination of Fit Text and Fit All. The width of the columns is automatically adjusted to fit all text currently visible on screen. If the total width of all columns exceeds the client width of the treeview, then all columns except the title column (first column) are proportionally shrunk so that all columns fit inside the client width of the treeview. The column widths are updated automatically when scrolling.

## Hide no conflict and empty rows

The "Hide no conflict and empty rows" option can be enabled/disabled using the context menu of the view treeview.

When active:
* If more than one record is being displayed, all rows with a Conflict All status of Benign Conflict or lower are hidden.
* If only a single record is being displayed (which would hide all rows), empty rows are being hidden instead.
* If Compare Selected is active, all rows with a Conflict All status of Multiple but no conflict or lower are hidden.

## Option to delay updating view when scrolling through navigation treeview

A new option "Delay updating View when navigation treeview selection changes by [x] msec" has been added. Default being 50.

This prevents the View from flickering while fast scrolling through the navigation treeview (e.g. by holding the cursor up or down key) by delaying the update of the View for the specified amount of time.

Setting it to 0 disables the behavior and does instead make sure the view is updated for every record scrolled through.

## Optional "Align alignable array elements"

A new option "Align alignable array elements" has been added. Defaults to true.

When active, unsorted arrays (e.g. Conditions) will be aligned.

Alignment is not sorting!

As an example, without the option, a record with 2 overrides looked like this:
```
A  B  B
B  C  A
C
```

with alignment active, it will now look like this:
```
A
B  B  B
      A
C  C
```

For arrays, their name (in the title column = first column) will have `(sorted)` or `(aligned)` added if the array is sorted or aligned.

## Filter for View Treeview

On the View tab, above the treeview, there is now a bar with filter options.

It's possible to filter by Name and/or Value.

The filter will only keep nodes that contain the filtered for values, as well as their parents all the way to the root.

There is an option to keep the children, siblings, and parent's siblings of nodes matching the filter.

To change focus with the keyboard use:
* Alt+N or ? for by Name filter edit
* Atl+V for by Value filter edit
* Enter to jump: by Name -> and/or -> by Value -> View treeview
* Cursor Down: from by Name or by Value filter edit to View treeview

## Improved cell focus handling in View treeview:

After Move Up/Down (menu) / Ctrl+Cursor Up/Down (keyboard) the focus will correctly stay with the moved element.

After Add (menu) / `Insert` (keyboard) the focus will be placed on the added element. This can be turned off with the option "Focus newly added elements in View" (defaults to true). The meaning of the Option can be inverted by holding `CTRL` while using Add / `Insert`.

After drop the focus will be placed on the dropped element.

## Column sensitive row labels in View treeview

The row labels (the first column) in the View treeview will adjust based on the column which currently has the focus.

This is especially relevant in combination with alignment and elements which type and name depends on the value of some other element.

## Change to source for implicitly copied records during "[Deep] Copy as override/new into..."

When performing a "[Deep] Copy as (override/new record) into..." operation of a record that is not directly contained in a top level group (e.g. a CELL inside a WRLD or a REFR inside a CELL) it is necessary that container records are implicitly copied first.

Previous versions of xEdit used the winning override of these implicitly copied records as source.

From now on, xEdit will instead use the highest override visible to the target file (based on its masters) as a source.

## Merge into master

To support "merge into master" functionality (for replacing the use of version control in CK) two new functions have been implemented:

## "Inject Forms into master..."

"Inject Forms into master..." (available in the context menu of a file node in the navigation treeview) will change the FormID of all New records in the file to instead be injected records (=override records without a master record in the file where they belong according to FormID prefix).

Optionally it's possible to try and preserve the ObjectID (the not load order dependant part of the FormID) during this operation.

This does not actually yet copy the records into the master, but is a necessary first step.

Warning: The function will NOT rename any external files that might contain the FormID in their file names.

## "[Deep] copy as override (with overwriting) into..."

"(with overwriting)" changes the behavior of the normal "[Deep] copy as override into..." function.

Normally, that function will not overwrite an existing record with the same FormID in the target.

If the "(with overwriting)" variant is used, then an existing record in the target will trigger a confirmation dialog to decide if the record should be overwritten. The dialog also gives the choice of "Yes for all" and "No for all".

If the source record is flagged as deleted, then a confirmation dialog is shown to decide if the record should be copied (overwriting the target with a record flagged as deleted) or the existing record in the target should be removed.

After injecting forms into master, by performing a "Deep copy as override (with overwriting) into..." from all top level groups of a module, and selecting one of its masters as the target, then selecting to overwrite all existing records and having the targets of all records flagged as deleted removed, the Version Control based functionality of CK to merge a plugin into master can be emulated.

## "Compact FormIDs for ESL"

This function takes all New records with ObjectID > $FFF and attempts to change them to a free ObjectID <= $FFF. It will fail if there are too many new records in the module.

Warning: The function will NOT rename any external files that might contain the FormID in their file names.

## "Renumber FormIDs from..."

This previously existing function shares its implementation with "Inject Forms into master..." and "Compact FormIDs for ESL".

Warning: The function will NOT rename any external files that might contain the FormID in their file names.

All 3 functions will show a list of affected record signatures before performing the renumbering.

## Generalized parameters for ONAM handling

`-FixPersistence`/`-NoFixPersistence`and `-FilterONAM`/`-NoFilterONAM` parameters are now generally available instead of just in tmMasterUpdate and tmESMify.

## Collapsible Nodes in View tab

Nodes in the View tab now have a [-] symbol that can be used to collapse them.

Collapsing or expanding a single node is stored in the elements and applies only for that one record. It may also get forgotten when navigating away from the record and coming back later. (This depends if the element gets freed or not, which depends on exactly which element it is and if it has been modified or not.)

When holding control while clicking the [-] in front of the node, the collapse or expansion is stored in the type definition instead of the Element and applies to all Elements of that definition. That means it will be preserved when navigating between different records.

It is possible to have the type collapsed and then expand individual elements, or have the type expanded and then collapse individual elements. When expanding or collapsing a type (by holding control) then the state of all individual elements of that type is reset to match the state of the type.

In addition to clicking on the [-], nodes can also be collapsed or expanded by double clicking on the desired row in column 0 (the title column) as long as Compare Selected is not active (which already uses double click in the title column to trigger sorting by the values in that row).

## Next Object ID in File Header

The "Next Object ID" Element in the File Header is now displayed in Hex.

When editing it, it can be set to ? to automatically set it to the highest Object ID in the Module + 1

## File Header in View when file node selected

The View tab will now show the File Header when the top level file node is selected in the navigation treeview. This makes it possible to scroll through the files and look at the File Header without having to expand each file node to select the File Header node.

## Improved feedback during long operations

During long operations (building reference or reachable information, filtering, ...) the message log will now have a "still [operation]..." message added if no other message has been logged for 10 seconds and the format of the progress information in the window caption has been standardized.

This is an ongoing change and not all long operations may have been converted to the new system yet.

## `-autoload` command line parameter

The `-autoload` parameter will not show the Module Selection dialog and just load all modules that are active according to plugins.txt. It also skips the ModGroup Selection and automatically loads all valid ModGroups.

## GameLink / FO4EditLink

A FO4EditLink plugin for F4SE is now included.

If that plugin is loaded into FO4, and FO4Edit is started as the same time as the game, with the same load order, then it is possible to activate GameLink using the context menu of the "Path" bar at the top of the xEdit window.

Once activated, if a reference is selected in the console in game, xEdit will automatically change the View tab to showing that record.

This function is currently only available for FO4, but might be added to other games in the future.

A `-autogamelink` parameter has been added. It implies `-autoload` and will automatically activate GameLink in Reference mode at the end of the Background Loader.

## General record definition improvements and fixes

A large number of improvements and fixes have been made to the record definitions for all supported games.

In many cases these changes should allow previously unrecognized ITMs to be correctly recognized as such now.

A generic mechanism has been implemented to allow setting of default values in the record definitions, so that they can be automatically set when an element of that type is added. This is especially important for elements where the default of all bytes set to 0 does not result in a valid value.

A generic mechanism has been added to allow "recursive" record definitions. This now allows VMAD Properties of type "Struct" or "Array of Struct" to contain members that are again of type "Struct" or "Array of Struct", up to arbitrary numbers of nesting levels deep.

It is now possible to add (VMAD) Scripts and Properties through the UI (both Adding and drag'n'drop).

Version Control Info is now decoded for all games and shows as `yyyy-mm-dd User: x Index: y` or `None` (if all 0).

## Using EditorID to flag ITMs as intentional

In TES5/SSE and FO4/FO76 EDIT is now flagged as case sensitive, with a conflict priority of cpOverride.

That means that changes to the case of any character will be recognized as a change. But at the same time, the EditorID will never be considered to have a higher conflict level than "override without conflict".

As the game engine treats EditorIDs always as case insensitive, changing the case of a character will not affect the game at all, but at the same time will make xEdit no longer treat the record as an ITM.

## File modification date/time on save

For games where the module file modification date/time is _not_ used to control load order (TES5 and later) xEdit will no longer preserve the existing file modification date/time on save.

## Adding of CELL (and ROAD) to WRLD, and reference (REFR, ACHR, ...), LAND, PGRD, and NAVM to CELL via the UI (or Add() function in scripts)

In the UI, it is now possible to add CELL (and ROAD in TES4) to WRLD using the normal add menu.

A dialog will be shown to specify persistent or temporary + x, y

The function will the first search for an existing CELL (copying as override into the current file if necessary) and only if no existing CELL can be found will a new one be created.

It is now also possible to add LAND, PGRD, and NAVM records to CELL through the UI.

For LAND and PGRD (each of which can only have a single record per CELL), the same search for an existing record and copy as override if necessary is implemented as for CELLs.

When adding a reference (REFR, ACHR, ...) to a temporary exterior CELL, its initial position is set to the centre of that CELL.

This functionality is also available to scripts through the existing `Add()` method.

## Updating containing CELL of reference when necessary

When a reference (REFR, ACHR, ...) needs to update its containing group (position changed, persistent flag changed, ...) it will now internally use the functions above to find or create the right CELL. This also fixes an existing bug where changing the position of a temporary reference did not move the reference to the correct temporary CELL (only when the record was changed to persistent and back was the cell updated, and then only if the right cell already existed, new cells were not created when necessary).

## Automatic updating of navigation treeview in reaction to structural changes

The navigation treeview will now (if not fossilised) automatically update to reflect any structural changes to a module without the need to manually collapsing and expanding the parent node.

If a record is copied (as new or override) into a module for which the Group where the record is placed is currently expanded, it will show up instantly. (Before it was necessary to collapse and expand that group before the record showed up.)

This change is especially noticeable together with the automatic updating of the CELL containing a reference that was mentioned above. When the position of a reference is changed in the View tab, the navigation treeview will now instantly show that reference under it's new CELL (while keeping that reference selected in the navigation treeview).

## "Remove" in the header context menu of the View tab

The "Remove" function in the header context menu of the View tab (which had been removed in the past because it sometimes removed the whole parent group instead of just the desired record) is now fixed and available again.

## LODGen updated

Various updates have been made to LODGen mode. Thanks sheson!

## Show floating point and decompression errors

Messages will now be shown in the log for corrupted floating point values (showed up as NaN in the View and will continue to do so, but the message in the log is new).

Messages will now be shown when an error occurs during decompression of compressed records.

There are known floating point and compression errors in the original Bethesda game files. The fact that these errors are shown now instead of silently ignored as before does not mean than anything is more broken then it was. You just know about it now.

## Working Next Member / Previous Member for RUnion (e.g. Alias in QUST)

For elements where it is possible for different type of sub records to occur (e.g. ALST = Reference Alias vs. ALCS = Collection Alias vs. ALLS = Location Alias) it is now possible to switch between the different options using the Next Member and Previous Member options in the context menu of the RUnion element.

## "Apply Script..." dialog improvements

A Filter edit has been added above the script selection combobox. This filter edit will limit entries in the script combobox to ones that contain the filter text anywhere in their name.

When changing the selected script, if the current script has been modified, a confirmation dialog asks if the changes should be saved first. (Silently discarded changes previously).

When the dialog is closed, if the current script has been modified, a confirmation dialog asks if the changes should be saved. (Silently overwrote the existing script previously). When closing and not saving, the modified script is still the one that's executed.

When saving a script and the file already exists, a backup copy will be made before overwriting the file.

## Scripting improvements


`procedure AddMasterIfMissing(aeFile: IwbFile; asMasterFilename: string; aSortMasters: Boolean = True);` now takes an optional boolean parameter (defaults to true) to turn off automatic sorting of masters after adding
`procedure AddMasters(aeFile: IwbFile; aMasters: TStrings);` Adds the list of masters in aMasters to aeFile. If sorting is desired an explicit call to SortMasters is necessary.

`procedure BeginUpdate(aElement: IwbElement);` and `procedure EndUpdate(aElement: IwbElement);` can be used to prevent change notifications from bubbling up the tree. This can hugely speed up creating / modifying larger arrays.

It can be used like this:
```pascal
var
  Properties: IwbContainer;
begin
  //...
  BeginUpdate(Properties);
  try
    // add man Property entries to Properties
  finally
    EndUpdate(Properties);
  end;
end;
```

`procedure wbFormIDErrorCheckLock;` and `procedure wbFormIDErrorCheckUnlock;` can be used to disable FormID checking (e.g. to copy as override a record where the source contains unresolvable or otherwise invalid FormIDs without failing the copy).

`Add(WorldSpace, 'CELL[P]', True)` or `Add(WorldSpace, 'CELL[1,5]', True)` can be used to add a (or return an existing) persistent or temporary worldspace CELL to a Worldspace.

`ElementEditValue` and `ElementNativeValue` now always work for Flags, no matter if the flag is currently set or not.

## Bugfixes

A large number of reported bugs have been fixed. (This is list incomplete as many bugs have been fixed before keeping of this list was started.)

* #574 - stick to row doesn't work with alt+navigation
* #576 - Record flags aren't copied correctly when dragged and dropped
* #577 - Data flags aren't copied when dragged and dropped
* #579 - xEdit doesn't interpret string encoding in VMAD properties as UTF-8 even -cp:utf-8 is added
* #583 - Edited scripts not marked as not modified when manually saved
* #584 - deleting things from use template actors (sorted) sometimes moves two entries down instead of 1
* #585 - xEdit doesn't remember which monitor it was last placed on in certain situations
* #586 - keyboard selection in dropdown lists doesn't work
* #587 - modified bold font doesn't fully get removed
* #588 - dropdown in a specific part of omod's properties doesn't work
* #589 - dropdown list's horizontal scrollbar covers up the bottommost entry
* #590 - alt+cursor movement defaults to descriptions column if out of bound
* #594 - "Localize plugin" function is broken
* (reported on discord) - sorting masters can under certain circumstances result in corruption of FormIDs
* (reported on discord) - adding/removing/sorting masters can leave the virtual "Worldspace" elements invalid (does not corrupt actual data)
* (found by developer) - Language selection is not aware of .strings files in .bsa/.ba2 archives
* (found by developer) - UTF8 encoding for localized strings needs a fallback mechanism if strings are not valid UTF8
* (found by developer) - ref building uses more memory than necessary
* (found by developer) - if the module selection form on opening has exactly one entry and it is checked, it shows up as unchecked
* (found by developer) - inconsistencies in the collapsing/expanding types and elements in the view tab (implementation and description below updated)
* #600 - Reporting a null xEdit app version number
* (reported on discord) - changing FormID of a record does not show new FormID until after saving and restarting
* (reported on discord) - [FO4] FNAM in GLOB is wrong
* (reported on discord) - virtual "Worldspace" element on temporary exterior cells can show invalid value after changing FormID of WRLD record
* (reported on discord) - When using Copy as override (with overwriting), "No to All" does not work for records flagged as deleted
* (reported on discord) - After using Copy into (and possible other situations) the View tab may (in rare cases) be blank
* (reported on discord) - Flags do not work in Unions
* (found by developer) - Certain shortcuts work while the loader is still active when they shouldn't
* (found by developer) - Random AV after saving when closing
* (reported on discord) - TOC building does not work on Win7
* (reported on discord) - while in "Fit All" column width mode, it is not possible to manually increase the width of columns
* (reported on discord) - HITMEs (FormID Prefix HIgher Than Master Entries) in GRUP labels can lead to problems
* (reported on discord) - Compare Selected does not initially use the correct Column Width mode
* (reported on discord) - Balloon Hint displays Caption in wrong font/colour when using custom themes
* (reported on discord) - Various issue with xDump when running on a file that is not the game master
* (reported on discord) - some texts are cut off in Options Form when a very wide system font is set
* (reported on discord) - xEdit doesn't always find data path correctly if installed in the game folder
* (found by developer) - Clicking the OK button in the Module Selection Form does not always behave the same as pressing `Enter`
* (found by developer) - wbOffsetDataColsCounter can cause range check for modules with faulty data
* (found by developer) - unsaved time interval is shown wrong in unsaved hint on systems configured for 12h time display
* (found by developer) - deleting the last (= there are no others) modgroup will not deactivate mod groups
* (reported on discord) - Adding, Sorting, and Cleaning Masters can lead to data corruption (Please check all modules where you made changes to masters with 3.3.6!!!)
* (reported on discord) - What's New TOC does not initially show correctly in the What's New tab if the TOC was left open previously and the "Don't show again until changed" checkbox is checked in the What's New Form at program start
* (reported on discord) - SSEEdit does not correctly display Version Control Info 1 for records with FormVersion 44
* (reported on discord) - AV during reference building
* (reported on discord) - manual cleaning of Dawnguard.esm removes 4 more records than using quick clean
* (reported on discord) - holding the cursor down key when moving elements with ctrl+cursor in the view tab can result in errors
* (reported on discord) - saving a file multiple times before closing xEdit leaves `file.save.datetime` files behind in the data folder
* (reported on discord) - the right most column in the view tab is not always resizable
* (found by developer) - Ctrl + Click on View Header does not correctly resize the columns of the View after switching to the clicked on record
* (reported on discord) - Using the mouse wheel to change the script combobox in the Apply Script Form does not load the newly selected script
* (reported on discord) - multi-selecting records in the navigation treeview, and then selecting just one of the previously selected records does not update the view tab
* (reported on discord) - after applying a script, the view tab is not updated without selecting a different record first
* (reported on discord) - saving a .strings file does not remove the modified flag for it
* (reported on discord) - after saving, previous changes to record header flags can still show as modified
* #611 - Filter bugs out when .esps are already expanded
* #612 - Edit Script to detect ESL capable plugins too restrictive
* (reported on discord) - crash from accessing a partially initialized record, caused by a pending paint event being executed if a log message is added during the initialization of the record resulting in a crash
* (reported on discord) - "[Deep] Copy as (Override|New Record)" can under certain circumstances overlook some masters that need to be added to the target file before the copy operation
* #614 - Problems with codepage translation

# What's new in xEdit 3.2.2?

- Updated version of modInfoDump xSE plugins.
- Update of the CTDA functions
- Update condition functions for FO3, FNV, and xSE plugins
- LODGen 2.2.0
- x64 fixes
- Remove unused variable after x64 updates
- Scripting updates
- New scripts
  * Add selected items into container.
  * Find ESP plugins which technically can be made ESL.
- [FO4] GNAM are INFO Group
- define position in case there is no CC list
- CC load order update
  * Sort CC plugins right after last DLC, Other ESL after last ESM
- [TES5/FO4] Updated PERK
- [FO3/FNV] NAVM update
- Ensure a return value in some scripting functions
- fixed terrain water segments for odd origins
- Disable dynamic counter fields update when creating a merged patch. With built-in removal of counter fields if zero, it causes assertions while copying list elements to the merged record. It is also not needed since merging code updates all counters itself when merging is done.
- BSArch v0.5
- New `-share` parameter when packing archives to make binary identical files use the same data in archive. Data hashes are calculated using MD5 from TForge library.

# What's new in xEdit 3.2.1?

- [SSE/FO4] Creation Club support (ESL plugins), forced load order for plugins in `*.ccc` file
- [TE5/SSE] "Generate as Objects" LODGen option
- [FO3/FNV] LODGen Atlas options
- [FO4] FO4LODGen mode
- Skyrim VR and Fallout4 VR support: rename as TES5VREdit.exe or FO4VREdit.exe, or execute with -tes5vr or -fo4vr parameters
- filtering: if 8-digits hexadecimal FormID number is provided in "Base Record EditorID contains" field, then FormID will be checked instead
- multiselection in plugins window and similar ones, right click menu options apply to selection only
- "Reset structure" right click menu in the right view pane to add missing fields if any
- "Compare selected" right click menu in Referenced By tab when several records selected of the same type
- read (TES5|SSE)MapMarkers.txt and (TES5|SSE)QuestTypes.txt if present to replace game values with custom ones including new values
- improved record definitions
- various bug fixes and optimizations
- new scripts and scripting APIs to work with json, nifs, materials, lod files

# What's new in xEdit 3.2?

- [SSE] Skyrim Special Edition support
- [SSE] SSELODGen mode
- [FO4] Fallout 4 support
- improved record definitions and error checking
- various bug fixes and optimizations
- new scripts

# What's new in xEdit 3.1.3?

- [SSE] Skyrim Special Edition support
- [FO4] Fallout 4 support
- utf-8 support for translatable strings with -cp:utf-8 command line parameter
- "Stick to" right click menu in the right view pane
- improved record definitions

# What's new in xEdit 3.1.2?

- improved record definitions and error checking
- [TES5] LODGen support for glowing meshes
- [FO3/FNV] Fixed possible error when reading LOD meshes
- [TES5] TES5LODGen avoids generating trees LOD for duplicate FormID ref numbers, bug in Skyrim causes them to not switch off properly in the game

# What's new in xEdit 3.1.1?

- [FO3/FNV] Added PBEA record
- improved record definitions
- VMAD fix for empty arrays
- xLODGen fix reading BSA archives
- xLODGen improved removing of mesh faces under landscape LOD
- FNVLODGen and FO3LODGen

# What's new in xEdit 3.1.0?

- speed optimizations
- fixed memory leaks
- fixed sorting of INFOs in DIAL
- fixed float values rounding
- advanced ModGroups feature
- drag&drop and "Remove from selected records" support for individual flags
- fonts are changeable in Options
- new scripting functions
- new script auto execution mode with -script:"test.pas" switch or when renamed to (TES4|TES5|FO3|FNV)Script.exe
- xEdit associates itself with `*.tes5pas`, `*.tes4pas`, `*.fo3pas` and `*.fnvpas` extensions
- load Mod Organizer (1, not 2) profile internally using command line parameter `-moprofile:<profilename>`
- faster `-quickshowconflicts` switch processing
- new `-O:` parameter to set the output folder for TES4LODGen generation (much faster), for example `"-O:..\ModOrganizer\mods\Generated DistantLOD"`
- [FO3/FNV] Optional hiding of templated actor fields
- [FNV] Don't undelete refs of TREEs with LOD, bug in the game engine causes a crash
- [TES5] TES5LODGen, in right click menu -> Other -> Generate LOD
- [TES5] Weapon/Armor/Ammunition spreadsheets
- [TES5] BODT/BOD2 and different VMAD version objects are now lined up for conflict resolution
- [TES5] Improved DOBJ handling
- [TES5] Record header flags depend on record type

# What's new in xEdit 3.0.32?

- issue 69: automatic updating of counter fields to reflect the proper amount of elements in containers
- issue 149: FormID indexes in master file header ONAM forms
- issue 162: reference rotation angle normalization (TES4LODGen hanging on several mods)
- hotkeys in plugins selection window (`Enter` - confirm, numpad `+` select all, `-` select none, `*` invert)
- hold Shift while starting xEdit to skip restoring window state (for users stuck with xEdit outside of viewable desktop area)
- hold Shift while clicking OK in plugins selection window for one time skipping of building references for all plugins
- exclude building references for plugins list available in options
- option to display integer values of flags and enumerations (off by default)
- Ctrl+C copies only Node text to clipboard, Esc closes the View window
- definitions update for all games to reduce false positives when checking for errors
- custom scripted filtering, demo 'Apply custom scripted filter.pas'
- new scripting functions and scripts: Weather Editor script (Ctrl+W), Worldspace Browser (Alt+F3)
- scripted persistent bookmarking of records: Ctrl+1..5 to set a bookmark, Alt+1..5 to go back
- removing offset data in WRLD is optional now, 'on' by default
- [TES5] TES5LODGen (beta version, has several issues)
- [TES5] renamed armor addon nodes (added slot numbers), please update your scripts if needed
- [TES5] Record definitions update (WTHR, DOBJ, NAVM, VMAD papyrus data, GetEventData condition), improved NavMeshes (thanks to jonwd7)
- [TES5] Added VMAD (papyrus scripts) to TREE, and LVLG (global) to LVLN. They can't be edited in CK, but it supports them and they confirmed to work in game
- [TES4] Added XRGD subrecord to REFR, INFO flags update
- [FO3] Do not remove PLD2 subrecord in PACK (as in FNV)
- [FNV] BPTD update to support body parts without BPTN name
- [FNV] Relocated CELL and WRLD groups at the end of file
- [TES4/TES5/FO3/FNV] WRLD offset data OFST definition (when 'Simple records' option is off)

# What's new in xEdit 3.0.31?

- esp files can be loaded before esm
- issue 136: no stack overflow and progress indication for long operations
- issue 137: added empty subrecords were treated as ITM leading to possible erroneous cleaning
- fixed bug when 8 chars in square brackets were treated as FormID giving errors in various places, i.e. [$PitStop]
- Ctrl+DblClick on FormID numbers in messages tab could previously not work on some of them
- INFO records sorting is now optional instead of disabled
- BSA files are loaded by exact matching with plugin names for TES5, and partial matching for previous games
- new scripting functions, UI controls and scripts: Assets manager, Assets browser (Ctrl+F3)
- [TES5] added XCZR (encounter zone reference?) subrecord in REFR
- [TES5] added PMIS record
- [TES5] removed obsolete model subrecords: MODB, MOSD, FGGA, FGGS, FGTS
- [TES5] updated LCTN definition (showed errors in USKP before)
- [TES5] optional switch to resolve aliases (show ID and name)
- [TES5] fixed error when copying PACK record
- [TES5] 'Default' water height instead of '-2147483648.00000' is being added to CELLs with water but no XCLW subrecord
- [TES5] renamed "WRLD\Object bounds" element, please update scripts if needed
- [TES5] merged patch improvements and fixes
- [TES4] updated INFO record definition to fix flags
- [TES4] fixed PGRR subrecord corruption in pathgrids when saving
- [TES4] fixed error when copying MGEF and REFR with XLOC subrecord
- [TES4] fixed "Unused data in XSED" warning
- [FO3/FNV] fixed issues when copying NPC_, definitions update.

# What's new in xEdit 3.0.30?

- Added Prev/NextMember for Record union. Use after adding a new one to select the appropriate.
- Search for required master extended upward.
- Added a second command line parameter to specify the game's ini file location.
- Ctrl+A to select all in editor window.
- "Jump to" option in record's header popup menu.
- Enable/disable autosaves in options.
- Log file is overwritten at 3MB.
- [xDump] Fatal exceptions are reported through ReportProgress to have a timestamp. It might be useful to track down the issue.
- [TES5] Blocks adding new script property and new scripts. Please use CK to create them.
- [TES4/TES5/FO3/FNV] Record definitions update (number of ITM counts may change).

Scripting:
- New scripts added.
- New scripting functions (including regular expressions).
- New UI controls (TLabeledEdit, TCheckListBox).
- Scripts can be accessed with hotkeys (Ctrl+Shift+F to call a new find cell script demo).
- Removed syntax highlighter from script editor.

Fixes:
- Variable size detection corrected.
- Out of bounds detection corrected.
- Issues 125, 126, 129, 128 (128 was "worked around").

Misc:
- Code modified for compatibility with both Delphi XE and XE3 in the same source files.
- Added BaseName property so unsorted arrays can contain structured unions.
- ByteArray length increased to 64 bits.

# What's new in xEdit 3.0.29?

- new icon provided by moiman100 https://moiman100.deviantart.com/art/Tes5edit-Icons-467927896
- [TES5] more information is decoded (Records ARMA, NVSI, MOD2, LVLO).
- [TES5] Every string value gets own ID when localizing plugin
- [TES5] Fixed error when copying VMAD scripts using drag&drop
- issue 104 : Files others than esp and esm (and ghost) are timestamped.
- issue  88 : Delete from the view pane column title contextual menu is disabled (due to a hard to reproduce bug). This is a workaround, not a fix.
- issue 119 : [TES5] The CK adds useless XLRL records when reverting a change. Those XLRL are considered benign and the record ITM.
- issue 110 : Check for errors now checks for invalid FormIDs. Also, new "Check for errors" sample script.
- Options are processed when they matter, not at the beginning.
- issue  82 : [TES5] Capitalization fixed in text are being treated as dirty edits. Description fields are case sensitive now.

Scripting:
- Scripts can use other scripts with standard pascal "uses" keyword.
- New functions available.
- New sample scripts.

Fixes:
- Compare to will not overwrite an existing file, nor will it leave temporary files behind.
- issue 125 : Condition added are no longer empty.
- issue 121 : Changing FormID of Region causes severe bugs. Reference building is delayed to after the change is done. Non region reference XCLR record are no longer removed.
- issue 120/118 : Reference not updated while adding a master. Reference lookup during the addition were sometime unreliable.
- issue 117 : Bug in script Undelete and Disable References.pas
- issue 112 : Option "Simple Record" malfunctioning.
- issue 111 : AV when saving subrecords with prefixed arrays. Sizing and memory allocation are done properly during every phase.
- issue 108 : Very slow saving after editing ESM flag. Background updating limited as much as possible during saves.
- issue 107 : Copying a quest record causes extraneous script fragment data to be generated. Sizing and memory allocation issue.
- issue 106 : Error adding a new master to plugin with own navmeshes. Fire Union decider when they can effectivly properly work, not before.
- issue 105 : Overwriting quest fragments or Quest Aliases may produce exceptions. During copy, memory is initialized properly before being used.
- issue 100 : Voice Type EditorID disappears. Memory sizing issue.

Known issue:
- issue 123 : Using Check for errors after sort master, before saving and reloading: the Cell formID will not be updated. (that is a display issue only).
- issue 102 : Objects with property names but no assigned values don't display the names. The CK does not save the property name in the plugin in that case so it is correct.

Misc:
- issue 115 : "Backup plugin" checkbox anchored to bottom of form.
- avoid firing some cached exception (to ease debugging).

# What's new in xEdit 3.0.28?

- With this version it is important to clean all of your plugins after restoring the original Nexus or Steam workshop files. (Don't ask about this in the forum)
- [TES5] Papyrus (VMAD subrecord) support and other misc record updates including Dragonborn DLC
- [TES5] "Next Object ID" error when copying records
- Text fields in records are case sensitive when matching
- Ability to change references to FormID < 800h
- Changeable conflict colors and default column width in options
- "Simple records" option for concise displaying of LAND, NAVM and NAVI records (excluding references). On by default to speed up xEdit, customizable in options
- Improved scripting functions, new demo scripts

# What's new in xEdit 3.0.27?

- [TES5] Updated dialog subtypes for patch 1.8
- Localize/delocalize utf8 strings. Translation is disabled, highly recommended to use StrEdit or other specialized tools instead
- Search by FormID/EditorID skips hidden elements

# What's new in xEdit 3.0.26?

- [TES5] BODT is unchanged (troubles with Dawnguard.esm)
- [TES5] Fixed bug in RACE with sorted biped object names. If you modified race records with previous versions, drag&drop biped object names from master to restore them.
- Additional internal functions accessible from scripts (new demo scripts)

# What's new in xEdit 3.0.25?

- [TES5] Impact data set IPDS is now sorted
- [TES5] Added DEST data to ALCH (for "Destructible bottles")
- [TES5] BODT subrecord is autoreplaced with BOD2 in ARMA, ARMO and RACE records to conform CK 1.8 format
- [TES5] Additional decoding in WRLD and RACE for new data saved with CK 1.8
- [TES5] Added back records to Merged Patch (removed in 3.0.24) but only when the winning record has no scripts
- [FNV] Updated missing INFO flags
- [TES4] Fixed error when copying SPEL record
- Pascal-based scripting system and "Apply Script" menu (check available demo scripts on how to)
- "Options" menu
- "Analyze Log" menu, currently supports
  * Skyrim papyrus log
  * Oblivion RuntimeScriptProfiler log http://www.nexusmods.com/oblivion/mods/41863
- Moved several not so often used menus to the "Other" submenu (Build ref/reachable, Merged Parch, Seq File, Localization, etc.)
- Full expand key modifier changed to ALT

# What's new in xEdit 3.0.24?

- [TES5] Updated load order handling when plugins.txt is empty and no BOSS info is available
- [TES5] Fixed event name definition in QUST
- [TES5] CELL water level fixup for better conflicts detection
- [TES5] Autoremoving legacy RNAMs from WRLD; empty keywords from NPC_, ARMO, AMMO, WEAP, ALCH, MISC
- [TES5] Removed NPC_, ARMO, AMMO, WEAP records from Merged Patch (unsafe to copy possible scripts to a new plugin)
- [FO3] No sorting of DIAL groups
- [FO3/FNV] Fixed record definition for ragdolls which crashed game after cleaning several DLCs
- Copy "Compare to" selected file to the game's data folder if it is not there
- Improved registry handling on x64 systems
- Hold CTRL key when expanding a node for full expand

# What's new in xEdit 3.0.23?

- [TES5] Merged patch updated for Skyrim, currently it merges:
  * Leveled NPCs, Items, Spells
  * NPC: Items, Spells, Head Parts, Factions
  * Race: Hairs, Eyes, Spells
  * Containers
  * Relations
  * Form Lists
  * Keywords on: Armor, Weapon, Ammo, NPC
- [TES5/FNV/FO3] When performing UDR there will be a warning message for deleted NavMeshes.
- [TES5] Updated record definitions.
  * BPDT was sorted by a localized name which is inconsistent for different languages (now sorted by a node name)
  * NPC's tints are now sorted by tint index for better conflicts detection
  * QUST aliases are no longer sorted by index
  * QUST stages are now sorted by stage index
  * Improved NavMeshes (thanks to Divstator)
- [TES5] FaceFX phonemes where empty after copying RACE record.
- [TES5] Fixed bugs when copying RACE and QUST (empty model was created for RACE; QUST location aliases were turning into ref ones).
- [TES5] Create start-enabled quests sequence SEQ file (you can select several files at once).
- [TES5] Improved error checking.
- [FNV] CHAL record was missing some challenge types from Dead Money DLC.
- [FNV] Disabled DIAL sorting, was causing errors when copying INFO records.
- No autosaves when "you know what you are doing".
- Compare with external tool option in Edit window.
- "Apply Filter for Cleaning" menu. Note that xEdit saves filter settings when you press OK button in filter window, so if you clean plugin and exit the program, your filter settings will be preserved.
- Filter option for deleted records.
- Saving messages to [TES5/FNV/FO3/TES4]Edit_log.txt upon exit.
- Fixed minor bug when Edit can't find game's folder. If your registry settings is invalid due to a Steam bug and Edit is unable to find your game, put it in the game's root folder where the game executable file is (Oblivion.exe, TESV.exe, etc).

# What's new in xEdit 3.0.22?

- Skyrim Support.
- New exceptions handler.
- Optional backups in a separate directory.
- Remember position and state of the main window.
- Fixed bug when editing with Shift+DblClick.
- [All] Wrye Bash ghosted plugins (`*.esp.ghost`) in plugin selection window.
- [ALL] FLST form list is no longer sorted.
- [ALL] EDID affects conflict detection.
- [TES5] Localization editor, plugin localization/delocalization with optional translation.
- [TES5] -l:language command line switch to chose default localization files.
- [TES5] Adding missed plugin files from plugins.txt/loadorder.txt to the end of plugins list.
- [FNV] WeaponModKit IMOD record support for various subrecords.
- [FNV] PLD2 subrecord is no longer removed in package.
- [FNV/FO3] Quest stage signed value overflow fix.
- [Oblivion] Fixed ownership record order in CELL.
- [Oblivion] Snowy weather definition fix (thanks to Arthmoor).

# What's new in xEdit 3.0.19?

- improved record definitions to handle DeadMoney.esm better

# What's new in xEdit 3.0.16?
- FalloutNV.esm not marked as modified if duplicated groups have been merged
- fixed crash when looking at base effect records
- "unsaved changes" dialog should no longer appear if detail view is in edit mode

# What's new in xEdit 3.0.15?

- double click on a FormID in the message view while holding CTRL jumps to that record
- fixed crash when changing perk effect type to Entry Point
- Quest Stage field for Quest + Stage Perk Effect Type now has a drop down with all stages available for the selected quest
- single click on an already selected field now opens the editor again
- fixed in-place editor to properly cover the complete field and have its text align exactly with the text normally displayed
- MasterUpdate and MasterRestore modes are supported (Warning: highly experimental, handle with care)

# What's new in xEdit 2.5.3?

- Fixes assert error when copying certain subrecords.

# What's new in xEdit 2.5.1?

- Bug Fix: floating point comparison is now less "fuzzy". This can result in some floating point numbers now comparing as unequal even though they are within the limit of the accuracy of single (4 byte) floating point values. But it will prevent cases where floats that should be unequal compared as equal.

# What's new in xEdit 2.5.0?

## "Renumber FormIDs from..."

Context menu on file node in navigation treeview -> Renumber FormIDs from...

Renumber FormIDs from will change all FormIDs of records belonging to that file (but not any override records which might be contained in that file) so that they start at the specified value.

This is useful if you have multiple modules that you plan to update in the future, but also want to always provide a merged version (e.g. using FO3Plugin). By assigning non overlapping FormIDs to the different modules, you can make sure that no FormID reassignment of conflicting FormIDs has to take place when merging.

WARNING: changing the FormIDs of an existing module will make it savegame incompatible and will break any other module that uses this module as master. If you have any dependant modules, you need to have them all loaded into FO3Edit at the time you change to FormIDs so that they will all be updated accordingly.

Also, this version has been compiled with the "large address aware" flag and will be able to use up to 4GB when running under a 64bit version of Windows.

# What's new in xEdit 2.3.0 EXPERIMENTAL?

- large number of small fixes to record definition, resulting in many more cases of records correctly identified as "identical to master" and a very significant reduction in potential false positives in the "Check for Errors" function.
- on the fly conversion of outdated records to the most current format. This means that you will see fields show up as modified that you didn't modify yourself (mainly in Oblivion.esm, CS created files should already be up to date). It is possible to disable this function by starting FO3Edit with -nofixup as parameter. It is also possible to just these modifications (but still keep the fixups) by starting TES4Edit with -hidefixup as paramter. This function replaces the -fixupPGRD from earlier versions
- New function to copy idle animations
- Bugfix to prevent dialog choices from being sorted by FormID
- The Undelete and Disable function will set the Player ACHR [00000014] as Enable Parent with the "Set Enable State to Opposite of Parent" flag set. Given that the player should never end up being disabled, that should properly remove them from the gameworld, even if they are persistent references and the enabled state has already been stored in the savegame.
- The Undelete and Disable function will also now properly list all affected references, just like the "Remove 'Identical to Master' Record" function does.
- The selection dialog now allows double clicking an entry, this will automatically select that entry, deselect all others and close the dialog as if the OK button had been pressed.

# What's new in xEdit 2.2.3?

- Game Settings (GMST) will now be properly resolved based on EditorID, not FormID.
- A field in the Region record was improperly defined as a Float field.

# What's new in xEdit 2.2.0?

This version contains no major new functionality, but a number of bugfixes. Update is highly recommended.

# What's new in xEdit 1.2?

- Filtering the first time should be noticeable faster
- Filtering a 2nd time should be over almost instantly
- New conflict category "Hidden by Mod Group" which can be filtered on
- When sorting by EditorID or Name the files get sorted by filename instead of load order
- Improved parsing of Path Grids
- A lot of "unknown" fields and flag values now have a proper name
- Selection dialog (used for files, record to skip, mod groups, ..) has a context menu with "Select all", "Select None" and "Invert Selection"
- added a couple more mod groups for the official plugins
- Bugfix: Filtering could wrongly filter out records with conflicts if their parent is also a record (not a group) and didn't contain a conflict
- numerous tweaks to the mechanism which assigns conflict classifications
- When filtering it is possible to "Build reference information" (adds quite a bit of additional processing time). After this has been done a new tab "Referenced By" is available if the currently selected record is referenced by any other records.
- Mod groups are applied better under certain circumstances.
- double clicking on a row in the right side treeview will open a window that shows the text of that field in a multi line memo. So you can now easily read scripts or books
- everything I've forgotten about ;)

# What's new in xEdit 1.1?

- Game Settings are handled correctly now
- Function Type and Params in Conditions are decoded completely
- Mod Groups (more about that later)
- Settings (records to skip, mod groups, filter) are loaded/saved into a .tes4viewsettings file with the same path and name as the plugins.txt (or the plugin list passed on the command line)
- Possible range check error when loading a file with errors should be gone

# You Know What You Are Doing

You've read the whole What's New Document. Great! Hopefully this means that you know what you are doing now.

If you start xEdit with a `-IKnowWhatImDoing` parameter, it will now longer show the "Edit Warning" dialog and unhide a few hidden Options and Functions.
