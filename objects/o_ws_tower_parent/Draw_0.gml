/// @description LESSON 03 — Draw Range Ring, Phalanx Armor Outline, Upgrade Pips & HP Bar.

// PRE-ENABLED ROOM VISUAL: keeps pre-placed towers visible before LESSON 03 (or child Create) is coded!
if (!variable_instance_exists(id, "cur_hp")) {
    draw_self();
    var _meta = ws_ui_tower_meta(object_index);
    ws_draw_text(x, y + 34, _meta.short_name, _meta.col, 0.60, fa_center, fa_top);
    exit;
}

// =========================================================================
// [LESSON 03] Shared Tower Visuals (Uncomment during LESSON 03!)
// =========================================================================
/*
// 1. If this tower is currently clicked/inspected, draw its gold box & range circle
if (global.ws_inspect == id) {
    var info = ws_tower_info(object_index);
    var rng = (info.range > 0) ? (info.range + lv * 25) : 0; // scaled attack range
    if (rng > 0) {
        draw_set_alpha(0.10);
        draw_set_color(ws_col_cyan());
        draw_circle(x, y, rng, false); // faint cyan range area
        draw_set_alpha(0.65);
        draw_circle(x, y, rng, true);  // crisp range perimeter
    }
    draw_set_alpha(0.95);
    draw_set_color(ws_col_gold());
    draw_rectangle(x - 32, y - 32, x + 32, y + 32, true); // 64x64 selection frame
    draw_set_alpha(1);
    draw_set_color(c_white);
}

// 2. If Wall Phalanx armor is active, outline this tile in bright steel-blue
if (is_fortified) {
    draw_set_alpha(0.7);
    draw_set_color(make_color_rgb(180, 210, 240));
    draw_rectangle(x - 30, y - 30, x + 30, y + 30, true);
    draw_set_alpha(1);
    draw_set_color(c_white);
}

// 3. Draw the tower's own sprite
draw_self();

// 4. Draw golden upgrade level pips (1..3 dots) centered below the tower
if (lv > 0) {
    for (var i = 0; i < lv; i++) {
        var px = x - (lv - 1) * 6 + i * 12; // center pips symmetrically around x
        draw_set_color(ws_col_gold());
        draw_circle(px, y + 25, 4, false);
    }
    draw_set_color(c_white);
}

// 5. Only draw a health bar above the tower once it has taken damage
if (cur_hp < max_hp) {
    var hp_ratio = clamp(cur_hp / max(1, max_hp), 0, 1);
    var fill_c = (hp_ratio > 0.5) ? ws_col_emerald() : ((hp_ratio > 0.25) ? ws_col_gold() : ws_col_red());
    ws_draw_bar(x - 22, y - 34, 44, 6, hp_ratio, fill_c, make_color_rgb(16, 20, 30), ws_col_muted());
}
exit;
*/

draw_self();
var _meta2 = ws_ui_tower_meta(object_index);
ws_draw_text(x, y + 34, _meta2.short_name, _meta2.col, 0.60, fa_center, fa_top);
