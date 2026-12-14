/// @description LESSON 09 — Draw Monster with Tints, HP/Shield Bars & [F3] Path Preview.

// PRE-ENABLED ROOM VISUAL: fallback before _h / max_shield are initialized.
if (!variable_instance_exists(id, "_h")) {
    draw_self();
    exit;
}

// =========================================================================
// [LESSON 09] Monster Visuals & Debug Path (Uncomment during LESSON 09!)
// =========================================================================
/*
// 1. Apply ice-blue tint when slowed by Frost, plus gold flash on bullet impact
var tint = c_white;
if (is_slowed) tint = make_color_rgb(130, 225, 255);
if (hit_flash > 0.1) tint = merge_color(tint, ws_col_gold(), clamp(hit_flash, 0, 1));

image_blend = tint;
draw_self();
image_blend = c_white;

// 2. Draw health bar (when damaged, shielded, or Boss) & cyan Shield bar above it
if (_h < _maxh || shield_hp > 0 || object_index == o_ws_mon_boss) {
    var bw = (object_index == o_ws_mon_boss) ? 54 : 36; // wider bar for Blood Boss
    var by = y - 34;
    var r = clamp(_h / max(1, _maxh), 0, 1);
    var col = (object_index == o_ws_mon_boss) ? ws_col_red() : ws_col_emerald();
    ws_draw_bar(x - bw * 0.5, by, bw, 5, r, col, make_color_rgb(16, 20, 28), ws_col_muted());

    if (max_shield > 0 && shield_hp > 0) {
        var sr = clamp(shield_hp / max(1, max_shield), 0, 1);
        ws_draw_bar(x - bw * 0.5, by - 6, bw, 4, sr, make_color_rgb(100, 235, 255), make_color_rgb(16, 20, 28), ws_col_cyan());
    }
}

// 3. When [F3] Debug Paths is toggled ON, draw live A* cur_path polyline
if (global.ws_debug && path_exists(cur_path)) {
    draw_set_alpha(0.65);
    draw_set_color(ws_col_cyan());
    draw_path(cur_path, x, y, true);
    draw_set_alpha(1);
    draw_set_color(c_white);
}
exit;
*/

draw_self();
