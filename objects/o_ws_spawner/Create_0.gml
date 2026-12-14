/// @description LESSON 10 — Wave Spawner Portal Setup.

// =========================================================================
// [LESSON 10] Spawner Startup (Uncomment during LESSON 10!)
// =========================================================================
/*
// 1. Shrink 200x200 Monster Base sprite cleanly to 90x90 & draw behind monsters
image_xscale = 0.45;
image_yscale = 0.45;
depth = -4;

// 2. Detect which Stage (3..7) this Spawner belongs to
var st_num = global.ws_stage;
if (room == rm_Stage3_MonsterPath)           st_num = 3;
else if (room == rm_Stage4_WavesAndCore)     st_num = 4;
else if (room == rm_Stage5_UpgradesWalls)    st_num = 5;
else if (room == rm_Stage6_SynergiesSpecials) st_num = 6;
else if (room == rm_Stage7_FullMiniGame)     st_num = 7;

// 3. Load wave array from ws_get_stage_waves() and initialize wave cursors
waves = ws_get_stage_waves(st_num); // array of { name, count, interval, types }
cur_wave = 0;                       // index into waves[] currently spawning
spawned_in_wave = 0;                // monsters spawned so far in current wave
spawn_timer = 1.0;                  // 1.0s initial delay before first spawn
wave_gap_timer = 0;                 // 3.0s breather between consecutive waves
all_waves_done = (array_length(waves) == 0); // true once final monster spawns
*/
