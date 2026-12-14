/// @description PRE-ENABLED UI — Full HUD: Top Status Bar, Hotbar, Inspector, Coach Card & Victory Modal.

// Mouse position in GUI space (ui_mx/ui_my disabled while [G] Code Guide modal is open)
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var ui_mx = global.ws_guide_open ? -999 : mx;
var ui_my = global.ws_guide_open ? -999 : my;

// 1. TOP STATUS BAR (y = 8..74): Stage title, $Money, Core HP, Speed/Pause/Hub buttons
ws_draw_panel(12, 8, 1012, 74, ws_col_panel(), ws_col_cyan(), 0.94);
ws_draw_text(24, 16, stage_cfg.title, ws_col_cyan(), 0.96, fa_left, fa_top);
ws_draw_text(24, 42, stage_cfg.concept, ws_col_muted(), 0.75, fa_left, fa_top);

var has_core_money = (instance_exists(o_ws_core) && variable_instance_exists(o_ws_core, "money"));
if (has_core_money) {
    ws_draw_text(448, 20, "$" + string(o_ws_core.money), ws_col_gold(), 1.05, fa_left, fa_top);
    if (stage_num >= 3 && variable_instance_exists(o_ws_core, "cur_hp")) {
        var hp_r = o_ws_core.cur_hp / max(1, o_ws_core.max_hp);
        var hp_c = (hp_r > 0.5) ? ws_col_emerald() : ((hp_r > 0.25) ? ws_col_gold() : ws_col_red());
        ws_draw_text(448, 46, "CORE HP: " + string(o_ws_core.cur_hp) + "/" + string(o_ws_core.max_hp), hp_c, 0.76, fa_left, fa_top);
        ws_draw_bar(584, 48, 118, 12, hp_r, hp_c, make_color_rgb(12, 16, 24), ws_col_muted());
    } else {
        ws_draw_text(448, 46, "TRAINING SANDBOX", ws_col_emerald(), 0.74, fa_left, fa_top);
    }
} else {
    // Before Lesson 03 Core is implemented, point directly to the next Lesson to code!
    var gsteps = ws_guide_get_steps();
    var gnext = gsteps[ws_guide_next_step()];
    ws_draw_text(448, 20, "$--", ws_col_muted(), 1.0, fa_left, fa_top);
    ws_draw_text(448, 46, "NEXT: " + gnext.tag + " " + gnext.short_title + " [G]", ws_col_gold(), 0.70, fa_left, fa_top);
}

// Top-right HUD control buttons (Speed, Pause, Reset, Hub, Prev/Next Stage, Paths)
if (ws_draw_button(716, 16, 774, 42, string(global.ws_speed) + "x [F]", ws_col_cyan(), true, ui_mx, ui_my, 0.74)) {
    global.ws_speed = (global.ws_speed mod 3) + 1;
    global.ws_stats.used_speed_or_pause = true;
}
if (ws_draw_button(780, 16, 854, 42, global.ws_paused ? "RESUME" : "PAUSE", global.ws_paused ? ws_col_gold() : ws_col_emerald(), true, ui_mx, ui_my, 0.72)) {
    global.ws_paused = !global.ws_paused;
    global.ws_stats.used_speed_or_pause = true;
}
if (ws_draw_button(860, 16, 930, 42, "RESET", ws_col_muted(), true, ui_mx, ui_my, 0.72)) {
    ws_ui_goto_stage(stage_num);
}
if (ws_draw_button(936, 16, 1002, 42, "HUB", ws_col_cyan(), true, ui_mx, ui_my, 0.74)) {
    ws_ui_goto_stage(0);
}

