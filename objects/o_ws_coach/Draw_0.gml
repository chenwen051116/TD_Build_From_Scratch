/// @description PRE-ENABLED UI — Draw the 64x64 Battlefield Grid, Laser Reticle & World VFX.

// 1. Draw the subtle cyan 64x64 playable grid lines (x: 128..896, y: 128..576)
draw_set_alpha(0.10);
draw_set_color(ws_col_cyan());
for (var gx = 128; gx <= 896; gx += 64) {
    draw_line(gx, 128, gx, 576);
}
for (var gy = 128; gy <= 576; gy += 64) {
    draw_line(128, gy, 896, gy);
}
draw_set_alpha(0.22);
draw_rectangle(128, 128, 896, 576, true); // outer buildable border
draw_set_alpha(1);
draw_set_color(c_white);

// 2. When [Q] Orbital Laser aim mode is active, draw a pulsing 140px target reticle
if (global.ws_laser_aim) {
    var pulse = 0.7 + 0.3 * sin(current_time * 0.015);
    draw_set_alpha(0.18 * pulse);
    draw_set_color(ws_col_cyan());
    draw_circle(mouse_x, mouse_y, 140, false);
    draw_set_alpha(0.9 * pulse);
    draw_circle(mouse_x, mouse_y, 140, true);
    draw_circle(mouse_x, mouse_y, 28, true);
    draw_set_alpha(1);
    ws_draw_text(mouse_x, mouse_y + 150, "CLICK TO FIRE LASER ($120)", ws_col_cyan(), 0.78, fa_center, fa_top);
}

// 3. Draw Lesson 02 VFX (particles, rings, bolts, popups) safely via ws_ui_call
ws_ui_call("ws_vfx_draw");
