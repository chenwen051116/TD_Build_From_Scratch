/// @description LESSON 05 — Training Dummy Patrol & Respawn Loop.

// =========================================================================
// [LESSON 05] Training Dummy Behavior (Uncomment during LESSON 05!)
// =========================================================================
/*
// 1. Fade gold hit-flash back to 0 even if the game is paused
var real_dt = ws_real_dt();
hit_flash = max(0, hit_flash - real_dt * 6);

// 2. Skip movement & respawn timers while paused or after Victory
var dt = ws_dt();
if (dt <= 0) exit;

// 3. If defeated, count down respawn_t (1.4s) and restore full 80 HP
if (respawn_t > 0) {
    respawn_t -= dt;
    if (respawn_t <= 0) {
        _h = _maxh;
        visible = true;
    }
    exit;
}

// 4. When HP reaches 0, score +1 dummy hit, burst sparks & start respawn
if (_h <= 0) {
    global.ws_stats.dummies_hit += 1;
    ws_vfx_burst(x, y, 8, ws_col_emerald(), 40, 120, 0.3, 3);
    ws_vfx_popup(x, y - 18, "TARGET HIT!", ws_col_emerald());
    visible = false;
    respawn_t = 1.4;
    exit;
}

// 5. Gently patrol up and down +/-28px using a smooth sine wave
bob_t += dt * 1.8;
y = home_y + sin(bob_t) * 28;
*/
