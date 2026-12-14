/// @description LESSON 12 — Fly to Aim Spot & Deal 95px Splash Damage (+25% Frost Shatter).

// =========================================================================
// [LESSON 12] Shell Flight & Explosion (Uncomment during LESSON 12!)
// =========================================================================
/*
var dt = ws_dt();
if (dt <= 0) exit;

// 1. Fly steadily toward the locked destination (aim_x, aim_y)
var dir = point_direction(x, y, aim_x, aim_y);
var step_dist = spd * dt;
image_angle = dir;

// 2. Detonate when within max(16, step_dist) pixels of aim spot
if (point_distance(x, y, aim_x, aim_y) <= max(16, step_dist)) {
    // Collect hit targets first before calling ws_damage_monster (safe if one dies!)
    var hit_list = [];
    var ex = aim_x;
    var ey = aim_y;
    var sr = splash_r;
    with (o_ws_mon_parent) {
        if (_h > 0 && point_distance(ex, ey, x, y) <= sr) {
            array_push(hit_list, id);
        }
    }
    // Pass kind="cannon" so Frost-slowed monsters take +25% SHATTER! damage
    for (var i = 0; i < array_length(hit_list); i++) {
        ws_damage_monster(hit_list[i], dmg, "cannon", owner_twr);
    }

    // Orange shockwave ring + fire burst, then destroy shell
    ws_vfx_ring(aim_x, aim_y, 10, splash_r, make_color_rgb(255, 145, 77), 0.34, 2.5);
    ws_vfx_burst(aim_x, aim_y, 12, make_color_rgb(255, 190, 90), 50, 150, 0.34, 3);
    instance_destroy();
} else {
    x += lengthdir_x(step_dist, dir);
    y += lengthdir_y(step_dist, dir);
}
*/
