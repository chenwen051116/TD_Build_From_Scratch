/// @description LESSON 07 — Draw Green/Red Snapped Placement Preview & Attack Range Ring.

// =========================================================================
// [LESSON 07] Placement Ghost Visuals (Uncomment during LESSON 07!)
// =========================================================================
/*
// 1. Only draw preview when a hotbar build slot (0..5) is active inside the field
if (global.ws_selected_slot < 0) exit;

var gui_my = device_mouse_y_to_gui(0);
if (gui_my < 80 || gui_my > 624) exit;

var unlocked = ws_stage_info(global.ws_stage).unlocked_towers;
if (global.ws_selected_slot >= array_length(unlocked)) exit;

// 2. Pick green (can_build = true) or red (blocked / too expensive)
var twr_obj = unlocked[global.ws_selected_slot];
var inf = ws_tower_info(twr_obj);
var col = can_build ? ws_col_emerald() : ws_col_red();

// 3. Draw attack range circle preview if this tower has range > 0
if (inf.range > 0) {
    draw_set_alpha(0.10);
    draw_set_color(col);
    draw_circle(grid_x, grid_y, inf.range, false);
    draw_set_alpha(0.55);
    draw_circle(grid_x, grid_y, inf.range, true);
}

// 4. Draw snapped 64x64 highlight box around (grid_x, grid_y)
draw_set_alpha(0.22);
draw_set_color(col);
draw_rectangle(grid_x - 32, grid_y - 32, grid_x + 32, grid_y + 32, false);
draw_set_alpha(0.95);
draw_rectangle(grid_x - 32, grid_y - 32, grid_x + 32, grid_y + 32, true);

// 5. Draw translucent ghost of the tower sprite centered on the tile
var spr = object_get_sprite(twr_obj);
if (sprite_exists(spr)) {
    draw_sprite_ext(spr, 0, grid_x, grid_y, 1, 1, 0, col, 0.72);
}
draw_set_alpha(1);
draw_set_color(c_white);
*/
