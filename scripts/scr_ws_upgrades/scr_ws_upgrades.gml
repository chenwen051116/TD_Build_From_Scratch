/// @description LESSON 11 — Tower Upgrades (Lv 1-3) & 60% Gold Sell Refund.

// =========================================================================
// [LESSON 11] Tower Upgrades (Lv 1-3) & 60% Gold Sell Refund
// Uncomment lines below during LESSON 11!
// =========================================================================
/*
// Upgrades tower twr by +1 level (max Lv 3), healing it to full & boosting max HP
function ws_upgrade_tower(twr) {
    if (!instance_exists(twr) || !instance_exists(o_ws_core)) return false;
    if (!variable_instance_exists(twr, "lv")) return false;
    if (twr.lv >= 3) return false; // already at max level 3

    // 1. Compute upgrade cost: base upg_cost + $40 per existing upgrade
    var info = ws_tower_info(twr.object_index);
    var price = info.upg_cost + twr.lv * 40;
    if (o_ws_core.money < price) return false;

    // 2. Pay gold, bump lv, and record spent total for 60% Sell calculation
    o_ws_core.money -= price;
    twr.lv += 1;
    twr.total_invested += price;

    // 3. Fortress Walls gain +250 HP/lv; other towers gain +50 HP/lv (full heal!)
    var hp_gain = (twr.object_index == o_ws_wall) ? 250 : 50;
    twr.max_hp += hp_gain;
    twr.cur_hp = twr.max_hp;

    // 4. Mark Coach goal + play golden ring, LV! popup & coin sound
    global.ws_stats.used_upgrade = true;
    ws_vfx_ring(twr.x, twr.y, 8, 42, make_color_rgb(245, 196, 81), 0.35, 2);
    ws_vfx_popup(twr.x, twr.y - 20, "LV " + string(twr.lv) + "!", make_color_rgb(245, 196, 81));
    ws_sfx(moneysound, 0.35, 60);
    return true;
}

// Sells tower twr, refunding 60% of total_invested back into o_ws_core.money
function ws_sell_tower(twr) {
    if (!instance_exists(twr) || !instance_exists(o_ws_core)) return;
    if (!variable_instance_exists(twr, "total_invested")) return;

    // 1. Refund 60% of build + all upgrades spent on this tower
    var refund = round(twr.total_invested * 0.60);
    o_ws_core.money += refund;
    ws_vfx_popup(twr.x, twr.y - 16, "+$" + string(refund), make_color_rgb(245, 196, 81));
    ws_vfx_burst(twr.x, twr.y, 8, make_color_rgb(245, 196, 81), 30, 90, 0.3, 3);
    ws_sfx(moneysound, 0.3, 60);

    // 2. Clear Inspector panel if this tower was selected, then destroy instance
    if (global.ws_inspect == twr) {
        global.ws_inspect = noone;
    }
    instance_destroy(twr);
}
*/
