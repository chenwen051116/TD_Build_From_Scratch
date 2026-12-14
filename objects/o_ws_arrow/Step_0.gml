/// @description LESSON 06 — Arrow Homing Movement & Impact Damage.

// =========================================================================
// [LESSON 06] Arrow Flight Loop (Uncomment during LESSON 06!)
// =========================================================================
/*
// 1. Get scaled time; pause freezes arrow mid-air cleanly
var dt = ws_dt();
if (dt <= 0) exit;

// 2. If our target died before we arrived, vanish immediately
if (!instance_exists(target) || target._h <= 0) {
    instance_destroy();
    exit;
}

// 3. Steer toward target's live position every frame (homing missile!)
var dir = point_direction(x, y, target.x, target.y); // aim degrees to target
var step_dist = spd * dt;                            // px to fly this frame
image_angle = dir;                                   // point arrow forward

// 4. Hit check: use max(14, step_dist) so fast arrows never overshoot at 3x speed
if (point_distance(x, y, target.x, target.y) <= max(14, step_dist)) {
    ws_damage_monster(target, dmg, "arrow", owner_twr);
    instance_destroy();
} else {
    x += lengthdir_x(step_dist, dir); // advance horizontally along dir
    y += lengthdir_y(step_dist, dir); // advance vertically along dir
}
*/
