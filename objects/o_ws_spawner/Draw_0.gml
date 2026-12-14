/// @description LESSON 10 — Draw Spawner Portal & Current Wave Name.

// PRE-ENABLED ROOM VISUAL: keeps Monster Bases visible from Step 0!
if (!variable_instance_exists(id, "waves")) {
    draw_self();
    ws_draw_text(x + 45, y - 6, "MONSTER BASE", ws_col_red(), 0.64, fa_center, fa_bottom);
    exit;
}

// =========================================================================
// [LESSON 10] Spawner Visuals (Uncomment during LESSON 10!)
// =========================================================================
/*
// Draw Monster Base sprite & active wave title centered above the 90px portal
draw_self();
if (array_length(waves) > 0 && !all_waves_done) {
    ws_draw_text(x + 45, y - 6, waves[cur_wave].name, ws_col_red(), 0.65, fa_center, fa_bottom);
}
exit;
*/

draw_self();
ws_draw_text(x + 45, y - 6, "MONSTER BASE", ws_col_red(), 0.64, fa_center, fa_bottom);