if (ws_draw_button(716, 46, 774, 68, "< PREV", ws_col_muted(), stage_num > 1, ui_mx, ui_my, 0.66)) {
    ws_ui_goto_stage(stage_num - 1);
}
if (ws_draw_button(780, 46, 844, 68, "NEXT >", ws_col_gold(), stage_num < 7, ui_mx, ui_my, 0.66)) {
    ws_ui_goto_stage(stage_num + 1);
}
if (ws_draw_button(850, 46, 930, 68, global.ws_debug ? "PATHS ON" : "PATHS [F3]", ws_col_cyan(), true, ui_mx, ui_my, 0.62)) {
    global.ws_debug = !global.ws_debug;
    global.ws_stats.used_f3 = true;
}
if (instance_exists(o_ws_spawner)) {
    var sp = instance_find(o_ws_spawner, 0);
    if (variable_instance_exists(sp, "waves")) {
        var tot_w = array_length(sp.waves);
        var cur_w = min(tot_w, sp.cur_wave + 1);
        ws_draw_text(969, 57, "W " + string(cur_w) + "/" + string(tot_w), ws_col_text(), 0.74, fa_center, fa_middle);
    } else {
        ws_draw_text(969, 57, "W --", ws_col_muted(), 0.74, fa_center, fa_middle);
    }
}

// 2. BOTTOM-LEFT TOWER INSPECTOR OR BUILD HOTBAR (x = 12..640, y = 632..756)
var unlocked = stage_cfg.unlocked_towers;
ws_draw_panel(12, 632, 640, 756, ws_col_panel(), ws_col_cyan(), 0.94);

