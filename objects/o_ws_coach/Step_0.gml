/// @description PRE-ENABLED UI — Keyboard Shortcuts, Camera Shake & Live Goal Evaluation (safe before gameplay code is uncommented!).

// 1. Refresh Lesson 01..14 completion status & handle [G] Code Guide modal first
ws_guide_refresh_progress();
if (global.ws_guide_open) {
    ws_guide_step_input();
    exit;
}
if (keyboard_check_pressed(ord("G"))) {
    var req = ws_guide_stage_next_step(stage_num);
    var rng = ws_guide_stage_step_range(stage_num);
    ws_guide_open_step((req >= 0) ? req : rng.first_idx);
    exit;
}

// 2. Apply camera shake offset when global.ws_shake > 0 (Laser & Core damage)
if (global.ws_shake > 0.25) {
    var sh = round(global.ws_shake);
    camera_set_view_pos(view_camera[0], irandom_range(-sh, sh), irandom_range(-sh, sh));
} else {
    camera_set_view_pos(view_camera[0], 0, 0);
}

// 3. Utility shortcuts: [Space] Pause, [F] 1x/2x/3x speed, [F3] Paths, [M] Mute
if (keyboard_check_pressed(vk_space)) {
    global.ws_paused = !global.ws_paused;
    global.ws_stats.used_speed_or_pause = true;
}
if (keyboard_check_pressed(ord("F"))) {
    global.ws_speed = (global.ws_speed mod 3) + 1;
    global.ws_stats.used_speed_or_pause = true;
}
if (keyboard_check_pressed(vk_f3)) {
    global.ws_debug = !global.ws_debug;
    global.ws_stats.used_f3 = true;
}
if (keyboard_check_pressed(ord("M"))) {
    global.ws_muted = !global.ws_muted;
}

// 4. [N] Call next wave early in Stages 4..7 for a +$60 bonus
if (keyboard_check_pressed(ord("N")) && stage_num >= 4 && instance_exists(o_ws_spawner)) {
    with (o_ws_spawner) {
        if (variable_instance_exists(id, "all_waves_done") && variable_instance_exists(id, "waves")) {
            if (!all_waves_done && cur_wave < array_length(waves) - 1) {
                cur_wave += 1;
                spawned_in_wave = 0;
                spawn_timer = 0.2;
                global.ws_stats.called_wave = true;
                if (instance_exists(o_ws_core) && variable_instance_exists(o_ws_core, "money")) {
                    o_ws_core.money += 60;
                    ws_ui_call("ws_vfx_popup", [o_ws_core.x, o_ws_core.y - 24, "+$60 EARLY WAVE!", ws_col_gold()]);
                }
            }
        }
    }
}

// 5. [Q] Toggle Orbital Laser aiming reticle in Stage 7 (requires $120 & 0s CD)
var core_playing = (instance_exists(o_ws_core) && variable_instance_exists(o_ws_core, "game_state") && o_ws_core.game_state == "playing");
if (keyboard_check_pressed(ord("Q")) && stage_num == 7 && core_playing) {
    if (global.ws_laser_aim) {
        global.ws_laser_aim = false;
    } else if (variable_instance_exists(o_ws_core, "laser_cd") && o_ws_core.laser_cd <= 0 && o_ws_core.money >= 120) {
        global.ws_laser_aim = true;
        global.ws_selected_slot = -1;
    }
}

// 6. Inspector shortcuts when a tower is selected: [U] Upgrade, [T] Target, [X] Sell
if (instance_exists(global.ws_inspect)) {
    if (keyboard_check_pressed(ord("U")) && stage_num >= 5) {
        ws_ui_call("ws_upgrade_tower", [global.ws_inspect]);
    }
    if (keyboard_check_pressed(ord("T")) && variable_instance_exists(global.ws_inspect, "target_mode")) {
        global.ws_inspect.target_mode = (global.ws_inspect.target_mode + 1) mod 3;
    }
    if ((keyboard_check_pressed(ord("X")) || keyboard_check_pressed(vk_delete)) && stage_num >= 5) {
        ws_ui_call("ws_sell_tower", [global.ws_inspect]);
    }
}

