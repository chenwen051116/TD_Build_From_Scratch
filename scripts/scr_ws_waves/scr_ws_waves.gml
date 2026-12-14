/// @description LESSON 10 — Check Core Defeat (0 HP) & Wave Victory Rules.

// =========================================================================
// [LESSON 10] Match Victory / Defeat Check (Remove /* below and */ at bottom!)
// =========================================================================
/*
// Called each frame by o_ws_core Step once Lesson 10 is uncommented
function ws_check_match_result() {
    if (!instance_exists(o_ws_core) || !variable_instance_exists(o_ws_core, "game_state")) return;
    if (o_ws_core.game_state != "playing") return;

    // 1. Defeat rule: Core hit points reached 0
    if (o_ws_core.cur_hp <= 0) {
        o_ws_core.cur_hp = 0;
        o_ws_core.game_state = "defeat";
        ws_sfx(notice, 0.55, 150);
        return;
    }

    // 2. Victory rule: every spawner finished all waves AND 0 monsters remain alive
    if (global.ws_stage >= 3 && instance_exists(o_ws_spawner) && !instance_exists(o_ws_mon_parent)) {
        var all_done = true; // assume done until any spawner disagrees
        with (o_ws_spawner) {
            if (!variable_instance_exists(id, "all_waves_done") || !all_waves_done) all_done = false;
        }
        if (all_done) {
            o_ws_core.game_state = "victory";
            global.ws_stage_done[global.ws_stage] = true; // mark stage cleared on Hub!
            ws_sfx(moneysound, 0.55, 200);
        }
    }
}
*/
