// Inherit the parent event
event_inherited();

doll_initialize_appearance(doll_initialize_random_appearance());
doll_initialize_inventory([new ITEM_CHAINSAW]);

living_initialize(300);
npc_initialize("Destroyer", "RRRAAAAA! YOU'RE DEAD MEAT!", [new NPCCommandFight(obj_player)], 1, FACTIONS.ENEMY);
runButton = true;