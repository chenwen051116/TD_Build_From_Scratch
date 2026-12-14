/// @description LESSON 03 — Draw Core Glow Aura, Money Readout & Core HP Bar.

// PRE-ENABLED ROOM VISUAL: keeps the Core visible even before LESSON 03 is coded!
if (!variable_instance_exists(id, "money")) {
    draw_self();
    ws_draw_text(x, y + 36, "CORE (BASE)", ws_col_gold(), 0.64, fa_center, fa_top);
    exit;
}
var _core_drawn = false; // tracks whether the Lesson 03 Draw block executed

// =========================================================================
// [LESSON 03] Core Glow Aura, Money Readout & Health Bar (Uncomment during LESSON 03!)
// =========================================================================
/*
// 1. Draw a soft breathing cyan energy aura around the Core sprite
var pulse = 0.65 + 0.35 * sin(current_time * 0.005); // smooth 0.3..1.0 sine wave
draw_set_alpha(0.16 * pulse);
draw_set_color(ws_col_cyan());
draw_circle(x, y, 42, false); // translucent outer glow fill
draw_set_alpha(0.75 * pulse);
draw_circle(x, y, 42, true);  // crisp pulsing outer ring
draw_set_alpha(1);
draw_set_color(c_white);

// 2. Draw the Core sprite and live gold counter underneath
draw_self();
ws_draw_text(x, y + 36, "CORE $" + string(money), ws_col_gold(), 0.68, fa_center, fa_top);

// 3. In combat stages (3..7), draw the Core health bar above the sprite
if (global.ws_stage >= 3) {
    var r = clamp(cur_hp / max(1, max_hp), 0, 1); // 0.0..1.0 HP fraction
    var col = (r > 0.5) ? ws_col_emerald() : ((r > 0.25) ? ws_col_gold() : ws_col_red());
    ws_draw_bar(x - 28, y - 42, 56, 6, r, col, make_color_rgb(16, 20, 28), ws_col_muted());
}
_core_drawn = true; // tell fallback below that Core was already drawn
*/

if (!_core_drawn) {
    draw_self();
    ws_draw_text(x, y + 36, "CORE $" + string(money), ws_col_gold(), 0.68, fa_center, fa_top);
}
