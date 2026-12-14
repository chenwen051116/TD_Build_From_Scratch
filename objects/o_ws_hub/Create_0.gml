/// @description PRE-ENABLED UI — Hub Launcher Startup (works out of the box!).

// 1. Initialize UI & Code-Guide globals + call learner's ws_init/ws_vfx_init if unlocked
ws_ui_ensure_globals();
ws_guide_refresh_progress();
ws_ui_call("ws_init");
ws_ui_call("ws_vfx_init");
global.ws_stage = 0; // 0 = Hub Menu

// 2. Cache metadata cards (title, concept, folder path) for Stages 1..7
stages = array_create(7);
for (var i = 0; i < 7; i++) {
    stages[i] = ws_ui_stage_meta(i + 1);
}
