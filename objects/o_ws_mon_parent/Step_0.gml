/// @description LESSON 09 — Follow mp_grid Path Toward Core, Apply Frost Slow, Handle Death.

// =========================================================================
// [LESSON 09] Monster Movement & AI Step (Uncomment during LESSON 09!)
// =========================================================================
/*
// 1. Fade hit flash smoothly back to normal tint
var real_dt = ws_real_dt();
hit_flash = max(0, hit_flash - real_dt * 6);

// 2. Freeze monster path movement when paused or after match ends
if (global.ws_paused || !instance_exists(o_ws_core) || o_ws_core.game_state != "playing") {
    path_speed = 0;
    exit;
}

// 3. Death check: mark killed_by_player so Destroy_0 pays the $bounty!
if (_h <= 0) {
    killed_by_player = true;
    instance_destroy();
    exit;
}

// 4. Count down melee attack cooldown
var dt = ws_dt();
hit_cd = max(0, hit_cd - dt);

// 5. Frost Tower aura check: any o_ws_frost within range slows us by 40% (0.60x)
is_slowed = false;
var mx = x;
var my = y;
with (o_ws_frost) {
    if (variable_instance_exists(id, "lv")) {
        var fr_rng = ws_tower_info(o_ws_frost).range + lv * 20;
        if (point_distance(mx, my, x, y) <= fr_rng) {
            other.is_slowed = true;
        }
    }
}

// 6. Compute final movement speed (slow modifier x global 1x/2x/3x speed)
var move_spd = spd * (is_slowed ? 0.60 : 1.0) * global.ws_speed;

// 7. Periodically recompute A* route around rocks toward Core (every 12 speed ticks)
repath_cd -= global.ws_speed;
if (repath_cd <= 0 || path_index == -1 || path_position >= 0.99) {
    repath_cd = 12;
    if (global.ws_grid != noone && path_exists(cur_path)) {
        if (mp_grid_path(global.ws_grid, cur_path, x, y, o_ws_core.x, o_ws_core.y, false)) {
            path_start(cur_path, move_spd, path_action_stop, false);
        }
    }
} else {
    path_speed = move_spd; // update live path_speed when Frost slow or 2x/3x changes
}

// 8. Rotate monster sprite toward direction it actually moved this frame
if (point_distance(xprevious, yprevious, x, y) > 0.2) {
    image_angle = point_direction(xprevious, yprevious, x, y);
}
*/
