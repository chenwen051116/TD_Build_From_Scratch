/// @description LESSON 13 — Arc Chain Lightning Across 3+lv Nearby Enemies!

// =========================================================================
// [LESSON 13] Tesla Chain Lightning Loop (Uncomment during LESSON 13!)
// =========================================================================
/*
// 1. Run parent tower Step (handles 0-HP destruction)
event_inherited();

var dt = ws_dt();
if (dt <= 0) exit;

// 2. Update upgraded reload speed, range, damage & chain count
var info = ws_tower_info(o_ws_tesla);
rate = max(0.55, info.rate - lv * 0.14);
rng  = info.range + lv * 25;
dmg  = info.dmg + lv * 14;
max_chains = 3 + lv; // 3 jumps at Lv0 -> up to 6 jumps at Lv3!

// 3. Count down shock cooldown & search for initial target
timer = max(0, timer - dt);
if (timer <= 0) {
    var first = ws_find_target(x, y, rng, target_mode);
    if (first != noone) {
        var hit_ids = [first]; // list of monsters already zapped in this chain
        var pts = [{ x: x, y: y - 10 }, { x: first.x, y: first.y }]; // bolt vertices
        var cur_x = first.x;   // current arc endpoint X
        var cur_y = first.y;   // current arc endpoint Y

        // 4. Hop up to (max_chains - 1) additional times to closest unseen foe <= 150px
        repeat (max_chains - 1) {
            var next_m = noone; // closest next monster found this hop
            var best_d = 150;   // maximum lightning jump reach in pixels
            with (o_ws_mon_parent) {
                if (_h <= 0) continue;
                var d = point_distance(cur_x, cur_y, x, y);
                if (d < best_d) {
                    var seen = false; // prevent zapping the same monster twice
                    for (var j = 0; j < array_length(hit_ids); j++) {
                        if (hit_ids[j] == id) { seen = true; break; }
                    }
                    if (!seen) {
                        best_d = d;
                        next_m = id;
                    }
                }
            }
            if (next_m == noone) break; // no more nearby enemies to chain into
            array_push(hit_ids, next_m);
            array_push(pts, { x: next_m.x, y: next_m.y });
            cur_x = next_m.x;
            cur_y = next_m.y;
        }

        // 5. Draw electric polyline & apply "tesla" damage (+35% vs Cyan Shields!)
        ws_vfx_bolt(pts, make_color_rgb(100, 235, 255), 0.22);
        for (var i = 0; i < array_length(hit_ids); i++) {
            var m = hit_ids[i];
            if (instance_exists(m)) {
                ws_vfx_burst(m.x, m.y, 4, make_color_rgb(100, 235, 255), 35, 95, 0.22, 2);
                ws_damage_monster(m, dmg, "tesla", id);
            }
        }
        ws_sfx(lazer, 0.26, 90);
        timer = rate;
    }
}
*/
