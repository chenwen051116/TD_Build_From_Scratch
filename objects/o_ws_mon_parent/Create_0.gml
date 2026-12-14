/// @description LESSON 09 — Parent Monster Baseline Stats & Path Handle.

// =========================================================================
// [LESSON 09] Monster Parent Startup (Uncomment during LESSON 09!)
// =========================================================================
/*
_maxh = 100;             // max red health points (child objects override this)
_h = _maxh;              // current red health points
max_shield = 0;          // max cyan Energy Shield (0 unless Aegis Guardian)
shield_hp = 0;           // current cyan Energy Shield HP

spd = 1.8;               // base move speed in pixels per step at 1x speed
bounty = 20;             // gold awarded to Core when player kills this monster
twr_dmg = 35;            // damage dealt to a blocking tower on melee touch
core_dmg = 40;           // damage dealt to Core if this monster reaches it

hit_flash = 0;           // 0..1 white/gold flash timer when hit by projectiles
is_slowed = false;       // true when standing inside any Frost Tower aura (0.60x spd)
killed_by_player = false;// true = defeated -> pay bounty; false = hit Core -> no gold
hit_cd = 0;              // cooldown (sec) between consecutive tower melee bites

cur_path = path_add();   // allocate dynamic A* path resource (must be deleted later!)
repath_cd = 0;           // frames remaining before recomputing mp_grid_path()
depth = -6;              // draw enemies above rocks (-2) & under towers (-10)
*/
