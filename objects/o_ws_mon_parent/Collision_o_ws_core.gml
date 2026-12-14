/// @description LESSON 09 — Hurt Core on Impact & Vanish Without Reward.

// =========================================================================
// [LESSON 09] Core Impact Event (Uncomment during LESSON 09!)
// =========================================================================
/*
// 1. Subtract core_dmg from Core HP and trigger screen shake + red sparks
other.cur_hp = max(0, other.cur_hp - core_dmg);
global.ws_shake = 6;
ws_vfx_burst(x, y, 10, ws_col_red(), 40, 140, 0.35, 3);
ws_vfx_popup(other.x, other.y - 26, "-" + string(core_dmg) + " CORE", ws_col_red());
ws_sfx(notice, 0.45, 100);

// 2. Monster escaped into the Core -> killed_by_player = false so no $bounty is paid
killed_by_player = false;
instance_destroy();
*/
