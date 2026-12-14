/// @description LESSON 05 — Target Finding & Unified Synergy Damage (Frost Shatter + Energy Shields).
/// EVERYTHING IS COMMENTED OUT BEFORE LESSON 05. Remove /* and */ during LESSON 05!

// =========================================================================
// [LESSON 05] Target Finding & Unified Damage (Uncomment during LESSON 05!)
// =========================================================================
/*
// Finds the best living target within rng pixels of (tx, ty).
// mode: 0 = Nearest to tower, 1 = Strongest (_h + shield), 2 = Closest to Core
function ws_find_target(tx, ty, rng, mode) {
    var best = noone; // winning target instance id so far
    var best_score = (mode == 1) ? -1 : 1000000; // highest for Strongest, lowest else

    // 1. Priority pass: scan all living Monsters (o_ws_mon_parent children)
    with (o_ws_mon_parent) {
        if (!variable_instance_exists(id, "_h") || _h <= 0) continue;
        var dist = point_distance(tx, ty, x, y); // distance from tower in pixels
        if (dist > rng) continue;                // ignore enemies outside tower range

        var sc = dist; // default score = distance from tower
        if (mode == 1) {
            sc = _h + shield_hp;                 // Strongest = most total HP + shield
            if (sc > best_score) { best_score = sc; best = id; }
        } else if (mode == 2 && instance_exists(o_ws_core)) {
            sc = point_distance(x, y, o_ws_core.x, o_ws_core.y); // closest to Core
            if (sc < best_score) { best_score = sc; best = id; }
        } else {
            if (sc < best_score) { best_score = sc; best = id; }
        }
    }

    // 2. Fallback pass: if no real monster is in range, shoot Stage 1-2 Training Dummies
    if (best == noone) {
        with (o_ws_dummy) {
            if (!variable_instance_exists(id, "_h") || _h <= 0) continue;
            var dist = point_distance(tx, ty, x, y);
            if (dist <= rng && dist < best_score) {
                best_score = dist;
                best = id;
            }
        }
    }

    return best;
}

// Applies amt damage of type kind ("arrow", "cannon", "tesla", "laser") to monster mon
function ws_damage_monster(mon, amt, kind, src_twr) {
    if (!instance_exists(mon) || !variable_instance_exists(mon, "_h") || mon._h <= 0) return;

    var final_dmg = amt;        // damage after elemental combo multipliers
    var label_col = c_white;    // floating damage popup text color

    // Combo 1: FROST SHATTER — Cannon deals +25% bonus damage to Frost-slowed monsters!
    if (kind == "cannon" && mon.is_slowed) {
        final_dmg = round(final_dmg * 1.25);
        label_col = make_color_rgb(100, 235, 255);
        global.ws_stats.used_shatter = true;
        ws_vfx_popup(mon.x, mon.y - 22, "SHATTER!", label_col);
    }

    // Combo 2: ENERGY SHIELD — Arrows deal 0.50x to Shields, Tesla deals 1.35x!
    if (mon.shield_hp > 0) {
        var shield_dmg = final_dmg;
        if (kind == "arrow") {
            shield_dmg = max(1, round(final_dmg * 0.50)); // Arrows resisted by Shields
        } else if (kind == "tesla") {
            shield_dmg = round(final_dmg * 1.35);         // Tesla melts Energy Shields!
            global.ws_stats.used_tesla_shield = true;
        }

        var absorbed = min(mon.shield_hp, shield_dmg); // shield absorbs up to its HP
        mon.shield_hp -= absorbed;
        var leftover = max(0, shield_dmg - absorbed);  // overflow spills into red HP
        mon._h -= leftover;
        ws_vfx_popup(mon.x, mon.y - 8, "-" + string(absorbed) + " SHD", make_color_rgb(100, 235, 255));
    } else {
        mon._h -= final_dmg;
        ws_vfx_popup(mon.x, mon.y - 8, "-" + string(round(final_dmg)), label_col);
    }

    mon.hit_flash = 1.0; // trigger bright gold/white hit flash in monster Draw_0
}
*/
