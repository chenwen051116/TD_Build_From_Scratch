/// @description LESSON 03 — Shared Parent Tower Setup (HP, Level, Targeting & Armor).

// =========================================================================
// [LESSON 03] Initialize Shared Tower Properties (Uncomment during LESSON 03!)
// =========================================================================
/*
// Every tower child runs this via event_inherited() to set up shared stats:
var info = ws_tower_info(object_index); // look up this tower type's catalog row
max_hp = info.hp;          // maximum hit points of this tower
cur_hp = max_hp;           // current hit points (reaches 0 = destroyed)
lv = 0;                    // upgrade level: 0 = base, max 3 (Lesson 11)
total_invested = info.cost;// total $ spent (build + upgrades) for 60% sell refund
target_mode = 0;           // 0 = Nearest, 1 = Strongest, 2 = Closest to Core
is_fortified = false;      // true when 2+ Walls touch -> -20% monster damage taken
depth = -10;               // draw towers above ground & monsters
*/
