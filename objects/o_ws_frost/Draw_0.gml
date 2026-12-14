/// @description LESSON 12 — Draw Chilled Blue Slow Field Under Frost Tower.

// PRE-ENABLED ROOM VISUAL: keeps pre-placed Frost Tower visible before LESSON 12 is coded!
if (!variable_instance_exists(id, "lv")) {
    draw_self();
    ws_draw_text(x, y + 34, "Frost", ws_col_cyan(), 0.60, fa_center, fa_top);
    exit;
}

// =========================================================================
// [LESSON 12] Frost Field Visuals (Uncomment during LESSON 12!)
// =========================================================================
/*
// 1. Draw translucent icy blue 40% slow zone (145px base + 20px per upgrade level)
var rng = ws_tower_info(o_ws_frost).range + lv * 20;
draw_set_alpha(0.08);
draw_set_color(make_color_rgb(100, 235, 255));
draw_circle(x, y, rng, false);
draw_set_alpha(0.42);
draw_circle(x, y, rng, true);
draw_set_alpha(1);
draw_set_color(c_white);

// 2. Call parent Draw so Frost sprite, upgrade pips, selection & HP bar render cleanly
event_inherited();
exit;
*/

draw_self();
ws_draw_text(x, y + 34, "Frost", ws_col_cyan(), 0.60, fa_center, fa_top);
