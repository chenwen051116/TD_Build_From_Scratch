/// @description LESSON 03 — Tick VFX, Laser Cooldown & Auto-Run Lesson 08 PathGrid / Lesson 10 Waves.

// =========================================================================
// [LESSON 03] Core Update Loop (Uncomment during LESSON 03!)
// =========================================================================
/*
// 1. Advance particles, rings, lightning & popups once per frame
ws_vfx_update();

// 2. Tick down [Q] Orbital Laser cooldown when game is unpaused (dt > 0)
var dt = ws_dt(); // scaled frame seconds (0 if paused)
if (dt > 0) {
    laser_cd = max(0, laser_cd - dt);
}

// 3. Safe hooks: automatically start working once Lesson 08 and Lesson 10 are uncommented
ws_ui_call("ws_grid_ensure");        // builds 32x32 mp_grid around Rocks (Lesson 08)
ws_ui_call("ws_check_match_result"); // checks Core Defeat / Wave Victory (Lesson 10)
*/