if (instance_exists(global.ws_inspect)) {
    // 2A. Inspector view when a placed tower is clicked
    var tw = global.ws_inspect;
    var inf = ws_ui_tower_meta(tw.object_index);
    var tw_lv = variable_instance_exists(tw, "lv") ? tw.lv : 0;
    var tw_chp = variable_instance_exists(tw, "cur_hp") ? string(tw.cur_hp) : "--";
    var tw_mhp = variable_instance_exists(tw, "max_hp") ? string(tw.max_hp) : "--";
    ws_draw_text(24, 642, inf.name + "  (Lv " + string(tw_lv) + "/3)", inf.col, 0.95, fa_left, fa_top);
    ws_draw_text(24, 666, "HP: " + tw_chp + "/" + tw_mhp + "   " + inf.desc, ws_col_text(), 0.74, fa_left, fa_top);

    var target_names = ["Nearest", "Strongest", "Closest Core"];
    if ((tw.object_index == o_ws_archer || tw.object_index == o_ws_cannon || tw.object_index == o_ws_tesla) && variable_instance_exists(tw, "target_mode")) {
        if (ws_draw_button(24, 700, 178, 740, "Target: " + target_names[tw.target_mode] + " [T]", ws_col_cyan(), true, ui_mx, ui_my, 0.68)) {
            tw.target_mode = (tw.target_mode + 1) mod 3;
        }
    }

    // Show Upgrade & Sell buttons once Lesson 11 (scr_ws_upgrades) is uncommented
    if (stage_num >= 5 && ws_ui_has_fn("ws_upgrade_tower")) {
        var u_cost = inf.upg_cost + tw_lv * 40;
        var can_u = (tw_lv < 3 && has_core_money && o_ws_core.money >= u_cost);
        var u_lbl = (tw_lv >= 3) ? "MAX LV" : ("UPGRADE [U] $" + string(u_cost));
        if (ws_draw_button(188, 700, 368, 740, u_lbl, ws_col_gold(), can_u, ui_mx, ui_my, 0.74)) {
            ws_ui_call("ws_upgrade_tower", [tw]);
        }

        var tw_inv = variable_instance_exists(tw, "total_invested") ? tw.total_invested : inf.cost;
        var ref = round(tw_inv * 0.60);
        if (ws_draw_button(378, 700, 520, 740, "SELL [X] +$" + string(ref), ws_col_red(), true, ui_mx, ui_my, 0.74)) {
            ws_ui_call("ws_sell_tower", [tw]);
        }
    }

    if (ws_draw_button(530, 700, 628, 740, "CLOSE", ws_col_muted(), true, ui_mx, ui_my, 0.72)) {
        global.ws_inspect = noone;
    }
} else if (array_length(unlocked) == 0) {
    // 2B. Stage 1 Sandbox banner (no tower building yet; just watch & inspect)
    ws_draw_text(24, 650, "WATCH & LEARN (STAGE 1)", ws_col_gold(), 0.92, fa_left, fa_top);
    ws_draw_text(24, 680, stage_cfg.tip, ws_col_text(), 0.80, fa_left, fa_top);
    ws_draw_text(24, 712, "Click the Archer Tower on the grass to see its attack range circle!", ws_col_cyan(), 0.76, fa_left, fa_top);
} else {
    // 2C. Stage 2..7 Hotbar slots [1..6] + Stage 7 [Q] Orbital Laser button
    ws_draw_text(24, 640, "BUILD TOWERS (Press [1-" + string(array_length(unlocked)) + "] or Click Slot, Right-Click to Cancel):", ws_col_muted(), 0.74, fa_left, fa_top);
    var slot_w = 88;
    var slot_h = 80;
    for (var s = 0; s < array_length(unlocked); s++) {
        var tobj = unlocked[s];
        var tinf = ws_ui_tower_meta(tobj);
        var sx1 = 22 + s * (slot_w + 8);
        var sy1 = 666;
        var sx2 = sx1 + slot_w;
        var sy2 = sy1 + slot_h;
        var can_afford = has_core_money && (o_ws_core.money >= tinf.cost);
        var is_sel = (global.ws_selected_slot == s);
        var brd = is_sel ? ws_col_gold() : (can_afford ? tinf.col : ws_col_muted());
        var bg = is_sel ? make_color_rgb(44, 58, 86) : ws_col_panel();

        ws_draw_panel(sx1, sy1, sx2, sy2, bg, brd, 0.95);
        ws_draw_text(sx1 + 6, sy1 + 6, "[" + string(s + 1) + "]", ws_col_gold(), 0.70, fa_left, fa_top);
        ws_draw_text((sx1 + sx2) * 0.5, sy1 + 36, tinf.short_name, can_afford ? c_white : ws_col_muted(), 0.82, fa_center, fa_middle);
        ws_draw_text((sx1 + sx2) * 0.5, sy2 - 14, "$" + string(tinf.cost), can_afford ? ws_col_gold() : ws_col_red(), 0.76, fa_center, fa_middle);

        if (ui_mx >= sx1 && ui_mx <= sx2 && ui_my >= sy1 && ui_my <= sy2 && mouse_check_button_pressed(mb_left)) {
            if (is_sel) {
                global.ws_selected_slot = -1;
            } else {
                global.ws_selected_slot = s;
                global.ws_laser_aim = false;
            }
        }
    }

    if (stage_num == 7 && has_core_money && variable_instance_exists(o_ws_core, "laser_cd")) {
        var cd = ceil(o_ws_core.laser_cd);
        var ready = (o_ws_core.laser_cd <= 0 && o_ws_core.money >= 120);
        if (ws_draw_button(598, 666, 634, 746, (cd > 0) ? (string(cd) + "s") : "[Q]", global.ws_laser_aim ? ws_col_gold() : ws_col_cyan(), ready, ui_mx, ui_my, 0.72)) {
            global.ws_laser_aim = !global.ws_laser_aim;
            global.ws_selected_slot = -1;
        }
    }
}

