/// @description LESSON 14 — Commander Power: Orbital Laser [Q] ($120, 140px AoE).

// =========================================================================
// [LESSON 14] Commander Power: Orbital Laser [Q] ($120, 140px AoE)
// Uncomment lines below during LESSON 14!
// =========================================================================
/*
// Fires a 140px Orbital Laser strike at (lx, ly) costing $120 & 15s cooldown
function ws_fire_laser(lx, ly) {
    // 1. Check Core exists, cooldown is 0, and wallet has >= $120
    if (!instance_exists(o_ws_core)) return false;
    if (o_ws_core.laser_cd > 0 || o_ws_core.money < 120) return false;

    // 2. Spend $120, start 15s cooldown & trigger strong camera shake
    o_ws_core.money -= 120;
    o_ws_core.laser_cd = 15.0;
    global.ws_stats.used_laser = true;
    global.ws_shake = 8;

    // 3. Draw dramatic cyan blast ring, particle explosion & laser sound
    ws_vfx_ring(lx, ly, 10, 145, make_color_rgb(76, 201, 240), 0.45, 3);
    ws_vfx_burst(lx, ly, 18, make_color_rgb(100, 235, 255), 60, 190, 0.4, 3);
    ws_sfx(lazer, 0.45, 100);

    // 4. Snapshot all monsters inside 140px radius, then deal 220 damage to each
    var hit_list = [];
    with (o_ws_mon_parent) {
        if (variable_instance_exists(id, "_h") && _h > 0 && point_distance(lx, ly, x, y) <= 140) {
            array_push(hit_list, id);
        }
    }
    for (var i = 0; i < array_length(hit_list); i++) {
        ws_damage_monster(hit_list[i], 220, "laser", noone);
    }
    return true;
}
*/
