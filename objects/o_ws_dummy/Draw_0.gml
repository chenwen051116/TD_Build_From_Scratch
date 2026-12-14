/// @description LESSON 05 — Draw Training Dummy with Flash & HP Bar.

// PRE-ENABLED ROOM VISUAL: keeps Training Dummies visible before LESSON 05 is coded!
if (!variable_instance_exists(id, "_h")) {
    draw_self();
    ws_draw_text(x, y + 26, "DUMMY", ws_col_muted(), 0.58, fa_center, fa_top);
    exit;
}

// =========================================================================
// [LESSON 05] Draw Dummy Visuals (Uncomment during LESSON 05!)
// =========================================================================
/*
// 1. Stay invisible while waiting on the 1.4s respawn timer
if (!visible) exit;

// 2. Tint gold briefly on impact, draw sprite, then reset blend to white
image_blend = (hit_flash > 0.1) ? ws_col_gold() : c_white;
draw_self();
image_blend = c_white;

// 3. Draw green HP bar above dummy and DUMMY caption below
var r = clamp(_h / max(1, _maxh), 0, 1); // remaining HP ratio 0..1
ws_draw_bar(x - 18, y - 32, 36, 5, r, ws_col_emerald(), make_color_rgb(16, 20, 28), ws_col_muted());
ws_draw_text(x, y + 26, "DUMMY", ws_col_muted(), 0.58, fa_center, fa_top);
exit;
*/

draw_self();
ws_draw_text(x, y + 26, "DUMMY", ws_col_muted(), 0.58, fa_center, fa_top);