// 3. BOTTOM-RIGHT LIVE COACH CARD (x = 652..1012, y = 632..756)
ws_draw_panel(652, 632, 1012, 756, ws_col_panel(), ws_col_gold(), 0.94);
var req = ws_guide_stage_next_step(stage_num); // -1 once all lessons for this Stage are active
var rng = ws_guide_stage_step_range(stage_num);
ws_draw_text(664, 641, "STAGE " + string(stage_num) + "  |  LESSONS " + string(ws_guide_done_count()) + "/14", ws_col_cyan(), 0.72, fa_left, fa_top);
if (ws_draw_button(882, 638, 1004, 662, "CODE GUIDE [G]", ws_col_gold(), true, ui_mx, ui_my, 0.64)) {
    ws_guide_open_step((req >= 0) ? req : rng.first_idx);
}

if (req >= 0) {
    // Guide mode: tell learner the next Lessons/NN folder to uncomment
    var req_st = ws_guide_get_steps()[req];
    ws_draw_text(664, 672, "NEXT FOLDER: Lessons/" + req_st.folder, ws_col_gold(), 0.74, fa_left, fa_top);
    ws_draw_text(664, 698, req_st.tag + " (" + string(array_length(req_st.files)) + " file(s)): " + req_st.short_title, ws_col_cyan(), 0.68, fa_left, fa_top);
    ws_draw_text(664, 726, "Uncomment ALL files in that folder! [Press G]", ws_col_text(), 0.68, fa_left, fa_top);
} else {
    // Play mode: show live 3-goal checklist for this Stage
    for (var g = 0; g < 3; g++) {
        var done = goal_done[g];
        var gy = 668 + g * 22;
        ws_draw_text(664, gy, done ? "[OK]" : "[  ]", done ? ws_col_emerald() : ws_col_muted(), 0.75, fa_left, fa_top);
        ws_draw_text(704, gy, stage_cfg.goals[g], done ? ws_col_emerald() : ws_col_text(), 0.74, fa_left, fa_top);
    }
    ws_draw_text(664, 736, stage_cfg.tip, ws_col_gold(), 0.64, fa_left, fa_top);
}

// 4. VICTORY / DEFEAT MODAL OVERLAY (shown when game_state != "playing")
if (instance_exists(o_ws_core) && variable_instance_exists(o_ws_core, "game_state") && o_ws_core.game_state != "playing") {
    draw_set_alpha(0.62);
    draw_set_color(c_black);
    draw_rectangle(0, 0, 1024, 768, false);
    draw_set_alpha(1);

    var is_win = (o_ws_core.game_state == "victory");
    var m_col = is_win ? ws_col_emerald() : ws_col_red();
    ws_draw_panel(262, 224, 762, 500, ws_col_panel(), m_col, 0.98);

    ws_draw_text(512, 260, is_win ? ("LESSON " + string(stage_num) + " COMPLETE!") : "CORE DESTROYED!", m_col, 1.5, fa_center, fa_top);
    ws_draw_text(512, 314, is_win ? ("Awesome job! You mastered: " + stage_cfg.concept) : "Tip: " + stage_cfg.tip, ws_col_text(), 0.82, fa_center, fa_top);

    if (stage_num < 7 && is_win) {
        if (ws_draw_button(302, 396, 502, 448, "NEXT LESSON >", ws_col_emerald(), true, ui_mx, ui_my, 0.92)) {
            ws_ui_goto_stage(stage_num + 1);
        }
        if (ws_draw_button(522, 396, 722, 448, "BACK TO HUB", ws_col_cyan(), true, ui_mx, ui_my, 0.90)) {
            ws_ui_goto_stage(0);
        }
    } else {
        if (ws_draw_button(302, 396, 502, 448, "TRY AGAIN", ws_col_gold(), true, ui_mx, ui_my, 0.92)) {
            ws_ui_goto_stage(stage_num);
        }
        if (ws_draw_button(522, 396, 722, 448, "BACK TO HUB", ws_col_cyan(), true, ui_mx, ui_my, 0.90)) {
            ws_ui_goto_stage(0);
        }
    }
}

// 5. Render interactive [G] Code Guide modal on top of everything if open
if (global.ws_guide_open) {
    ws_guide_draw_modal(mx, my);
}
