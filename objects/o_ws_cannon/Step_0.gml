/// @description LESSON 12 — Aim & Launch Explosive Cannon Shells.

// =========================================================================
// [LESSON 12] Cannon Attack Loop (Uncomment during LESSON 12!)
// =========================================================================
/*
// 1. Run parent tower Step (handles 0-HP destruction)
event_inherited();

var dt = ws_dt();
if (dt <= 0) exit;

// 2. Recompute upgraded reload rate, range & splash damage
var info = ws_tower_info(o_ws_cannon);
rate = max(0.85, info.rate - lv * 0.22); // -0.22s faster reload per lv
rng  = info.range + lv * 25;             // +25px range per lv
dmg  = info.dmg + lv * 22;               // +22 splash damage per lv

// 3. Count down reload timer; when ready, fire an explosive shell at target's spot
timer = max(0, timer - dt);
if (timer <= 0) {
    var tgt = ws_find_target(x, y, rng, target_mode);
    if (tgt != noone) {
        var dir = point_direction(x, y, tgt.x, tgt.y);
        image_angle = dir - 90; // rotate upward-facing Cannon sprite toward target

        // Unlike Arrow, Shell flies to fixed (aim_x, aim_y) & splashes 95px radius!
        var sh = instance_create_layer(x, y, "Instances", o_ws_shell);
        sh.aim_x = tgt.x;
        sh.aim_y = tgt.y;
        sh.dmg = dmg;
        sh.owner_twr = id;

        ws_vfx_burst(x, y, 5, make_color_rgb(255, 175, 90), 30, 85, 0.22, 2.5);
        ws_sfx(shot, 0.36, 90);
        timer = rate;
    }
}
*/
