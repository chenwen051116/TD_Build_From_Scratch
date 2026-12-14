/// @description LESSON 03 — Initialize Core Money, HP & Globals.

// =========================================================================
// [LESSON 03] Core Startup (Uncomment lines below during LESSON 03!)
// =========================================================================
/*
// 1. Guarantee shared config globals & VFX pools exist even if testing this room directly
ws_init();
ws_vfx_init();

// 2. Detect which Stage room (1..7) this Core instance lives in
var st_num = global.ws_stage; // fallback if room check matches below
if (room == rm_Stage1_FirstTowers)           st_num = 1;
else if (room == rm_Stage2_GridBuilding)     st_num = 2;
else if (room == rm_Stage3_MonsterPath)      st_num = 3;
else if (room == rm_Stage4_WavesAndCore)     st_num = 4;
else if (room == rm_Stage5_UpgradesWalls)    st_num = 5;
else if (room == rm_Stage6_SynergiesSpecials) st_num = 6;
else if (room == rm_Stage7_FullMiniGame)     st_num = 7;
global.ws_stage = max(1, st_num);

// 3. Look up stage starting gold & Core HP from ws_stage_info()
var st = ws_stage_info(global.ws_stage); // stage configuration struct
max_hp = st.core_hp;    // maximum Core hit points for this stage
cur_hp = max_hp;        // current Core hit points (reaches 0 = defeat)
money = st.start_gold;  // shared gold wallet spent by Builder & Upgrades
laser_cd = 0;           // remaining seconds before [Q] Orbital Laser is ready
game_state = "playing"; // "playing", "victory", or "defeat"
grid_ready = false;     // becomes true once Lesson 08 mp_grid is baked
depth = -8;             // draw Core cleanly above ground & rocks
*/
