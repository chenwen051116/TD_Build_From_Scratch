/// @description LESSON 03 — Destroy 0-HP Towers & Check Wall Phalanx Synergy.

// =========================================================================
// [LESSON 03] Shared Tower Step (Uncomment during LESSON 03!)
// =========================================================================
/*
// 1. Safety guard while child Create events from later lessons are still commented out
if (!variable_instance_exists(id, "cur_hp")) exit;

// 2. If monster attacks reduce HP to 0, burst red sparks & destroy this tower
if (cur_hp <= 0) {
    ws_vfx_burst(x, y, 8, ws_col_red(), 30, 100, 0.3, 3);
    if (global.ws_inspect == id) global.ws_inspect = noone; // close Inspector if selected
    instance_destroy();
    exit;
}

// 3. Fortress Wall Phalanx Synergy: if another Wall is within 76px (touching tile),
//    both Walls gain silver Phalanx armor (-20% melee damage taken!)
if (object_index == o_ws_wall) {
    var adj = 0;       // count of neighboring Fortress Walls found
    var my_id = id;    // save our own id before entering with (o_ws_wall)
    var mx = x;        // save our x before entering with (o_ws_wall)
    var my = y;        // save our y before entering with (o_ws_wall)
    with (o_ws_wall) {
        if (id != my_id && point_distance(mx, my, x, y) < 76) {
            adj += 1;
        }
    }
    is_fortified = (adj >= 1);
    if (is_fortified) {
        global.ws_stats.used_phalanx = true; // marks Stage 5 Coach goal done!
    }
}
*/
