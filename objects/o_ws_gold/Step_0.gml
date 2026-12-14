/// @description LESSON 04 — Gold Mine Countdown & +$25 Payout!

// =========================================================================
// [LESSON 04] Gold Mine Income Loop (Uncomment during LESSON 04!)
// =========================================================================
/*
// 1. Run parent Step (checks HP <= 0 -> destroy if attacked by enemies)
event_inherited();

// 2. Get scaled time; stop if paused/game over or Core is missing
var dt = ws_dt(); // seconds this frame scaled by 1x/2x/3x speed
if (dt <= 0 || !instance_exists(o_ws_core)) exit;

// 3. Recompute faster rate & bigger payout whenever tower upgrades (lv 1..3)
var info = ws_tower_info(o_ws_gold);
rate = max(0.8, info.rate - lv * 0.25); // 0.25s faster per level (min 0.8s)
payout = info.dmg + lv * 12;            // +$12 extra gold per upgrade level

// 4. Count down timer; when <= 0, pay gold into Core & spawn golden VFX!
timer -= dt;
if (timer <= 0) {
    timer += rate;                  // keep fractional remainder for steady rhythm
    o_ws_core.money += payout;      // add earned gold to the shared Core wallet
    global.ws_stats.gold_ticks += 1;// track Coach goal progress

    ws_vfx_popup(x, y - 24, "+$" + string(payout), ws_col_gold());
    ws_vfx_burst(x, y - 10, 4, ws_col_gold(), 25, 65, 0.25, 2);
    ws_sfx(moneysound, 0.25, 160);
}
*/
