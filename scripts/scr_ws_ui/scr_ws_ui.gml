/// @description PRE-ENABLED UI FRAMEWORK — Colors, panels, buttons & safe fallbacks before lesson scripts are coded!
/// All HUD/Menu/Grid visuals work immediately from Lesson 00. Once you uncomment lesson folders in order (01..14),
/// this UI automatically switches over to your newly implemented functions!

// =========================================================================
// 1. UI COLOR PALETTE (shared dark-mode theme colors)
// =========================================================================
function ws_col_bg()      { return make_color_rgb(16, 22, 34); }   // deep navy background
function ws_col_panel()   { return make_color_rgb(24, 32, 48); }   // card / HUD panel fill
function ws_col_cyan()    { return make_color_rgb(76, 201, 240); } // electric cyan accent
function ws_col_gold()    { return make_color_rgb(245, 196, 81); } // gold money / highlight
function ws_col_emerald() { return make_color_rgb(56, 211, 159); } // emerald victory / HP ok
function ws_col_red()     { return make_color_rgb(242, 95, 92); }  // coral red danger / sell
function ws_col_text()    { return make_color_rgb(235, 242, 250); }// bright readable body text
function ws_col_muted()   { return make_color_rgb(142, 160, 184); }// dimmed subtitle text

// =========================================================================
// 2. REUSABLE UI DRAWING PRIMITIVES (Panels, Health Bars, Text, Buttons)
// =========================================================================
// Draw a rounded UI panel with translucent background + crisp 1px colored border
function ws_draw_panel(x1, y1, x2, y2, bg_col, border_col, alpha_val) {
    draw_set_alpha(alpha_val);
    draw_set_color(bg_col);
    draw_roundrect_ext(x1, y1, x2, y2, 10, 10, false);
    draw_set_alpha(1);
    draw_set_color(border_col);
    draw_roundrect_ext(x1, y1, x2, y2, 10, 10, true);
    draw_set_color(c_white);
}

// Draw a 0..1 progress or health bar at (bx, by) of size (bw x bh)
function ws_draw_bar(bx, by, bw, bh, ratio, fill_col, bg_col, border_col) {
    var r = clamp(ratio, 0, 1); // keep ratio safely between 0.0 and 1.0
    draw_set_color(bg_col);
    draw_rectangle(bx, by, bx + bw, by + bh, false);
    if (r > 0) {
        draw_set_color(fill_col);
        draw_rectangle(bx + 1, by + 1, bx + 1 + max(0, (bw - 2) * r), by + bh - 1, false);
    }
    draw_set_color(border_col);
    draw_rectangle(bx, by, bx + bw, by + bh, true);
    draw_set_color(c_white);
}

