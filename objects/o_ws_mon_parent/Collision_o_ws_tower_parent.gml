/// @description LESSON 09 — Attack Touched Tower (-20% vs Wall Phalanx) & Step Back.

// =========================================================================
// [LESSON 09] Tower Collision Response (Uncomment during LESSON 09!)
// =========================================================================
/*
// 1. Wait until melee attack cooldown finishes & tower has HP initialized
if (hit_cd > 0 || !variable_instance_exists(other, "cur_hp")) exit;

// 2. Phalanx synergy: fortified Walls reduce incoming melee damage by 20%
var dmg_dealt = other.is_fortified ? round(twr_dmg * 0.80) : twr_dmg;
other.cur_hp -= dmg_dealt;
ws_vfx_burst(x, y, 5, ws_col_gold(), 35, 95, 0.25, 2.5);

// 3. Push monster 24px back away from tower & force A* repath on next Step
var push_dir = point_direction(other.x, other.y, x, y);
x += lengthdir_x(24, push_dir);
y += lengthdir_y(24, push_dir);
path_end();
repath_cd = 0;  // recalculate mp_grid path immediately
hit_cd = 0.45;  // 0.45s pause before next melee strike
*/