// 7. [Esc] cancels Laser -> Build Slot -> Inspector -> or returns to Hub
if (keyboard_check_pressed(vk_escape)) {
    if (global.ws_laser_aim) {
        global.ws_laser_aim = false;
    } else if (global.ws_selected_slot != -1) {
        global.ws_selected_slot = -1;
    } else if (global.ws_inspect != noone) {
        global.ws_inspect = noone;
    } else {
        ws_ui_goto_stage(0);
        exit;
    }
}

// 8. Stage 1 has no o_ws_builder yet, so allow clicking pre-placed towers directly
if (stage_num == 1 && mouse_check_button_pressed(mb_left)) {
    var gui_my = device_mouse_y_to_gui(0);
    if (gui_my > 80 && gui_my < 620) {
        var clicked = instance_position(mouse_x, mouse_y, o_ws_tower_parent);
        global.ws_inspect = clicked;
        if (clicked != noone && clicked.object_index == o_ws_archer) {
            global.ws_stats.inspected_tower = true;
        }
    }
}

// 9. Update the 3 Coach Checklist Goals for the active stage (0..2)
var wave_win = (instance_exists(o_ws_core) && variable_instance_exists(o_ws_core, "game_state") && o_ws_core.game_state == "victory");
var sp_wave = 0;
if (instance_exists(o_ws_spawner)) {
    var sp0 = instance_find(o_ws_spawner, 0);
    if (variable_instance_exists(sp0, "cur_wave")) sp_wave = sp0.cur_wave;
}

switch (stage_num) {
    case 1:
        goal_done[0] = (global.ws_stats.gold_ticks >= 2);
        goal_done[1] = (global.ws_stats.dummies_hit >= 2);
        goal_done[2] = global.ws_stats.inspected_tower;
        break;
    case 2:
        goal_done[0] = instance_exists(o_ws_gold);
        goal_done[1] = instance_exists(o_ws_archer);
        goal_done[2] = (global.ws_stats.dummies_hit >= 4);
        break;
    case 3:
        goal_done[0] = global.ws_stats.used_f3;
        goal_done[1] = (global.ws_stats.towers_built >= 2);
        goal_done[2] = wave_win;
        break;
    case 4:
        goal_done[0] = global.ws_stats.used_speed_or_pause;
        goal_done[1] = (global.ws_stats.called_wave || sp_wave >= 1 || wave_win);
        goal_done[2] = wave_win;
        break;
    case 5:
        goal_done[0] = global.ws_stats.used_upgrade;
        goal_done[1] = global.ws_stats.used_phalanx;
        goal_done[2] = wave_win;
        break;
    case 6:
        goal_done[0] = global.ws_stats.used_shatter;
        goal_done[1] = global.ws_stats.used_tesla_shield;
        goal_done[2] = wave_win;
        break;
    case 7:
        goal_done[0] = (global.ws_stats.towers_built >= 3 && global.ws_stats.used_upgrade);
        goal_done[1] = global.ws_stats.used_laser;
        goal_done[2] = wave_win;
        break;
}

// 10. Stages 1-2 have no enemy waves -> trigger Victory once all 3 Sandbox goals finish
if ((stage_num == 1 || stage_num == 2) && core_playing) {
    if (goal_done[0] && goal_done[1] && goal_done[2]) {
        var rdt = min(0.05, delta_time / 1000000.0);
        sandbox_win_delay -= rdt;
        if (sandbox_win_delay <= 0) {
            o_ws_core.game_state = "victory";
            global.ws_stage_done[stage_num] = true;
            ws_ui_call("ws_sfx", [moneysound, 0.5, 200]);
        }
    }
}
