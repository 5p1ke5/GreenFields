// Inherit the parent event
event_inherited();

doll_initialize_appearance(doll_initialize_random_appearance());
doll_initialize_inventory([new ITEM_FLAMETHROWER]);

living_initialize(300);
npc_initialize("Kilgore", "Stop in the name of the law!", [new NPCCommandFight(obj_player)], 1, FACTIONS.ENEMY);
runButton = true;