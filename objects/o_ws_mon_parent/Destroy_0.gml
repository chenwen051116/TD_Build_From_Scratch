/// @description LESSON 09 — Delete Dynamic Path & Pay Kill Bounty.

// =========================================================================
// [LESSON 09] Cleanup & Bounty Reward (Uncomment during LESSON 09!)
// =========================================================================
/*
// 1. Free the dynamic path resource from RAM whenever monster is destroyed
if (path_exists(cur_path)) {
    path_delete(cur_path);
}

// 2. Only pay gold bounty if towers/laser killed us (not if we hit the Core)
if (killed_by_player && instance_exists(o_ws_core)) {
    o_ws_core.money += bounty;
    ws_vfx_popup(x, y - 14, "+$" + string(bounty), ws_col_gold());
    ws_vfx_burst(x, y, 6, ws_col_emerald(), 30, 100, 0.28, 2.5);
}
*/