// Draw scaled text with a 1px black drop-shadow, then reset alignment & color
function ws_draw_text(tx, ty, str, col, sc, halign, valign) {
    draw_set_halign(halign);
    draw_set_valign(valign);
    draw_set_color(c_black);
    draw_text_transformed(tx + 1, ty + 1, str, sc, sc, 0);
    draw_set_color(col);
    draw_text_transformed(tx, ty, str, sc, sc, 0);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// Draw an interactive button; returns true on the exact frame user Left-clicks it
function ws_draw_button(x1, y1, x2, y2, label, accent_col, enabled, mx, my, sc) {
    var hover = enabled && (mx >= x1 && mx <= x2 && my >= y1 && my <= y2); // mouse inside?
    var bg = enabled ? (hover ? make_color_rgb(38, 52, 76) : make_color_rgb(26, 36, 54)) : make_color_rgb(20, 25, 36);
    var brd = enabled ? accent_col : make_color_rgb(60, 72, 92);
    var txt_col = enabled ? c_white : ws_col_muted();

    ws_draw_panel(x1, y1, x2, y2, bg, brd, 0.95);
    ws_draw_text((x1 + x2) * 0.5, (y1 + y2) * 0.5, label, txt_col, sc, fa_center, fa_middle);
    return hover && mouse_check_button_pressed(mb_left);
}

// =========================================================================
// 3. SAFE LESSON-BRIDGING HELPERS (Detect & Call Lesson Code Safely!)
// =========================================================================
/// @function ws_ui_has_fn
/// @desc Returns true if gameplay function fn_name has already been implemented/uncommented by the learner.
function ws_ui_has_fn(fn_name) {
    // Top-level functions in GameMaker scripts live in global scope once compiled
    if (variable_global_exists(fn_name)) {
        return is_callable(variable_global_get(fn_name));
    }
    var idx = asset_get_index(fn_name);
    return (idx != -1 && script_exists(idx));
}

/// @function ws_ui_call
/// @desc Safely calls a gameplay function by name if defined; returns undefined if still commented out.
function ws_ui_call(fn_name, args_arr = []) {
    var fn = undefined; // function handle if found, else stays undefined
    if (variable_global_exists(fn_name)) {
        var gfn = variable_global_get(fn_name);
        if (is_callable(gfn)) fn = gfn;
    } else {
        var idx = asset_get_index(fn_name);
        if (idx != -1 && script_exists(idx)) fn = idx;
    }
    if (is_undefined(fn)) return undefined; // safe no-op while lesson is still commented!

    // Forward 0..5 positional arguments to the target gameplay function
    switch (array_length(args_arr)) {
        case 0: return fn();
        case 1: return fn(args_arr[0]);
        case 2: return fn(args_arr[0], args_arr[1]);
        case 3: return fn(args_arr[0], args_arr[1], args_arr[2]);
        case 4: return fn(args_arr[0], args_arr[1], args_arr[2], args_arr[3]);
        default: return fn(args_arr[0], args_arr[1], args_arr[2], args_arr[3], args_arr[4]);
    }
}

// =========================================================================
// 4. PRE-LESSON BOOTSTRAP & UI METADATA FALLBACKS
// =========================================================================
/// @function ws_ui_ensure_globals
/// @desc Guarantees UI globals exist even before Lesson 01 scr_ws_config is implemented.
function ws_ui_ensure_globals() {
    display_set_gui_size(1024, 768);
    // Match & HUD state globals (safe defaults before Lesson 01 initializes them)
    if (!variable_global_exists("ws_speed"))         global.ws_speed = 1;
    if (!variable_global_exists("ws_paused"))        global.ws_paused = false;
    if (!variable_global_exists("ws_muted"))         global.ws_muted = false;
    if (!variable_global_exists("ws_debug"))         global.ws_debug = false;
    if (!variable_global_exists("ws_grid"))          global.ws_grid = noone;
    if (!variable_global_exists("ws_stage"))         global.ws_stage = 0;
    if (!variable_global_exists("ws_stage_done"))    global.ws_stage_done = array_create(8, false);
    if (!variable_global_exists("ws_selected_slot")) global.ws_selected_slot = -1;
    if (!variable_global_exists("ws_inspect"))       global.ws_inspect = noone;
    if (!variable_global_exists("ws_laser_aim"))     global.ws_laser_aim = false;
    if (!variable_global_exists("ws_shake"))         global.ws_shake = 0;

    // Interactive [G] Code Guide state globals (indices 1..14 track Lesson 01..14)
    if (!variable_global_exists("ws_guide_open"))    global.ws_guide_open = false;
    if (!variable_global_exists("ws_guide_step"))    global.ws_guide_step = 0;
    if (!variable_global_exists("ws_guide_file"))    global.ws_guide_file = 0;
    if (!variable_global_exists("ws_guide_scroll"))  global.ws_guide_scroll = 0;
    if (!variable_global_exists("ws_step_done"))     global.ws_step_done = array_create(15, false);
    if (!variable_global_exists("ws_step_manual"))   global.ws_step_manual = array_create(15, false);
    if (!variable_global_exists("ws_guide_data"))    global.ws_guide_data = undefined;

    if (!variable_global_exists("ws_stats")) {
        global.ws_stats = {
            gold_ticks: 0, dummies_hit: 0, towers_built: 0,
            used_speed_or_pause: false, used_upgrade: false, used_phalanx: false,
            used_shatter: false, used_tesla_shield: false, used_laser: false,
            used_f3: false, inspected_tower: false, called_wave: false
        };
    }
}

/// @function ws_ui_tower_meta
/// @desc Reads ws_tower_info() once implemented; falls back to UI display cards before Lesson 01.
function ws_ui_tower_meta(obj) {
    // Delegate to learner's real ws_tower_info() as soon as Lesson 01 is uncommented!
    var live = ws_ui_call("ws_tower_info", [obj]);
    if (is_struct(live)) return live;

    switch (obj) {
        case o_ws_gold:   return { name: "Gold Mine",     short_name: "Gold",   cost: 100, upg_cost: 100, range: 0,   desc: "L04: Earns +$25 every 2.2s.", col: ws_col_gold() };
        case o_ws_archer: return { name: "Archer Tower",  short_name: "Archer", cost: 120, upg_cost: 120, range: 230, desc: "L06: Homing arrows.", col: ws_col_emerald() };
        case o_ws_wall:   return { name: "Fortress Wall", short_name: "Wall",   cost: 75,  upg_cost: 80,  range: 0,   desc: "L11: Blocks monsters (+Phalanx).", col: ws_col_muted() };
        case o_ws_frost:  return { name: "Frost Tower",   short_name: "Frost",  cost: 160, upg_cost: 150, range: 145, desc: "L12: 40% Slow + Shatter combo.", col: ws_col_cyan() };
        case o_ws_cannon: return { name: "Cannon Tower",  short_name: "Cannon", cost: 220, upg_cost: 200, range: 260, desc: "L12: Splash (+25% vs chilled).", col: make_color_rgb(255, 145, 77) };
        case o_ws_tesla:  return { name: "Tesla Coil",    short_name: "Tesla",  cost: 250, upg_cost: 220, range: 220, desc: "L13: Chain shock (+35% vs Shield).", col: ws_col_cyan() };
        default:          return { name: "Tower",         short_name: "Twr",    cost: 0,   upg_cost: 0,   range: 0,   desc: "", col: c_white };
    }
}

/// @function ws_ui_stage_meta
/// @desc Reads ws_stage_info() once implemented; falls back to UI metadata before Lesson 01.
function ws_ui_stage_meta(stage_num) {
    // Delegate to learner's real ws_stage_info() as soon as Lesson 01 is uncommented!
    var live = ws_ui_call("ws_stage_info", [stage_num]);
    if (is_struct(live)) return live;

    switch (stage_num) {
        case 1: return { num: 1, rm: rm_Stage1_FirstTowers,     title: "1. First Towers: Gold & Archer",    concept: "Lessons 01-06: Config, VFX, Core, Gold Mine & Archer.", open_files: "Lessons/01..06 (Config..Archer)", unlocked_towers: [], goals: ["Watch Gold Mine earn 2 ticks", "Watch Archer defeat 2 Dummies", "Click Archer to inspect range"], tip: "Uncomment folders 01 -> 06 in Asset Browser to bring Stage 1 to life!" };
        case 2: return { num: 2, rm: rm_Stage2_GridBuilding,    title: "2. Grid Placement & Gold",          concept: "Lesson 07: 64x64 grid snapping & building.",            open_files: "Lessons/07_Grid_Builder",           unlocked_towers: [o_ws_gold, o_ws_archer], goals: ["Build a Gold Mine [1]", "Build an Archer Tower [2]", "Defeat 4 Training Dummies"], tip: "Uncomment everything inside Lessons/07_Grid_Builder to place towers!" };
        case 3: return { num: 3, rm: rm_Stage3_MonsterPath,     title: "3. Monsters, Rocks & Paths",        concept: "Lessons 08-10: mp_grid pathfinding, Scouts & Spawner.", open_files: "Lessons/08_Rocks .. 10_Waves",      unlocked_towers: [o_ws_gold, o_ws_archer], goals: ["Press [F3] to view mp_grid paths", "Build 2 towers along the lane", "Defeat all 8 Scouts"], tip: "Uncomment folders 08 -> 09 -> 10 to wake Rocks, Scouts & Waves!" };
        case 4: return { num: 4, rm: rm_Stage4_WavesAndCore,    title: "4. Timed Waves & Core HP",          concept: "Lesson 10: Spawner waves, Runners & Core Win/Loss.",    open_files: "Lessons/10_Waves_And_Runners",      unlocked_towers: [o_ws_gold, o_ws_archer], goals: ["Try Pause [Space] or Speed [F]", "Survive or Call Wave 2 [N]", "Win all 3 waves"], tip: "Uncomment everything inside Lessons/10_Waves_And_Runners for waves & Core HP!" };
        case 5: return { num: 5, rm: rm_Stage5_UpgradesWalls,   title: "5. Upgrades, Selling & Walls",      concept: "Lesson 11: Upgrades [U], Sell [X] & Wall Phalanx.",     open_files: "Lessons/11_Upgrades_Sell_And_Walls", unlocked_towers: [o_ws_gold, o_ws_archer, o_ws_wall], goals: ["Upgrade any tower [U]", "Place 2 adjacent Walls (Phalanx)", "Win all 3 waves"], tip: "Uncomment Lessons/11_Upgrades_Sell_And_Walls for Upgrades, Selling & Walls!" };
        case 6: return { num: 6, rm: rm_Stage6_SynergiesSpecials, title: "6. Frost, Cannon & Tesla Shields", concept: "Lessons 12-13: Frost Shatter & Tesla vs Cyan Shields.", open_files: "Lessons/12_Frost .. 13_Tesla",      unlocked_towers: [o_ws_gold, o_ws_archer, o_ws_wall, o_ws_frost, o_ws_cannon, o_ws_tesla], goals: ["Trigger Frost Shatter (Frost+Cannon)", "Zap a Shielded enemy with Tesla", "Win all 4 waves"], tip: "Uncomment Lessons/12_Frost_And_Cannon & 13_Tesla_And_Shields!" };
        default: return { num: 7, rm: rm_Stage7_FullMiniGame,   title: "7. Full Mini-TD & Blood Boss!",     concept: "Lesson 14: Orbital Laser [Q] & 800 HP Blood Boss!",    open_files: "Lessons/14_Orbital_Laser_And_Boss", unlocked_towers: [o_ws_gold, o_ws_archer, o_ws_wall, o_ws_frost, o_ws_cannon, o_ws_tesla], goals: ["Build defenses & upgrade a tower", "Fire Orbital Laser [Q] ($120)", "Defeat the Blood Boss & Win!"], tip: "Uncomment Lessons/14_Orbital_Laser_And_Boss for the [Q] Laser & Boss fight!" };
    }
}

/// @function ws_ui_goto_stage
/// @desc Uses ws_goto_stage() if implemented; else handles clean room navigation from Lesson 00.
function ws_ui_goto_stage(stage_num) {
    if (ws_ui_has_fn("ws_goto_stage")) {
        ws_ui_call("ws_goto_stage", [stage_num]);
        return;
    }
    ws_ui_ensure_globals();
    if (global.ws_grid != noone) {
        mp_grid_destroy(global.ws_grid);
        global.ws_grid = noone;
    }
    global.ws_selected_slot = -1;
    global.ws_inspect = noone;
    global.ws_laser_aim = false;
    global.ws_paused = false;
    global.ws_stage = clamp(stage_num, 0, 7);
    if (global.ws_stage == 0) {
        room_goto(rm_Hub);
    } else {
        room_goto(ws_ui_stage_meta(global.ws_stage).rm);
    }
}
