/// @description LESSON 06 — Archer Targeting, Rotating & Shooting Arrows!

// =========================================================================
// [LESSON 06] Archer Attack Loop (Uncomment during LESSON 06!)
// =========================================================================
/*
// 1. Run parent tower Step (handles 0-HP destruction if attacked)
event_inherited();

// 2. Get scaled time; exit if paused or match ended
var dt = ws_dt();
if (dt <= 0) exit;

// 3. Update upgraded cooldown, range & damage (lv goes 0 -> 3)
var info = ws_tower_info(o_ws_archer);
rate = max(0.28, info.rate - lv * 0.10); // shoots faster per level
rng  = info.range + lv * 25;             // +25px range per level
dmg  = info.dmg + lv * 14;               // +14 damage per level

// 4. Count down reload timer; when ready, search for a target in range
timer = max(0, timer - dt);
if (timer <= 0) {
    var tgt = ws_find_target(x, y, rng, target_mode); // best target or noone
    if (tgt != noone) {
        // Compute aim angle in degrees (0=right, 90=up); subtract 90 because
        // our Archer sprite faces UP in the Sprite Editor!
        var dir = point_direction(x, y, tgt.x, tgt.y);
        image_angle = dir - 90;

        // Spawn homing arrow & copy damage, owner & direction into it
        var arrow = instance_create_layer(x, y, "Instances", o_ws_arrow);
        arrow.target = tgt;
        arrow.dmg = dmg;
        arrow.owner_twr = id;
        arrow.direction = dir;
        arrow.image_angle = dir;

        // Small muzzle flash slightly ahead of barrel + shot sound + reload
        ws_vfx_burst(x + lengthdir_x(18, dir), y + lengthdir_y(18, dir), 3, ws_col_gold(), 30, 80, 0.16, 2);
        ws_sfx(arrowshot, 0.32, 70);
        timer = rate;
    }
}
*/
