/// @description PRE-ENABLED UI — Coach HUD Controller Setup (works from Lesson 00!).

// 1. Ensure shared UI/Guide globals & VFX pools exist even if launched directly into a stage
ws_ui_ensure_globals();
ws_ui_call("ws_init");
ws_ui_call("ws_vfx_init");
depth = -100; // draw grid & VFX on top of ground sprites

// 2. Match current room asset to stage_num (1..7)
stage_num = clamp(global.ws_stage, 1, 7);
if (room == rm_Stage1_FirstTowers)           stage_num = 1;
else if (room == rm_Stage2_GridBuilding)     stage_num = 2;
else if (room == rm_Stage3_MonsterPath)      stage_num = 3;
else if (room == rm_Stage4_WavesAndCore)     stage_num = 4;
else if (room == rm_Stage5_UpgradesWalls)    stage_num = 5;
else if (room == rm_Stage6_SynergiesSpecials) stage_num = 6;
else if (room == rm_Stage7_FullMiniGame)     stage_num = 7;

global.ws_stage = stage_num;
stage_cfg = ws_ui_stage_meta(stage_num); // loads stage title, towers, gold & goals
goal_done = [false, false, false];       // 3 live Coach objectives checked each frame
sandbox_win_delay = 0.65;                // brief 0.65s pause after 3/3 goals in Stages 1-2
