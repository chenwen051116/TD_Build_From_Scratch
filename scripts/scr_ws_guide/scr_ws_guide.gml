/// @description PRE-ENABLED INTERACTIVE CODE GUIDE (14 LESSON FOLDERS, ALL 50 SINGLE-BLOCK FILES).
/// Press [G] on the Hub or inside any Stage to see exact folder, files, events & code!

function ws_guide_get_steps() {
    if (!is_undefined(global.ws_guide_data)) return global.ws_guide_data;
    var steps = [];
    array_push(steps, {
        num: 1,
        tag: "L01",
        folder: "01_Config_And_Time",
        short_title: "Config & Time",
        title: "Master Config, Stats & Scaled Time",
        stage: 1,
        goal: "Create the project's shared globals, 6-tower stats catalog, Stage 1-7 definitions, wave tables, audio cooldowns & ws_dt().",
        verify: "Press F5: Hub menu reads real stats from ws_tower_info() & ws_stage_info(), marking L01 [OK]!",
        files: [
            {
                label: "scr_ws_config",
                asset_path: "scripts/scr_ws_config/scr_ws_config.gml",
                event_name: "Script",
                block_tag: "[LESSON 01]",
                summary: "Uncomment globals, tower catalog, stages 1-7, waves & ws_dt().",
                lines: [
                    "// Reset per-match HUD selection and live tutorial goal counters",
                    "function ws_reset_stage_stats() {",
                    "    global.ws_selected_slot = -1; // -1 = no hotbar tower selected to build",
                    "    global.ws_inspect = noone;    // instance id of clicked tower, or noone",
                    "    global.ws_laser_aim = false;  // true while Commander is aiming [Q] Laser",
                    "",
                    "    // Coach goal flags tracked live during each stage (0..2 goals per room)",
                    "    global.ws_stats = {",
                    "        gold_ticks: 0,           // times a Gold Mine paid out (+$25)",
                    "        dummies_hit: 0,          // Training Dummies defeated (HP reached 0)",
                    "        towers_built: 0,         // towers placed on grid by player",
                    "        used_speed_or_pause: false, // toggled [Space] Pause or [F] 2x/3x speed",
                    "        used_upgrade: false,     // upgraded any tower with [U] or button",
                    "        used_phalanx: false,     // 2+ touching Walls activated -20% armor",
                    "        used_shatter: false,     // Cannon hit a Frost-slowed monster (+25%)",
                    "        used_tesla_shield: false,// Tesla zapped a Cyan Shield (+35%)",
                    "        used_laser: false,       // fired [Q] Orbital Laser at enemies",
                    "        used_f3: false,          // toggled [F3] A* debug paths",
                    "        inspected_tower: false,  // clicked Archer in Stage 1 to view range",
                    "        called_wave: false       // pressed [N] to call next wave early",
                    "    };",
                    "}",
                    "",
                    "// One-time startup: sets GUI resolution and world-wide globals (runs safely multiple",
                    "      times)",
                    "function ws_init() {",
                    "    // Guard: skip if we already ran ws_init() once before",
                    "    if (variable_global_exists(\"ws_initialized\") && global.ws_initialized) {",
                    "        return;",
                    "    }",
                    "    global.ws_initialized = true;",
                    "",
                    "    randomize();                  // pick a fresh random seed every launch",
                    "    display_set_gui_size(1024, 768); // lock HUD coordinates to 1024x768",
                    "",
                    "    global.ws_speed = 1;          // game speed multiplier: 1x, 2x, or 3x",
                    "    global.ws_paused = false;     // true pauses combat/waves/timers cleanly",
                    "    global.ws_muted = false;      // [M] toggles sound effects on/off",
                    "    global.ws_debug = false;      // [F3] shows green/cyan A* enemy paths",
                    "    global.ws_grid = noone;       // mp_grid handle for 32x32 A* pathfinding",
                    "    global.ws_stage = 0;          // 0 = Hub Menu, 1..7 = current Stage room",
                    "    global.ws_stage_done = array_create(8, false); // cleared status per stage",
                    "    global.ws_sfx_cd = {};        // tracks last play time per sound (anti-spam)",
                    "",
                    "    ws_reset_stage_stats();",
                    "}",
                    "",
                    "// Single source of truth for all 6 tower stats (cost, HP, range, rate, dmg, color)",
                    "function ws_tower_info(obj) {",
                    "    // Each struct field: key=[1-6], cost=build $, upg_cost=upgrade base $,",
                    "    // hp=max health, range=px radius, rate=sec cooldown, dmg=base value, col=tint",
                    "    switch (obj) {",
                    "        case o_ws_gold:",
                    "            return { name: \"Gold Mine\", short_name: \"Gold\", key: 1, cost: 100, upg_cost:",
                    "      100, hp: 160, range: 0, rate: 2.2, dmg: 25, desc: \"Earns +25 gold every 2.2s (+12",
                    "      per level).\", col: make_color_rgb(245, 196, 81) };",
                    "        case o_ws_archer:",
                    "            return { name: \"Archer Tower\", short_name: \"Archer\", key: 2, cost: 120,",
                    "      upg_cost: 120, hp: 180, range: 230, rate: 0.70, dmg: 32, desc: \"Fast homing arrows",
                    "      (+14 dmg & +25 range/lv).\", col: make_color_rgb(56, 211, 159) };",
                    "        case o_ws_wall:",
                    "            return { name: \"Fortress Wall\", short_name: \"Wall\", key: 3, cost: 75,",
                    "      upg_cost: 80, hp: 600, range: 0, rate: 0, dmg: 0, desc: \"Blocks monsters! 2",
                    "      adjacent walls gain Phalanx (-20% dmg).\", col: make_color_rgb(148, 163, 184) };",
                    "        case o_ws_frost:",
                    "            return { name: \"Frost Tower\", short_name: \"Frost\", key: 4, cost: 160,",
                    "      upg_cost: 150, hp: 200, range: 145, rate: 0, dmg: 0, desc: \"Slows monsters 40% &",
                    "      sets up Cannon Frost Shatter (+25%).\", col: make_color_rgb(100, 235, 255) };",
                    "        case o_ws_cannon:",
                    "            return { name: \"Cannon Tower\", short_name: \"Cannon\", key: 5, cost: 220,",
                    "      upg_cost: 200, hp: 220, range: 260, rate: 1.70, dmg: 55, desc: \"95px splash bomb!",
                    "      Deals +25% SHATTER vs chilled enemies.\", col: make_color_rgb(255, 145, 77) };",
                    "        case o_ws_tesla:",
                    "            return { name: \"Tesla Coil\", short_name: \"Tesla\", key: 6, cost: 250,",
                    "      upg_cost: 220, hp: 200, range: 220, rate: 1.15, dmg: 38, desc: \"Chains lightning",
                    "      across 3+lv foes (+35% vs Cyan Shield).\", col: make_color_rgb(76, 201, 240) };",
                    "        default:",
                    "            return { name: \"Unknown\", short_name: \"?\", key: 0, cost: 0, upg_cost: 0, hp:",
                    "      100, range: 0, rate: 1, dmg: 0, desc: \"\", col: c_white };",
                    "    }",
                    "}",
                    "",
                    "// Metadata for Stages 1-7: room asset, unlocked hotbar towers, starting gold, Core HP,",
                    "      goals",
                    "function ws_stage_info(stage_num) {",
                    "    // unlocked_towers=[] hides hotbar in Stage 1; start_gold/core_hp set Core init",
                    "    switch (stage_num) {",
                    "        case 1:",
                    "            return {",
                    "                num: 1, rm: rm_Stage1_FirstTowers, title: \"1. First Towers: Gold &",
                    "      Archer\",",
                    "                concept: \"Create & Step events, timers, targeting, and bullets.\",",
                    "                open_files: \"Lessons/01..06 (Config..Archer)\",",
                    "                unlocked_towers: [], start_gold: 200, core_hp: 500,",
                    "                goals: [\"Watch Gold Mine earn 2 ticks\", \"Watch Archer defeat 2 Dummies\",",
                    "      \"Click Archer to inspect range\"],",
                    "                tip: \"Notice how Gold counts down timer -> +$25, while Archer spawns",
                    "      o_ws_arrow!\"",
                    "            };",
                    "        case 2:",
                    "            return {",
                    "                num: 2, rm: rm_Stage2_GridBuilding, title: \"2. Grid Placement & Gold\",",
                    "                concept: \"64x64 grid snapping with floor(mouse_x/64)*64 + 32.\",",
                    "                open_files: \"Lessons/07_Grid_Builder\",",
                    "                unlocked_towers: [o_ws_gold, o_ws_archer], start_gold: 400, core_hp:",
                    "      500,",
                    "                goals: [\"Build a Gold Mine [1]\", \"Build an Archer Tower [2]\", \"Defeat 4",
                    "      Training Dummies\"],",
                    "                tip: \"Press [1] or [2], move mouse inside the green zone, and Left-Click",
                    "      to build!\"",
                    "            };",
                    "        case 3:",
                    "            return {",
                    "                num: 3, rm: rm_Stage3_MonsterPath, title: \"3. Monsters, Rocks & Paths\",",
                    "                concept: \"mp_grid_create + mp_grid_path steer enemies around rocks.\",",
                    "                open_files: \"Lessons/08_Rocks .. 10_Waves\",",
                    "                unlocked_towers: [o_ws_gold, o_ws_archer], start_gold: 420, core_hp:",
                    "      500,",
                    "                goals: [\"Press [F3] to view mp_grid paths\", \"Build 2 towers along the",
                    "      lane\", \"Defeat all 8 Scouts\"],",
                    "                tip: \"Press [F3] anytime to reveal the cyan A* path lines monsters",
                    "      follow!\"",
                    "            };",
                    "        case 4:",
                    "            return {",
                    "                num: 4, rm: rm_Stage4_WavesAndCore, title: \"4. Timed Waves & Core HP\",",
                    "                concept: \"Wave lists, spawn intervals, Core HP, Pause [Space] & 2x/3x",
                    "      [F].\",",
                    "                open_files: \"Lessons/10_Waves_And_Runners\",",
                    "                unlocked_towers: [o_ws_gold, o_ws_archer], start_gold: 460, core_hp:",
                    "      500,",
                    "                goals: [\"Try Pause [Space] or Speed [F]\", \"Survive or Call Wave 2 [N]\",",
                    "      \"Win all 3 waves\"],",
                    "                tip: \"Monsters split around the middle rocks! [N] calls the next wave",
                    "      for +$60.\"",
                    "            };",
                    "        case 5:",
                    "            return {",
                    "                num: 5, rm: rm_Stage5_UpgradesWalls, title: \"5. Upgrades, Selling &",
                    "      Walls\",",
                    "                concept: \"Parent inheritance, upgrades [U], selling [X], and Phalanx",
                    "      synergy.\",",
                    "                open_files: \"Lessons/11_Upgrades_Sell_And_Walls\",",
                    "                unlocked_towers: [o_ws_gold, o_ws_archer, o_ws_wall], start_gold: 520,",
                    "      core_hp: 500,",
                    "                goals: [\"Upgrade any tower [U]\", \"Place 2 adjacent Walls (Phalanx)\",",
                    "      \"Win all 3 waves\"],",
                    "                tip: \"Build 2 Walls side by side in the narrow gate to trigger silver",
                    "      Phalanx armor!\"",
                    "            };",
                    "        case 6:",
                    "            return {",
                    "                num: 6, rm: rm_Stage6_SynergiesSpecials, title: \"6. Frost, Cannon &",
                    "      Tesla Shields\",",
                    "                concept: \"Damage rules: Frost Shatter (+25% Cannon) & Tesla vs Energy",
                    "      Shields.\",",
                    "                open_files: \"Lessons/12_Frost .. 13_Tesla\",",
                    "                unlocked_towers: [o_ws_gold, o_ws_archer, o_ws_wall, o_ws_frost,",
                    "      o_ws_cannon, o_ws_tesla], start_gold: 700, core_hp: 600,",
                    "                goals: [\"Trigger Frost Shatter (Frost+Cannon)\", \"Zap a Shielded enemy",
                    "      with Tesla\", \"Win all 4 waves\"],",
                    "                tip: \"Aegis Guardians have Cyan Shields that halve arrows -> zap them",
                    "      with Tesla [6]!\"",
                    "            };",
                    "        default:",
                    "            return {",
                    "                num: 7, rm: rm_Stage7_FullMiniGame, title: \"7. Full Mini-TD & Blood",
                    "      Boss!\",",
                    "                concept: \"Combining dual spawners, synergies, Orbital Laser [Q], and",
                    "      Boss fight.\",",
                    "                open_files: \"Lessons/14_Orbital_Laser_And_Boss\",",
                    "                unlocked_towers: [o_ws_gold, o_ws_archer, o_ws_wall, o_ws_frost,",
                    "      o_ws_cannon, o_ws_tesla], start_gold: 850, core_hp: 750,",
                    "                goals: [\"Build defenses & upgrade a tower\", \"Fire Orbital Laser [Q]",
                    "      ($120)\", \"Defeat the Blood Boss & Win!\"],",
                    "                tip: \"Two portals attack at once! Combine Frost + Cannon + Tesla and [Q]",
                    "      Laser!\"",
                    "            };",
                    "    }",
                    "}",
                    "",
                    "// Enemy wave schedule for Stages 3-7 (consumed by o_ws_spawner in Lesson 10)",
                    "function ws_get_stage_waves(stage_num) {",
                    "    // Each wave struct: name=banner text, count=spawns, interval=sec gap, types=enemy",
                    "      list",
                    "    switch (stage_num) {",
                    "        case 3:",
                    "            return [{ name: \"Wave 1: Scouts\", count: 8, interval: 1.5, types:",
                    "      [o_ws_mon_scout] }];",
                    "        case 4:",
                    "            return [",
                    "                { name: \"Wave 1: Scouts\",  count: 6, interval: 1.5, types:",
                    "      [o_ws_mon_scout] },",
                    "                { name: \"Wave 2: Runners\", count: 6, interval: 1.3, types:",
                    "      [o_ws_mon_scout, o_ws_mon_fast] },",
                    "                { name: \"Wave 3: Rush!\",   count: 8, interval: 1.1, types:",
                    "      [o_ws_mon_scout, o_ws_mon_fast] }",
                    "            ];",
                    "        case 5:",
                    "            return [",
                    "                { name: \"Wave 1: Scouts\",   count: 7,  interval: 1.4, types:",
                    "      [o_ws_mon_scout] },",
                    "                { name: \"Wave 2: Phantoms\", count: 7,  interval: 1.2, types:",
                    "      [o_ws_mon_scout, o_ws_mon_fast] },",
                    "                { name: \"Wave 3: Siege\",    count: 10, interval: 1.0, types:",
                    "      [o_ws_mon_fast, o_ws_mon_scout] }",
                    "            ];",
                    "        case 6:",
                    "            return [",
                    "                { name: \"Wave 1: Warmup\",   count: 6, interval: 1.3, types:",
                    "      [o_ws_mon_scout] },",
                    "                { name: \"Wave 2: Swarm\",    count: 8, interval: 1.1, types:",
                    "      [o_ws_mon_fast, o_ws_mon_scout] },",
                    "                { name: \"Wave 3: Shields\",  count: 6, interval: 1.5, types:",
                    "      [o_ws_mon_shield, o_ws_mon_scout] },",
                    "                { name: \"Wave 4: Phalanx!\", count: 9, interval: 1.1, types:",
                    "      [o_ws_mon_shield, o_ws_mon_fast] }",
                    "            ];",
                    "        case 7:",
                    "            return [",
                    "                { name: \"Wave 1: Vanguard\", count: 5, interval: 1.4, types:",
                    "      [o_ws_mon_scout] },",
                    "                { name: \"Wave 2: Flankers\", count: 6, interval: 1.2, types:",
                    "      [o_ws_mon_fast, o_ws_mon_scout] },",
                    "                { name: \"Wave 3: Shields\",  count: 5, interval: 1.4, types:",
                    "      [o_ws_mon_shield, o_ws_mon_fast] },",
                    "                { name: \"Wave 4: Heavy\",    count: 7, interval: 1.1, types:",
                    "      [o_ws_mon_shield, o_ws_mon_fast] },",
                    "                { name: \"Wave 5: BOSS!\",    count: 3, interval: 2.0, types:",
                    "      [o_ws_mon_boss, o_ws_mon_shield, o_ws_mon_fast] }",
                    "            ];",
                    "        default:",
                    "            return [];",
                    "    }",
                    "}",
                    "",
                    "// Convert microseconds since last frame -> seconds, clamped at 0.05s to stop lag jumps",
                    "function ws_real_dt() {",
                    "    return min(0.05, delta_time / 1000000.0);",
                    "}",
                    "",
                    "// Scaled gameplay delta-time: returns 0 if paused/ended, else real_dt * 1x/2x/3x speed",
                    "function ws_dt() {",
                    "    if (global.ws_paused) return 0;",
                    "    if (instance_exists(o_ws_core) && o_ws_core.game_state != \"playing\") return 0;",
                    "    return ws_real_dt() * global.ws_speed;",
                    "}",
                    "",
                    "// Play sound at volume vol (0..1) unless muted or still inside cd_ms cooldown window",
                    "function ws_sfx(snd, vol, cd_ms) {",
                    "    if (global.ws_muted || !audio_exists(snd)) return;",
                    "    var key = string(snd);        // struct key for this sound asset",
                    "    var now = current_time;       // ms since game started",
                    "    if (variable_struct_exists(global.ws_sfx_cd, key)) {",
                    "        if (now - variable_struct_get(global.ws_sfx_cd, key) < cd_ms) return;",
                    "    }",
                    "    variable_struct_set(global.ws_sfx_cd, key, now);",
                    "    audio_sound_gain(snd, vol, 0);",
                    "    audio_play_sound(snd, 10, false);",
                    "}",
                    "",
                    "// Safely switch rooms: free any active mp_grid first so memory never leaks",
                    "function ws_goto_stage(stage_num) {",
                    "    if (global.ws_grid != noone) {",
                    "        mp_grid_destroy(global.ws_grid);",
                    "        global.ws_grid = noone;",
                    "    }",
                    "    ws_reset_stage_stats();",
                    "    global.ws_paused = false;",
                    "    global.ws_stage = clamp(stage_num, 0, 7);",
                    "",
                    "    if (global.ws_stage == 0) {",
                    "        room_goto(rm_Hub);",
                    "    } else {",
                    "        var st = ws_stage_info(global.ws_stage); // lookup target room asset",
                    "        room_goto(st.rm);",
                    "    }",
                    "}",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 2,
        tag: "L02",
        folder: "02_Visual_Effects",
        short_title: "Visual Effects",
        title: "Sparks, Rings, Lightning & Popups Pool",
        stage: 1,
        goal: "Build lightweight pools for particle bursts, shockwave rings, jagged Tesla lightning & floating +$25 / -32 text popups.",
        verify: "Press F5: scr_ws_vfx is ready (L02 [OK]), preparing bursts & floating numbers for Lesson 03+!",
        files: [
            {
                label: "scr_ws_vfx",
                asset_path: "scripts/scr_ws_vfx/scr_ws_vfx.gml",
                event_name: "Script",
                block_tag: "[LESSON 02]",
                summary: "Uncomment particle, ring, bolt & floating text popup helpers.",
                lines: [
                    "// 1. Create empty arrays for every effect layer + reset camera shake intensity",
                    "function ws_vfx_init() {",
                    "    global.ws_particles = []; // flying pixel sparks { x, y, vx, vy, col, life, ... }",
                    "    global.ws_rings = [];     // expanding shockwave rings { x, y, r0, r1, life, ... }",
                    "    global.ws_bolts = [];     // Tesla chain lightning polylines { pts, col, life }",
                    "    global.ws_popups = [];    // rising +$25 / -32 / SHATTER! labels",
                    "    global.ws_shake = 0;      // remaining camera shake strength in pixels",
                    "}",
                    "",
                    "// 2. Spawn cnt sparks bursting outward in random 360-degree directions",
                    "function ws_vfx_burst(px, py, cnt, col, spd_min, spd_max, life, sz) {",
                    "    for (var i = 0; i < cnt; i++) {",
                    "        var ang = random(360);                 // random travel angle in degrees",
                    "        var sp = random_range(spd_min, spd_max); // random speed in px/sec",
                    "        array_push(global.ws_particles, {",
                    "            x: px, y: py,                      // current world position",
                    "            vx: lengthdir_x(sp, ang),          // horizontal velocity (px/sec)",
                    "            vy: lengthdir_y(sp, ang),          // vertical velocity (px/sec)",
                    "            col: col,",
                    "            life: life,                        // remaining seconds alive",
                    "            max_life: max(0.05, life),         // starting lifetime (avoids /0 fade)",
                    "            sz: sz                             // circle radius in pixels",
                    "        });",
                    "    }",
                    "}",
                    "",
                    "// 3. Queue an expanding circle ring that grows smoothly from r_start -> r_end",
                    "function ws_vfx_ring(px, py, r_start, r_end, col, life, thick) {",
                    "    array_push(global.ws_rings, {",
                    "        x: px, y: py, r0: r_start, r1: r_end,",
                    "        col: col, life: life, max_life: max(0.05, life), thick: thick",
                    "    });",
                    "}",
                    "",
                    "// 4. Queue a jagged lightning chain connecting an array of { x, y } points",
                    "function ws_vfx_bolt(pts, col, dur) {",
                    "    array_push(global.ws_bolts, {",
                    "        pts: pts, col: col, life: dur, max_life: max(0.05, dur)",
                    "    });",
                    "}",
                    "",
                    "// 5. Spawn rising text popup (slightly jittered horizontally so numbers don't stack)",
                    "function ws_vfx_popup(px, py, txt, col) {",
                    "    array_push(global.ws_popups, {",
                    "        x: px + random_range(-6, 6), y: py - 10,",
                    "        txt: txt, col: col, life: 0.75, max_life: 0.75",
                    "    });",
                    "}",
                    "",
                    "// 6. Tick all VFX pools once per frame (uses ws_real_dt so VFX still animate on Pause)",
                    "function ws_vfx_update() {",
                    "    var dt = ws_real_dt(); // real frame seconds (keeps UI bursts smooth if paused)",
                    "    if (dt <= 0) return;",
                    "",
                    "    global.ws_shake = max(0, global.ws_shake - dt * 18); // decay screen shake smoothly",
                    "",
                    "    // Loop backward (len-1 down to 0) so array_delete never skips the next element!",
                    "    for (var i = array_length(global.ws_particles) - 1; i >= 0; i--) {",
                    "        var p = global.ws_particles[i];",
                    "        p.x += p.vx * dt;",
                    "        p.y += p.vy * dt;",
                    "        p.life -= dt;",
                    "        if (p.life <= 0) array_delete(global.ws_particles, i, 1);",
                    "    }",
                    "    for (var i = array_length(global.ws_rings) - 1; i >= 0; i--) {",
                    "        var rg = global.ws_rings[i];",
                    "        rg.life -= dt;",
                    "        if (rg.life <= 0) array_delete(global.ws_rings, i, 1);",
                    "    }",
                    "    for (var i = array_length(global.ws_bolts) - 1; i >= 0; i--) {",
                    "        var b = global.ws_bolts[i];",
                    "        b.life -= dt;",
                    "        if (b.life <= 0) array_delete(global.ws_bolts, i, 1);",
                    "    }",
                    "    for (var i = array_length(global.ws_popups) - 1; i >= 0; i--) {",
                    "        var pop = global.ws_popups[i];",
                    "        pop.y -= 28 * dt; // float upward at 28 px/sec",
                    "        pop.life -= dt;",
                    "        if (pop.life <= 0) array_delete(global.ws_popups, i, 1);",
                    "    }",
                    "}",
                    "",
                    "// 7. Render rings, sparks, lightning bolts & popups in world space (called by",
                    "      o_ws_coach)",
                    "function ws_vfx_draw() {",
                    "    // Expanding shockwave rings",
                    "    for (var i = 0; i < array_length(global.ws_rings); i++) {",
                    "        var rg = global.ws_rings[i];",
                    "        var prog = 1 - (rg.life / rg.max_life); // 0.0 at spawn -> 1.0 at finish",
                    "        var rad = lerp(rg.r0, rg.r1, prog);     // blend radius between r0 and r1",
                    "        draw_set_alpha(clamp(rg.life / rg.max_life, 0, 1));",
                    "        draw_set_color(rg.col);",
                    "        draw_circle(rg.x, rg.y, rad, true);",
                    "    }",
                    "    // Flying particle dots",
                    "    for (var i = 0; i < array_length(global.ws_particles); i++) {",
                    "        var p = global.ws_particles[i];",
                    "        draw_set_alpha(clamp(p.life / p.max_life, 0, 1));",
                    "        draw_set_color(p.col);",
                    "        draw_circle(p.x, p.y, p.sz, false);",
                    "    }",
                    "    // Electric lightning segments with random +/-9px midpoint jitter",
                    "    for (var i = 0; i < array_length(global.ws_bolts); i++) {",
                    "        var b = global.ws_bolts[i];",
                    "        draw_set_alpha(clamp(b.life / b.max_life, 0, 1));",
                    "        draw_set_color(b.col);",
                    "        for (var k = 0; k < array_length(b.pts) - 1; k++) {",
                    "            var p1 = b.pts[k];",
                    "            var p2 = b.pts[k + 1];",
                    "            var midx = (p1.x + p2.x) * 0.5 + random_range(-9, 9);",
                    "            var midy = (p1.y + p2.y) * 0.5 + random_range(-9, 9);",
                    "            draw_line_width(p1.x, p1.y, midx, midy, 2.5);",
                    "            draw_line_width(midx, midy, p2.x, p2.y, 2.5);",
                    "        }",
                    "    }",
                    "    // Floating text popups (+$25, -32, SHATTER!)",
                    "    for (var i = 0; i < array_length(global.ws_popups); i++) {",
                    "        var pop = global.ws_popups[i];",
                    "        draw_set_alpha(clamp(pop.life / pop.max_life, 0, 1));",
                    "        ws_draw_text(pop.x, pop.y, pop.txt, pop.col, 0.72, fa_center, fa_bottom);",
                    "    }",
                    "    // Always restore default draw alpha & white color after custom drawing",
                    "    draw_set_alpha(1);",
                    "    draw_set_color(c_white);",
                    "}",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 3,
        tag: "L03",
        folder: "03_Core_And_Base_Tower",
        short_title: "Core & Tower Base",
        title: "Main Core & Shared Tower Parent",
        stage: 1,
        goal: "Wake up the Main Core ($200 start gold, VFX tick, glow & HP bar) and shared Parent Tower rules (HP, levels, Phalanx & range ring).",
        verify: "Press F5 -> Stage 1: Core pulses cyan showing CORE $200!",
        files: [
            {
                label: "core Create",
                asset_path: "objects/o_ws_core/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 03]",
                summary: "Init ws_init(), ws_vfx_init(), starting gold, Core HP & game_state.",
                lines: [
                    "// 1. Guarantee shared config globals & VFX pools exist even if testing this room",
                    "      directly",
                    "ws_init();",
                    "ws_vfx_init();",
                    "",
                    "// 2. Detect which Stage room (1..7) this Core instance lives in",
                    "var st_num = global.ws_stage; // fallback if room check matches below",
                    "if (room == rm_Stage1_FirstTowers)           st_num = 1;",
                    "else if (room == rm_Stage2_GridBuilding)     st_num = 2;",
                    "else if (room == rm_Stage3_MonsterPath)      st_num = 3;",
                    "else if (room == rm_Stage4_WavesAndCore)     st_num = 4;",
                    "else if (room == rm_Stage5_UpgradesWalls)    st_num = 5;",
                    "else if (room == rm_Stage6_SynergiesSpecials) st_num = 6;",
                    "else if (room == rm_Stage7_FullMiniGame)     st_num = 7;",
                    "global.ws_stage = max(1, st_num);",
                    "",
                    "// 3. Look up stage starting gold & Core HP from ws_stage_info()",
                    "var st = ws_stage_info(global.ws_stage); // stage configuration struct",
                    "max_hp = st.core_hp;    // maximum Core hit points for this stage",
                    "cur_hp = max_hp;        // current Core hit points (reaches 0 = defeat)",
                    "money = st.start_gold;  // shared gold wallet spent by Builder & Upgrades",
                    "laser_cd = 0;           // remaining seconds before [Q] Orbital Laser is ready",
                    "game_state = \"playing\"; // \"playing\", \"victory\", or \"defeat\"",
                    "grid_ready = false;     // becomes true once Lesson 08 mp_grid is baked",
                    "depth = -8;             // draw Core cleanly above ground & rocks",
                ]
            },
            {
                label: "core Step",
                asset_path: "objects/o_ws_core/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 03]",
                summary: "Tick VFX, laser cooldown & auto-hooks for Lesson 08 / Lesson 10.",
                lines: [
                    "// 1. Advance particles, rings, lightning & popups once per frame",
                    "ws_vfx_update();",
                    "",
                    "// 2. Tick down [Q] Orbital Laser cooldown when game is unpaused (dt > 0)",
                    "var dt = ws_dt(); // scaled frame seconds (0 if paused)",
                    "if (dt > 0) {",
                    "    laser_cd = max(0, laser_cd - dt);",
                    "}",
                    "",
                    "// 3. Safe hooks: automatically start working once Lesson 08 and Lesson 10 are",
                    "      uncommented",
                    "ws_ui_call(\"ws_grid_ensure\");        // builds 32x32 mp_grid around Rocks (Lesson 08)",
                    "ws_ui_call(\"ws_check_match_result\"); // checks Core Defeat / Wave Victory (Lesson 10)",
                ]
            },
            {
                label: "core Draw",
                asset_path: "objects/o_ws_core/Draw_0.gml",
                event_name: "Draw",
                block_tag: "[LESSON 03]",
                summary: "Draw pulsing Core glow aura, CORE $money & Core HP bar.",
                lines: [
                    "// 1. Draw a soft breathing cyan energy aura around the Core sprite",
                    "var pulse = 0.65 + 0.35 * sin(current_time * 0.005); // smooth 0.3..1.0 sine wave",
                    "draw_set_alpha(0.16 * pulse);",
                    "draw_set_color(ws_col_cyan());",
                    "draw_circle(x, y, 42, false); // translucent outer glow fill",
                    "draw_set_alpha(0.75 * pulse);",
                    "draw_circle(x, y, 42, true);  // crisp pulsing outer ring",
                    "draw_set_alpha(1);",
                    "draw_set_color(c_white);",
                    "",
                    "// 2. Draw the Core sprite and live gold counter underneath",
                    "draw_self();",
                    "ws_draw_text(x, y + 36, \"CORE $\" + string(money), ws_col_gold(), 0.68, fa_center,",
                    "      fa_top);",
                    "",
                    "// 3. In combat stages (3..7), draw the Core health bar above the sprite",
                    "if (global.ws_stage >= 3) {",
                    "    var r = clamp(cur_hp / max(1, max_hp), 0, 1); // 0.0..1.0 HP fraction",
                    "    var col = (r > 0.5) ? ws_col_emerald() : ((r > 0.25) ? ws_col_gold() :",
                    "      ws_col_red());",
                    "    ws_draw_bar(x - 28, y - 42, 56, 6, r, col, make_color_rgb(16, 20, 28),",
                    "      ws_col_muted());",
                    "}",
                    "_core_drawn = true; // tell fallback below that Core was already drawn",
                ]
            },
            {
                label: "core RoomEnd",
                asset_path: "objects/o_ws_core/Other_5.gml",
                event_name: "Room End",
                block_tag: "[LESSON 03]",
                summary: "Call ws_grid_cleanup() on room exit once Lesson 08 is active.",
                lines: [
                    "// Destroys global.ws_grid when leaving a room once Lesson 08 (scr_ws_pathgrid) is",
                    "      active",
                    "ws_ui_call(\"ws_grid_cleanup\");",
                ]
            },
            {
                label: "parent Create",
                asset_path: "objects/o_ws_tower_parent/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 03]",
                summary: "Read ws_tower_info(), set max_hp/cur_hp, lv=0 & total_invested.",
                lines: [
                    "// Every tower child runs this via event_inherited() to set up shared stats:",
                    "var info = ws_tower_info(object_index); // look up this tower type's catalog row",
                    "max_hp = info.hp;          // maximum hit points of this tower",
                    "cur_hp = max_hp;           // current hit points (reaches 0 = destroyed)",
                    "lv = 0;                    // upgrade level: 0 = base, max 3 (Lesson 11)",
                    "total_invested = info.cost;// total $ spent (build + upgrades) for 60% sell refund",
                    "target_mode = 0;           // 0 = Nearest, 1 = Strongest, 2 = Closest to Core",
                    "is_fortified = false;      // true when 2+ Walls touch -> -20% monster damage taken",
                    "depth = -10;               // draw towers above ground & monsters",
                ]
            },
            {
                label: "parent Step",
                asset_path: "objects/o_ws_tower_parent/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 03]",
                summary: "Destroy tower at 0 HP & detect 2+ adjacent Walls (Phalanx).",
                lines: [
                    "// 1. Safety guard while child Create events from later lessons are still commented out",
                    "if (!variable_instance_exists(id, \"cur_hp\")) exit;",
                    "",
                    "// 2. If monster attacks reduce HP to 0, burst red sparks & destroy this tower",
                    "if (cur_hp <= 0) {",
                    "    ws_vfx_burst(x, y, 8, ws_col_red(), 30, 100, 0.3, 3);",
                    "    if (global.ws_inspect == id) global.ws_inspect = noone; // close Inspector if",
                    "      selected",
                    "    instance_destroy();",
                    "    exit;",
                    "}",
                    "",
                    "// 3. Fortress Wall Phalanx Synergy: if another Wall is within 76px (touching tile),",
                    "//    both Walls gain silver Phalanx armor (-20% melee damage taken!)",
                    "if (object_index == o_ws_wall) {",
                    "    var adj = 0;       // count of neighboring Fortress Walls found",
                    "    var my_id = id;    // save our own id before entering with (o_ws_wall)",
                    "    var mx = x;        // save our x before entering with (o_ws_wall)",
                    "    var my = y;        // save our y before entering with (o_ws_wall)",
                    "    with (o_ws_wall) {",
                    "        if (id != my_id && point_distance(mx, my, x, y) < 76) {",
                    "            adj += 1;",
                    "        }",
                    "    }",
                    "    is_fortified = (adj >= 1);",
                    "    if (is_fortified) {",
                    "        global.ws_stats.used_phalanx = true; // marks Stage 5 Coach goal done!",
                    "    }",
                    "}",
                ]
            },
            {
                label: "parent Draw",
                asset_path: "objects/o_ws_tower_parent/Draw_0.gml",
                event_name: "Draw",
                block_tag: "[LESSON 03]",
                summary: "Draw selection range ring, Phalanx outline, upgrade pips & HP bar.",
                lines: [
                    "// 1. If this tower is currently clicked/inspected, draw its gold box & range circle",
                    "if (global.ws_inspect == id) {",
                    "    var info = ws_tower_info(object_index);",
                    "    var rng = (info.range > 0) ? (info.range + lv * 25) : 0; // scaled attack range",
                    "    if (rng > 0) {",
                    "        draw_set_alpha(0.10);",
                    "        draw_set_color(ws_col_cyan());",
                    "        draw_circle(x, y, rng, false); // faint cyan range area",
                    "        draw_set_alpha(0.65);",
                    "        draw_circle(x, y, rng, true);  // crisp range perimeter",
                    "    }",
                    "    draw_set_alpha(0.95);",
                    "    draw_set_color(ws_col_gold());",
                    "    draw_rectangle(x - 32, y - 32, x + 32, y + 32, true); // 64x64 selection frame",
                    "    draw_set_alpha(1);",
                    "    draw_set_color(c_white);",
                    "}",
                    "",
                    "// 2. If Wall Phalanx armor is active, outline this tile in bright steel-blue",
                    "if (is_fortified) {",
                    "    draw_set_alpha(0.7);",
                    "    draw_set_color(make_color_rgb(180, 210, 240));",
                    "    draw_rectangle(x - 30, y - 30, x + 30, y + 30, true);",
                    "    draw_set_alpha(1);",
                    "    draw_set_color(c_white);",
                    "}",
                    "",
                    "// 3. Draw the tower's own sprite",
                    "draw_self();",
                    "",
                    "// 4. Draw golden upgrade level pips (1..3 dots) centered below the tower",
                    "if (lv > 0) {",
                    "    for (var i = 0; i < lv; i++) {",
                    "        var px = x - (lv - 1) * 6 + i * 12; // center pips symmetrically around x",
                    "        draw_set_color(ws_col_gold());",
                    "        draw_circle(px, y + 25, 4, false);",
                    "    }",
                    "    draw_set_color(c_white);",
                    "}",
                    "",
                    "// 5. Only draw a health bar above the tower once it has taken damage",
                    "if (cur_hp < max_hp) {",
                    "    var hp_ratio = clamp(cur_hp / max(1, max_hp), 0, 1);",
                    "    var fill_c = (hp_ratio > 0.5) ? ws_col_emerald() : ((hp_ratio > 0.25) ?",
                    "      ws_col_gold() : ws_col_red());",
                    "    ws_draw_bar(x - 22, y - 34, 44, 6, hp_ratio, fill_c, make_color_rgb(16, 20, 30),",
                    "      ws_col_muted());",
                    "}",
                    "exit;",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 4,
        tag: "L04",
        folder: "04_Gold_Mine",
        short_title: "Gold Mine",
        title: "First Income Tower: Gold Mine",
        stage: 1,
        goal: "Bring the Gold Mine to life so every 2.2s it pays +$25 directly into o_ws_core.money with golden sparks & popup text!",
        verify: "Press F5 -> Stage 1: Gold Mine pops +$25 every 2.2s while CORE climbs $225 -> $250 -> $275!",
        files: [
            {
                label: "gold Create",
                asset_path: "objects/o_ws_gold/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 04]",
                summary: "Inherit parent stats & start the 2.2s payout countdown timer.",
                lines: [
                    "// 1. Run o_ws_tower_parent Create first so HP, level, and depth are initialized",
                    "event_inherited();",
                    "",
                    "// 2. Load Gold Mine stats from ws_tower_info()",
                    "var info = ws_tower_info(o_ws_gold);",
                    "rate = info.rate;   // seconds between gold payouts (base 2.2s)",
                    "payout = info.dmg;  // gold earned per tick (base $25, using info.dmg slot)",
                    "timer = rate;       // countdown timer in seconds until next +$25",
                ]
            },
            {
                label: "gold Step",
                asset_path: "objects/o_ws_gold/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 04]",
                summary: "Count down timer, add +$25 (+$12/lv) to Core & spawn gold VFX.",
                lines: [
                    "// 1. Run parent Step (checks HP <= 0 -> destroy if attacked by enemies)",
                    "event_inherited();",
                    "",
                    "// 2. Get scaled time; stop if paused/game over or Core is missing",
                    "var dt = ws_dt(); // seconds this frame scaled by 1x/2x/3x speed",
                    "if (dt <= 0 || !instance_exists(o_ws_core)) exit;",
                    "",
                    "// 3. Recompute faster rate & bigger payout whenever tower upgrades (lv 1..3)",
                    "var info = ws_tower_info(o_ws_gold);",
                    "rate = max(0.8, info.rate - lv * 0.25); // 0.25s faster per level (min 0.8s)",
                    "payout = info.dmg + lv * 12;            // +$12 extra gold per upgrade level",
                    "",
                    "// 4. Count down timer; when <= 0, pay gold into Core & spawn golden VFX!",
                    "timer -= dt;",
                    "if (timer <= 0) {",
                    "    timer += rate;                  // keep fractional remainder for steady rhythm",
                    "    o_ws_core.money += payout;      // add earned gold to the shared Core wallet",
                    "    global.ws_stats.gold_ticks += 1;// track Coach goal progress",
                    "",
                    "    ws_vfx_popup(x, y - 24, \"+$\" + string(payout), ws_col_gold());",
                    "    ws_vfx_burst(x, y - 10, 4, ws_col_gold(), 25, 65, 0.25, 2);",
                    "    ws_sfx(moneysound, 0.25, 160);",
                    "}",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 5,
        tag: "L05",
        folder: "05_Combat_And_Dummies",
        short_title: "Combat & Dummies",
        title: "Target Picker, Damage Math & Training Dummies",
        stage: 1,
        goal: "Implement ws_find_target() & ws_damage_monster(), and wake up bobbing 80 HP Training Dummies that respawn after defeat.",
        verify: "Press F5 -> Stage 1: Training Dummies gently patrol up & down with emerald HP bars!",
        files: [
            {
                label: "scr_ws_targeting",
                asset_path: "scripts/scr_ws_targeting/scr_ws_targeting.gml",
                event_name: "Script",
                block_tag: "[LESSON 05]",
                summary: "Uncomment ws_find_target() and unified ws_damage_monster().",
                lines: [
                    "// Finds the best living target within rng pixels of (tx, ty).",
                    "// mode: 0 = Nearest to tower, 1 = Strongest (_h + shield), 2 = Closest to Core",
                    "function ws_find_target(tx, ty, rng, mode) {",
                    "    var best = noone; // winning target instance id so far",
                    "    var best_score = (mode == 1) ? -1 : 1000000; // highest for Strongest, lowest else",
                    "",
                    "    // 1. Priority pass: scan all living Monsters (o_ws_mon_parent children)",
                    "    with (o_ws_mon_parent) {",
                    "        if (!variable_instance_exists(id, \"_h\") || _h <= 0) continue;",
                    "        var dist = point_distance(tx, ty, x, y); // distance from tower in pixels",
                    "        if (dist > rng) continue;                // ignore enemies outside tower range",
                    "",
                    "        var sc = dist; // default score = distance from tower",
                    "        if (mode == 1) {",
                    "            sc = _h + shield_hp;                 // Strongest = most total HP + shield",
                    "            if (sc > best_score) { best_score = sc; best = id; }",
                    "        } else if (mode == 2 && instance_exists(o_ws_core)) {",
                    "            sc = point_distance(x, y, o_ws_core.x, o_ws_core.y); // closest to Core",
                    "            if (sc < best_score) { best_score = sc; best = id; }",
                    "        } else {",
                    "            if (sc < best_score) { best_score = sc; best = id; }",
                    "        }",
                    "    }",
                    "",
                    "    // 2. Fallback pass: if no real monster is in range, shoot Stage 1-2 Training",
                    "      Dummies",
                    "    if (best == noone) {",
                    "        with (o_ws_dummy) {",
                    "            if (!variable_instance_exists(id, \"_h\") || _h <= 0) continue;",
                    "            var dist = point_distance(tx, ty, x, y);",
                    "            if (dist <= rng && dist < best_score) {",
                    "                best_score = dist;",
                    "                best = id;",
                    "            }",
                    "        }",
                    "    }",
                    "",
                    "    return best;",
                    "}",
                    "",
                    "// Applies amt damage of type kind (\"arrow\", \"cannon\", \"tesla\", \"laser\") to monster mon",
                    "function ws_damage_monster(mon, amt, kind, src_twr) {",
                    "    if (!instance_exists(mon) || !variable_instance_exists(mon, \"_h\") || mon._h <= 0)",
                    "      return;",
                    "",
                    "    var final_dmg = amt;        // damage after elemental combo multipliers",
                    "    var label_col = c_white;    // floating damage popup text color",
                    "",
                    "    // Combo 1: FROST SHATTER — Cannon deals +25% bonus damage to Frost-slowed monsters!",
                    "    if (kind == \"cannon\" && mon.is_slowed) {",
                    "        final_dmg = round(final_dmg * 1.25);",
                    "        label_col = make_color_rgb(100, 235, 255);",
                    "        global.ws_stats.used_shatter = true;",
                    "        ws_vfx_popup(mon.x, mon.y - 22, \"SHATTER!\", label_col);",
                    "    }",
                    "",
                    "    // Combo 2: ENERGY SHIELD — Arrows deal 0.50x to Shields, Tesla deals 1.35x!",
                    "    if (mon.shield_hp > 0) {",
                    "        var shield_dmg = final_dmg;",
                    "        if (kind == \"arrow\") {",
                    "            shield_dmg = max(1, round(final_dmg * 0.50)); // Arrows resisted by Shields",
                    "        } else if (kind == \"tesla\") {",
                    "            shield_dmg = round(final_dmg * 1.35);         // Tesla melts Energy Shields!",
                    "            global.ws_stats.used_tesla_shield = true;",
                    "        }",
                    "",
                    "        var absorbed = min(mon.shield_hp, shield_dmg); // shield absorbs up to its HP",
                    "        mon.shield_hp -= absorbed;",
                    "        var leftover = max(0, shield_dmg - absorbed);  // overflow spills into red HP",
                    "        mon._h -= leftover;",
                    "        ws_vfx_popup(mon.x, mon.y - 8, \"-\" + string(absorbed) + \" SHD\",",
                    "      make_color_rgb(100, 235, 255));",
                    "    } else {",
                    "        mon._h -= final_dmg;",
                    "        ws_vfx_popup(mon.x, mon.y - 8, \"-\" + string(round(final_dmg)), label_col);",
                    "    }",
                    "",
                    "    mon.hit_flash = 1.0; // trigger bright gold/white hit flash in monster Draw_0",
                    "}",
                ]
            },
            {
                label: "dummy Create",
                asset_path: "objects/o_ws_dummy/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 05]",
                summary: "Init 80 HP Training Dummy patrol & respawn timers.",
                lines: [
                    "_maxh = 80;       // max dummy hit points (enough for 3 Archer shots)",
                    "_h = _maxh;       // current hit points",
                    "shield_hp = 0;    // dummies have no shield (needed by ws_damage_monster)",
                    "hit_flash = 0;    // 0..1 white/gold flash timer when struck",
                    "is_slowed = false;// no frost slow on dummies",
                    "",
                    "home_y = y;       // center y-coordinate placed in the room editor",
                    "bob_t = random(6.28); // random sine phase (0..2*PI) so dummies bob out of sync",
                    "respawn_t = 0;    // seconds remaining until a defeated dummy reappears",
                    "depth = -5;       // draw slightly behind towers (-10)",
                ]
            },
            {
                label: "dummy Step",
                asset_path: "objects/o_ws_dummy/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 05]",
                summary: "Patrol vertically, award +$10 on hit & respawn after 1.4s.",
                lines: [
                    "// 1. Fade gold hit-flash back to 0 even if the game is paused",
                    "var real_dt = ws_real_dt();",
                    "hit_flash = max(0, hit_flash - real_dt * 6);",
                    "",
                    "// 2. Skip movement & respawn timers while paused or after Victory",
                    "var dt = ws_dt();",
                    "if (dt <= 0) exit;",
                    "",
                    "// 3. If defeated, count down respawn_t (1.4s) and restore full 80 HP",
                    "if (respawn_t > 0) {",
                    "    respawn_t -= dt;",
                    "    if (respawn_t <= 0) {",
                    "        _h = _maxh;",
                    "        visible = true;",
                    "    }",
                    "    exit;",
                    "}",
                    "",
                    "// 4. When HP reaches 0, score +1 dummy hit, burst sparks & start respawn",
                    "if (_h <= 0) {",
                    "    global.ws_stats.dummies_hit += 1;",
                    "    ws_vfx_burst(x, y, 8, ws_col_emerald(), 40, 120, 0.3, 3);",
                    "    ws_vfx_popup(x, y - 18, \"TARGET HIT!\", ws_col_emerald());",
                    "    visible = false;",
                    "    respawn_t = 1.4;",
                    "    exit;",
                    "}",
                    "",
                    "// 5. Gently patrol up and down +/-28px using a smooth sine wave",
                    "bob_t += dt * 1.8;",
                    "y = home_y + sin(bob_t) * 28;",
                ]
            },
            {
                label: "dummy Draw",
                asset_path: "objects/o_ws_dummy/Draw_0.gml",
                event_name: "Draw",
                block_tag: "[LESSON 05]",
                summary: "Draw Dummy sprite with white hit flash & emerald HP bar.",
                lines: [
                    "// 1. Stay invisible while waiting on the 1.4s respawn timer",
                    "if (!visible) exit;",
                    "",
                    "// 2. Tint gold briefly on impact, draw sprite, then reset blend to white",
                    "image_blend = (hit_flash > 0.1) ? ws_col_gold() : c_white;",
                    "draw_self();",
                    "image_blend = c_white;",
                    "",
                    "// 3. Draw green HP bar above dummy and DUMMY caption below",
                    "var r = clamp(_h / max(1, _maxh), 0, 1); // remaining HP ratio 0..1",
                    "ws_draw_bar(x - 18, y - 32, 36, 5, r, ws_col_emerald(), make_color_rgb(16, 20, 28),",
                    "      ws_col_muted());",
                    "ws_draw_text(x, y + 26, \"DUMMY\", ws_col_muted(), 0.58, fa_center, fa_top);",
                    "exit;",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 6,
        tag: "L06",
        folder: "06_Archer_And_Arrows",
        short_title: "Archer & Arrows",
        title: "Archer Tower & Homing Arrows",
        stage: 1,
        goal: "Aim the Archer Tower at nearby enemies and fire fast homing Arrows to complete full Stage 1 playback!",
        verify: "Press F5 -> Stage 1: Archer spins & shoots homing arrows popping -32! Click Archer -> Stage 1 Clears!",
        files: [
            {
                label: "archer Create",
                asset_path: "objects/o_ws_archer/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 06]",
                summary: "Read Archer stats (rate 0.70s, range 230px, dmg 32).",
                lines: [
                    "// 1. Run parent tower Create (initializes HP, lv, target_mode, depth)",
                    "event_inherited();",
                    "",
                    "// 2. Copy Archer stats from ws_tower_info()",
                    "var info = ws_tower_info(o_ws_archer);",
                    "rate = info.rate; // seconds between shots (base 0.70s)",
                    "rng = info.range; // attack radius in pixels (base 230px)",
                    "dmg = info.dmg;   // arrow impact damage (base 32)",
                    "timer = 0;        // 0 = ready to shoot immediately when an enemy enters range",
                ]
            },
            {
                label: "archer Step",
                asset_path: "objects/o_ws_archer/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 06]",
                summary: "Pick target, turn sprite smoothly & fire o_ws_arrow projectiles.",
                lines: [
                    "// 1. Run parent tower Step (handles 0-HP destruction if attacked)",
                    "event_inherited();",
                    "",
                    "// 2. Get scaled time; exit if paused or match ended",
                    "var dt = ws_dt();",
                    "if (dt <= 0) exit;",
                    "",
                    "// 3. Update upgraded cooldown, range & damage (lv goes 0 -> 3)",
                    "var info = ws_tower_info(o_ws_archer);",
                    "rate = max(0.28, info.rate - lv * 0.10); // shoots faster per level",
                    "rng  = info.range + lv * 25;             // +25px range per level",
                    "dmg  = info.dmg + lv * 14;               // +14 damage per level",
                    "",
                    "// 4. Count down reload timer; when ready, search for a target in range",
                    "timer = max(0, timer - dt);",
                    "if (timer <= 0) {",
                    "    var tgt = ws_find_target(x, y, rng, target_mode); // best target or noone",
                    "    if (tgt != noone) {",
                    "        // Compute aim angle in degrees (0=right, 90=up); subtract 90 because",
                    "        // our Archer sprite faces UP in the Sprite Editor!",
                    "        var dir = point_direction(x, y, tgt.x, tgt.y);",
                    "        image_angle = dir - 90;",
                    "",
                    "        // Spawn homing arrow & copy damage, owner & direction into it",
                    "        var arrow = instance_create_layer(x, y, \"Instances\", o_ws_arrow);",
                    "        arrow.target = tgt;",
                    "        arrow.dmg = dmg;",
                    "        arrow.owner_twr = id;",
                    "        arrow.direction = dir;",
                    "        arrow.image_angle = dir;",
                    "",
                    "        // Small muzzle flash slightly ahead of barrel + shot sound + reload",
                    "        ws_vfx_burst(x + lengthdir_x(18, dir), y + lengthdir_y(18, dir), 3,",
                    "      ws_col_gold(), 30, 80, 0.16, 2);",
                    "        ws_sfx(arrowshot, 0.32, 70);",
                    "        timer = rate;",
                    "    }",
                    "}",
                ]
            },
            {
                label: "arrow Create",
                asset_path: "objects/o_ws_arrow/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 06]",
                summary: "Init arrow speed (540px/s) & scale.",
                lines: [
                    "target = noone;    // target instance id (assigned by Archer right after spawn)",
                    "owner_twr = noone; // Archer tower that fired this arrow",
                    "dmg = 32;          // damage dealt on hit (overridden by Archer's dmg)",
                    "spd = 540;         // flight speed in pixels per second",
                    "image_xscale = 0.55; // shrink bullet sprite neatly",
                    "image_yscale = 0.55;",
                    "depth = -15;       // draw flying arrows above towers (-10)",
                ]
            },
            {
                label: "arrow Step",
                asset_path: "objects/o_ws_arrow/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 06]",
                summary: "Fly toward target & call ws_damage_monster() on impact.",
                lines: [
                    "// 1. Get scaled time; pause freezes arrow mid-air cleanly",
                    "var dt = ws_dt();",
                    "if (dt <= 0) exit;",
                    "",
                    "// 2. If our target died before we arrived, vanish immediately",
                    "if (!instance_exists(target) || target._h <= 0) {",
                    "    instance_destroy();",
                    "    exit;",
                    "}",
                    "",
                    "// 3. Steer toward target's live position every frame (homing missile!)",
                    "var dir = point_direction(x, y, target.x, target.y); // aim degrees to target",
                    "var step_dist = spd * dt;                            // px to fly this frame",
                    "image_angle = dir;                                   // point arrow forward",
                    "",
                    "// 4. Hit check: use max(14, step_dist) so fast arrows never overshoot at 3x speed",
                    "if (point_distance(x, y, target.x, target.y) <= max(14, step_dist)) {",
                    "    ws_damage_monster(target, dmg, \"arrow\", owner_twr);",
                    "    instance_destroy();",
                    "} else {",
                    "    x += lengthdir_x(step_dist, dir); // advance horizontally along dir",
                    "    y += lengthdir_y(step_dist, dir); // advance vertically along dir",
                    "}",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 7,
        tag: "L07",
        folder: "07_Grid_Builder",
        short_title: "Grid Builder",
        title: "64x64 Grid Snapping & Placement",
        stage: 2,
        goal: "Snap tower ghosts onto 64x64 tiles with collision checks, build Gold Mines [1] & Archers [2], and click towers to inspect.",
        verify: "Press F5 -> Stage 2: Press [1] or [2], Left-click green tiles to build & defeat 4 Dummies!",
        files: [
            {
                label: "builder Create",
                asset_path: "objects/o_ws_builder/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 07]",
                summary: "Init grid_x, grid_y & can_build placement state.",
                lines: [
                    "grid_x = 0;        // snapped 64x64 cell center X under the mouse cursor",
                    "grid_y = 0;        // snapped 64x64 cell center Y under the mouse cursor",
                    "can_build = false; // true when tile is in bounds, unblocked & affordable",
                    "depth = -60;       // draw build preview ghost above towers & effects",
                ]
            },
            {
                label: "builder Step",
                asset_path: "objects/o_ws_builder/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 07]",
                summary: "Hotkeys 1-6, 64x64 snap, build/inspect (+Sell/Laser auto hooks).",
                lines: [
                    "// 1. Do not place/inspect towers behind the open [G] Code Guide modal",
                    "if (variable_global_exists(\"ws_guide_open\") && global.ws_guide_open) exit;",
                    "if (!instance_exists(o_ws_core) || o_ws_core.game_state != \"playing\") exit;",
                    "",
                    "// 2. Read which towers are unlocked on the hotbar for this stage",
                    "var stage_cfg = ws_stage_info(global.ws_stage);",
                    "var unlocked = stage_cfg.unlocked_towers;",
                    "",
                    "// 3. Hotkeys [1-6]: toggle hotbar slot (pressing same key again cancels)",
                    "for (var k = 1; k <= array_length(unlocked); k++) {",
                    "    if (keyboard_check_pressed(ord(string(k))) || keyboard_check_pressed(vk_numpad0 +",
                    "      k)) {",
                    "        var idx = k - 1;",
                    "        global.ws_laser_aim = false;",
                    "        global.ws_inspect = noone;",
                    "        global.ws_selected_slot = (global.ws_selected_slot == idx) ? -1 : idx;",
                    "    }",
                    "}",
                    "",
                    "// 4. Snap mouse (x, y) to the exact center of the 64x64 tile under the cursor",
                    "grid_x = floor(mouse_x / 64) * 64 + 32;",
                    "grid_y = floor(mouse_y / 64) * 64 + 32;",
                    "",
                    "// 5. Check whether building is allowed on this snapped 64x64 tile",
                    "can_build = false;",
                    "if (global.ws_selected_slot >= 0 && global.ws_selected_slot < array_length(unlocked)) {",
                    "    var obj = unlocked[global.ws_selected_slot];",
                    "    var inf = ws_tower_info(obj);",
                    "    // Keep inside playable grass border (x: 128..896, y: 128..576)",
                    "    var in_bounds = (grid_x >= 160 && grid_x <= 864 && grid_y >= 160 && grid_y <= 544);",
                    "    // Forbid stacking onto existing towers, rocks, Core, Spawners, or Dummies",
                    "    var blocked = (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y +",
                    "      24, o_ws_tower_parent, false, true) != noone)",
                    "               || (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y +",
                    "      24, o_ws_rock, false, true) != noone)",
                    "               || (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y +",
                    "      24, o_ws_core, false, true) != noone)",
                    "               || (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y +",
                    "      24, o_ws_spawner, false, true) != noone)",
                    "               || (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y +",
                    "      24, o_ws_dummy, false, true) != noone);",
                    "    can_build = in_bounds && !blocked && (o_ws_core.money >= inf.cost);",
                    "}",
                    "",
                    "// 6. Ignore world clicks while cursor is over Top HUD bar (y<80) or Bottom HUD (y>624)",
                    "var gui_my = device_mouse_y_to_gui(0);",
                    "if (gui_my < 80 || gui_my > 624) exit;",
                    "",
                    "// 7. Auto-hook (Lesson 14): fire Orbital Laser [Q] if aiming mode is active",
                    "if (global.ws_laser_aim && ws_ui_has_fn(\"ws_fire_laser\")) {",
                    "    if (mouse_check_button_pressed(mb_left)) {",
                    "        ws_ui_call(\"ws_fire_laser\", [mouse_x, mouse_y]);",
                    "        global.ws_laser_aim = false;",
                    "    } else if (mouse_check_button_pressed(mb_right)) {",
                    "        global.ws_laser_aim = false;",
                    "    }",
                    "    exit;",
                    "}",
                    "",
                    "// 8. Auto-hook (Lesson 11): Right-click a placed tower directly to Sell (+60%)",
                    "if (mouse_check_button_pressed(mb_right) && global.ws_selected_slot == -1 &&",
                    "      ws_ui_has_fn(\"ws_sell_tower\")) {",
                    "    var r_twr = instance_position(mouse_x, mouse_y, o_ws_tower_parent);",
                    "    if (r_twr != noone) {",
                    "        ws_ui_call(\"ws_sell_tower\", [r_twr]);",
                    "        exit;",
                    "    }",
                    "}",
                    "",
                    "// 9. Right-click cancels active build slot OR closes Inspector",
                    "if (mouse_check_button_pressed(mb_right)) {",
                    "    if (global.ws_selected_slot != -1) {",
                    "        global.ws_selected_slot = -1;",
                    "    } else {",
                    "        global.ws_inspect = noone;",
                    "    }",
                    "    exit;",
                    "}",
                    "",
                    "// 10. Left-click: build selected tower on valid grass, OR click tower to inspect it",
                    "if (mouse_check_button_pressed(mb_left)) {",
                    "    if (global.ws_selected_slot >= 0 && global.ws_selected_slot <",
                    "      array_length(unlocked)) {",
                    "        if (can_build) {",
                    "            var twr_obj = unlocked[global.ws_selected_slot];",
                    "            var inf = ws_tower_info(twr_obj);",
                    "            o_ws_core.money -= inf.cost; // pay tower cost",
                    "            instance_create_layer(grid_x, grid_y, \"Instances\", twr_obj);",
                    "            global.ws_stats.towers_built += 1;",
                    "",
                    "            ws_vfx_ring(grid_x, grid_y, 8, 42, ws_col_cyan(), 0.28, 2);",
                    "            ws_sfx(notice, 0.28, 40);",
                    "",
                    "            // Auto-deselect if we can't afford another copy of this tower",
                    "            if (o_ws_core.money < inf.cost) {",
                    "                global.ws_selected_slot = -1;",
                    "            }",
                    "        }",
                    "    } else {",
                    "        // Check if player clicked an existing tower to open the Inspector",
                    "        var clicked = instance_position(mouse_x, mouse_y, o_ws_tower_parent);",
                    "        global.ws_inspect = clicked;",
                    "        if (clicked != noone && clicked.object_index == o_ws_archer) {",
                    "            global.ws_stats.inspected_tower = true;",
                    "        }",
                    "    }",
                    "}",
                ]
            },
            {
                label: "builder Draw",
                asset_path: "objects/o_ws_builder/Draw_0.gml",
                event_name: "Draw",
                block_tag: "[LESSON 07]",
                summary: "Draw green/red 64x64 highlight box, attack range & ghost.",
                lines: [
                    "// 1. Only draw preview when a hotbar build slot (0..5) is active inside the field",
                    "if (global.ws_selected_slot < 0) exit;",
                    "",
                    "var gui_my = device_mouse_y_to_gui(0);",
                    "if (gui_my < 80 || gui_my > 624) exit;",
                    "",
                    "var unlocked = ws_stage_info(global.ws_stage).unlocked_towers;",
                    "if (global.ws_selected_slot >= array_length(unlocked)) exit;",
                    "",
                    "// 2. Pick green (can_build = true) or red (blocked / too expensive)",
                    "var twr_obj = unlocked[global.ws_selected_slot];",
                    "var inf = ws_tower_info(twr_obj);",
                    "var col = can_build ? ws_col_emerald() : ws_col_red();",
                    "",
                    "// 3. Draw attack range circle preview if this tower has range > 0",
                    "if (inf.range > 0) {",
                    "    draw_set_alpha(0.10);",
                    "    draw_set_color(col);",
                    "    draw_circle(grid_x, grid_y, inf.range, false);",
                    "    draw_set_alpha(0.55);",
                    "    draw_circle(grid_x, grid_y, inf.range, true);",
                    "}",
                    "",
                    "// 4. Draw snapped 64x64 highlight box around (grid_x, grid_y)",
                    "draw_set_alpha(0.22);",
                    "draw_set_color(col);",
                    "draw_rectangle(grid_x - 32, grid_y - 32, grid_x + 32, grid_y + 32, false);",
                    "draw_set_alpha(0.95);",
                    "draw_rectangle(grid_x - 32, grid_y - 32, grid_x + 32, grid_y + 32, true);",
                    "",
                    "// 5. Draw translucent ghost of the tower sprite centered on the tile",
                    "var spr = object_get_sprite(twr_obj);",
                    "if (sprite_exists(spr)) {",
                    "    draw_sprite_ext(spr, 0, grid_x, grid_y, 1, 1, 0, col, 0.72);",
                    "}",
                    "draw_set_alpha(1);",
                    "draw_set_color(c_white);",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 8,
        tag: "L08",
        folder: "08_Rocks_And_PathGrid",
        short_title: "Rocks & PathGrid",
        title: "Rock Obstacles & 32x32 mp_grid A* Map",
        stage: 3,
        goal: "Scale Rock barriers cleanly to 64x64 tiles and build the 32x32 mp_grid obstacle map around them.",
        verify: "Press F5 -> Stage 3: global.ws_grid builds automatically around Rocks (L08 [OK]!) ready for Scouts!",
        files: [
            {
                label: "scr_ws_pathgrid",
                asset_path: "scripts/scr_ws_pathgrid/scr_ws_pathgrid.gml",
                event_name: "Script",
                block_tag: "[LESSON 08]",
                summary: "Uncomment ws_grid_ensure() & ws_grid_cleanup() for mp_grid.",
                lines: [
                    "// Called each frame by o_ws_core: builds the 32x32 A* obstacle grid once per room",
                    "function ws_grid_ensure() {",
                    "    if (!instance_exists(o_ws_core) || !variable_instance_exists(o_ws_core,",
                    "      \"grid_ready\")) return;",
                    "    if (!o_ws_core.grid_ready) {",
                    "        o_ws_core.grid_ready = true;",
                    "        // Destroy any leftover grid first so repeated room loads never leak RAM",
                    "        if (global.ws_grid != noone) mp_grid_destroy(global.ws_grid);",
                    "        // Divide room into 32x32 pixel cells for smooth A* enemy pathing",
                    "        global.ws_grid = mp_grid_create(0, 0, ceil(room_width / 32), ceil(room_height /",
                    "      32), 32, 32);",
                    "        // Mark every o_ws_rock obstacle instance as an unwalkable solid cell",
                    "        mp_grid_add_instances(global.ws_grid, o_ws_rock, false);",
                    "    }",
                    "}",
                    "",
                    "// Called on Room End / Stage Switch to free the mp_grid cleanly from memory",
                    "function ws_grid_cleanup() {",
                    "    if (global.ws_grid != noone) {",
                    "        mp_grid_destroy(global.ws_grid);",
                    "        global.ws_grid = noone;",
                    "    }",
                    "}",
                ]
            },
            {
                label: "rock Create",
                asset_path: "objects/o_ws_rock/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 08]",
                summary: "Scale 257x257 Rock sprite cleanly to a 64x64 obstacle tile.",
                lines: [
                    "// Rock sprite is 257x257px; 0.25x scale fits cleanly inside one 64x64 tile",
                    "image_xscale = 0.25;",
                    "image_yscale = 0.25;",
                    "depth = -2; // draw just above grass floor",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 9,
        tag: "L09",
        folder: "09_Monsters_And_Scouts",
        short_title: "Monsters & Scouts",
        title: "Monster AI Parent & Scout Enemy",
        stage: 3,
        goal: "Give monsters A* pathfinding around Rocks, tower/Core attacks, Frost slow support, path cleanup & kill gold bounties.",
        verify: "Press F5 -> Stage 3: Monster Parent & Scout code is live (L09 [OK]!), ready for Spawner waves in Lesson 10!",
        files: [
            {
                label: "mon Create",
                asset_path: "objects/o_ws_mon_parent/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 09]",
                summary: "Init baseline HP/shield/slow state & allocate cur_path.",
                lines: [
                    "_maxh = 100;             // max red health points (child objects override this)",
                    "_h = _maxh;              // current red health points",
                    "max_shield = 0;          // max cyan Energy Shield (0 unless Aegis Guardian)",
                    "shield_hp = 0;           // current cyan Energy Shield HP",
                    "",
                    "spd = 1.8;               // base move speed in pixels per step at 1x speed",
                    "bounty = 20;             // gold awarded to Core when player kills this monster",
                    "twr_dmg = 35;            // damage dealt to a blocking tower on melee touch",
                    "core_dmg = 40;           // damage dealt to Core if this monster reaches it",
                    "",
                    "hit_flash = 0;           // 0..1 white/gold flash timer when hit by projectiles",
                    "is_slowed = false;       // true when standing inside any Frost Tower aura (0.60x spd)",
                    "killed_by_player = false;// true = defeated -> pay bounty; false = hit Core -> no gold",
                    "hit_cd = 0;              // cooldown (sec) between consecutive tower melee bites",
                    "",
                    "cur_path = path_add();   // allocate dynamic A* path resource (must be deleted later!)",
                    "repath_cd = 0;           // frames remaining before recomputing mp_grid_path()",
                    "depth = -6;              // draw enemies above rocks (-2) & under towers (-10)",
                ]
            },
            {
                label: "mon Step",
                asset_path: "objects/o_ws_mon_parent/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 09]",
                summary: "Compute mp_grid_path() to Core, check Frost & die at 0 HP.",
                lines: [
                    "// 1. Fade hit flash smoothly back to normal tint",
                    "var real_dt = ws_real_dt();",
                    "hit_flash = max(0, hit_flash - real_dt * 6);",
                    "",
                    "// 2. Freeze monster path movement when paused or after match ends",
                    "if (global.ws_paused || !instance_exists(o_ws_core) || o_ws_core.game_state !=",
                    "      \"playing\") {",
                    "    path_speed = 0;",
                    "    exit;",
                    "}",
                    "",
                    "// 3. Death check: mark killed_by_player so Destroy_0 pays the $bounty!",
                    "if (_h <= 0) {",
                    "    killed_by_player = true;",
                    "    instance_destroy();",
                    "    exit;",
                    "}",
                    "",
                    "// 4. Count down melee attack cooldown",
                    "var dt = ws_dt();",
                    "hit_cd = max(0, hit_cd - dt);",
                    "",
                    "// 5. Frost Tower aura check: any o_ws_frost within range slows us by 40% (0.60x)",
                    "is_slowed = false;",
                    "var mx = x;",
                    "var my = y;",
                    "with (o_ws_frost) {",
                    "    if (variable_instance_exists(id, \"lv\")) {",
                    "        var fr_rng = ws_tower_info(o_ws_frost).range + lv * 20;",
                    "        if (point_distance(mx, my, x, y) <= fr_rng) {",
                    "            other.is_slowed = true;",
                    "        }",
                    "    }",
                    "}",
                    "",
                    "// 6. Compute final movement speed (slow modifier x global 1x/2x/3x speed)",
                    "var move_spd = spd * (is_slowed ? 0.60 : 1.0) * global.ws_speed;",
                    "",
                    "// 7. Periodically recompute A* route around rocks toward Core (every 12 speed ticks)",
                    "repath_cd -= global.ws_speed;",
                    "if (repath_cd <= 0 || path_index == -1 || path_position >= 0.99) {",
                    "    repath_cd = 12;",
                    "    if (global.ws_grid != noone && path_exists(cur_path)) {",
                    "        if (mp_grid_path(global.ws_grid, cur_path, x, y, o_ws_core.x, o_ws_core.y,",
                    "      false)) {",
                    "            path_start(cur_path, move_spd, path_action_stop, false);",
                    "        }",
                    "    }",
                    "} else {",
                    "    path_speed = move_spd; // update live path_speed when Frost slow or 2x/3x changes",
                    "}",
                    "",
                    "// 8. Rotate monster sprite toward direction it actually moved this frame",
                    "if (point_distance(xprevious, yprevious, x, y) > 0.2) {",
                    "    image_angle = point_direction(xprevious, yprevious, x, y);",
                    "}",
                ]
            },
            {
                label: "mon Draw",
                asset_path: "objects/o_ws_mon_parent/Draw_0.gml",
                event_name: "Draw",
                block_tag: "[LESSON 09]",
                summary: "Draw tinted sprite, [F3] A* path preview, HP & shield bars.",
                lines: [
                    "// 1. Apply ice-blue tint when slowed by Frost, plus gold flash on bullet impact",
                    "var tint = c_white;",
                    "if (is_slowed) tint = make_color_rgb(130, 225, 255);",
                    "if (hit_flash > 0.1) tint = merge_color(tint, ws_col_gold(), clamp(hit_flash, 0, 1));",
                    "",
                    "image_blend = tint;",
                    "draw_self();",
                    "image_blend = c_white;",
                    "",
                    "// 2. Draw health bar (when damaged, shielded, or Boss) & cyan Shield bar above it",
                    "if (_h < _maxh || shield_hp > 0 || object_index == o_ws_mon_boss) {",
                    "    var bw = (object_index == o_ws_mon_boss) ? 54 : 36; // wider bar for Blood Boss",
                    "    var by = y - 34;",
                    "    var r = clamp(_h / max(1, _maxh), 0, 1);",
                    "    var col = (object_index == o_ws_mon_boss) ? ws_col_red() : ws_col_emerald();",
                    "    ws_draw_bar(x - bw * 0.5, by, bw, 5, r, col, make_color_rgb(16, 20, 28),",
                    "      ws_col_muted());",
                    "",
                    "    if (max_shield > 0 && shield_hp > 0) {",
                    "        var sr = clamp(shield_hp / max(1, max_shield), 0, 1);",
                    "        ws_draw_bar(x - bw * 0.5, by - 6, bw, 4, sr, make_color_rgb(100, 235, 255),",
                    "      make_color_rgb(16, 20, 28), ws_col_cyan());",
                    "    }",
                    "}",
                    "",
                    "// 3. When [F3] Debug Paths is toggled ON, draw live A* cur_path polyline",
                    "if (global.ws_debug && path_exists(cur_path)) {",
                    "    draw_set_alpha(0.65);",
                    "    draw_set_color(ws_col_cyan());",
                    "    draw_path(cur_path, x, y, true);",
                    "    draw_set_alpha(1);",
                    "    draw_set_color(c_white);",
                    "}",
                    "exit;",
                ]
            },
            {
                label: "mon CollCore",
                asset_path: "objects/o_ws_mon_parent/Collision_o_ws_core.gml",
                event_name: "Collision: o_ws_core",
                block_tag: "[LESSON 09]",
                summary: "Deal core_dmg on reaching Core & destroy monster.",
                lines: [
                    "// 1. Subtract core_dmg from Core HP and trigger screen shake + red sparks",
                    "other.cur_hp = max(0, other.cur_hp - core_dmg);",
                    "global.ws_shake = 6;",
                    "ws_vfx_burst(x, y, 10, ws_col_red(), 40, 140, 0.35, 3);",
                    "ws_vfx_popup(other.x, other.y - 26, \"-\" + string(core_dmg) + \" CORE\", ws_col_red());",
                    "ws_sfx(notice, 0.45, 100);",
                    "",
                    "// 2. Monster escaped into the Core -> killed_by_player = false so no $bounty is paid",
                    "killed_by_player = false;",
                    "instance_destroy();",
                ]
            },
            {
                label: "mon CollTwr",
                asset_path: "objects/o_ws_mon_parent/Collision_o_ws_tower_parent.gml",
                event_name: "Collision: o_ws_tower_parent",
                block_tag: "[LESSON 09]",
                summary: "Attack blocking towers (-20% vs Phalanx) & step back.",
                lines: [
                    "// 1. Wait until melee attack cooldown finishes & tower has HP initialized",
                    "if (hit_cd > 0 || !variable_instance_exists(other, \"cur_hp\")) exit;",
                    "",
                    "// 2. Phalanx synergy: fortified Walls reduce incoming melee damage by 20%",
                    "var dmg_dealt = other.is_fortified ? round(twr_dmg * 0.80) : twr_dmg;",
                    "other.cur_hp -= dmg_dealt;",
                    "ws_vfx_burst(x, y, 5, ws_col_gold(), 35, 95, 0.25, 2.5);",
                    "",
                    "// 3. Push monster 24px back away from tower & force A* repath on next Step",
                    "var push_dir = point_direction(other.x, other.y, x, y);",
                    "x += lengthdir_x(24, push_dir);",
                    "y += lengthdir_y(24, push_dir);",
                    "path_end();",
                    "repath_cd = 0;  // recalculate mp_grid path immediately",
                    "hit_cd = 0.45;  // 0.45s pause before next melee strike",
                ]
            },
            {
                label: "mon Destroy",
                asset_path: "objects/o_ws_mon_parent/Destroy_0.gml",
                event_name: "Destroy",
                block_tag: "[LESSON 09]",
                summary: "Free cur_path & award +$bounty gold when defeated.",
                lines: [
                    "// 1. Free the dynamic path resource from RAM whenever monster is destroyed",
                    "if (path_exists(cur_path)) {",
                    "    path_delete(cur_path);",
                    "}",
                    "",
                    "// 2. Only pay gold bounty if towers/laser killed us (not if we hit the Core)",
                    "if (killed_by_player && instance_exists(o_ws_core)) {",
                    "    o_ws_core.money += bounty;",
                    "    ws_vfx_popup(x, y - 14, \"+$\" + string(bounty), ws_col_gold());",
                    "    ws_vfx_burst(x, y, 6, ws_col_emerald(), 30, 100, 0.28, 2.5);",
                    "}",
                ]
            },
            {
                label: "mon RoomEnd",
                asset_path: "objects/o_ws_mon_parent/Other_5.gml",
                event_name: "Room End",
                block_tag: "[LESSON 09]",
                summary: "Free cur_path cleanly when leaving the room.",
                lines: [
                    "// Free cur_path if the player resets or returns to Hub mid-wave (stops RAM leaks)",
                    "if (path_exists(cur_path)) {",
                    "    path_delete(cur_path);",
                    "}",
                ]
            },
            {
                label: "scout Create",
                asset_path: "objects/o_ws_mon_scout/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 09]",
                summary: "Set Scout stats: 100 HP, 1.8 spd, $20 bounty.",
                lines: [
                    "// 1. Run o_ws_mon_parent Create first (creates path, flags, depth)",
                    "event_inherited();",
                    "",
                    "// 2. Customize Scout enemy stats",
                    "_maxh = 100;   // balanced early-game HP",
                    "_h = _maxh;",
                    "spd = 1.8;     // steady walk speed",
                    "bounty = 20;   // $20 gold reward per kill",
                    "twr_dmg = 35;  // melee damage to blocking towers",
                    "core_dmg = 40; // Core damage if Scout leaks past defense",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 10,
        tag: "L10",
        folder: "10_Waves_And_Runners",
        short_title: "Waves & Runners",
        title: "Wave Spawner Portal, Runners & Win/Loss",
        stage: 4,
        goal: "Launch timed waves from Monster Bases, unlock fast Phantom Runners & activate Core Victory / Defeat rules!",
        verify: "Press F5 -> Stage 3 & Stage 4: Scouts & Runners march around Rocks; [F3] shows paths; beating waves triggers Victory!",
        files: [
            {
                label: "scr_ws_waves",
                asset_path: "scripts/scr_ws_waves/scr_ws_waves.gml",
                event_name: "Script",
                block_tag: "[LESSON 10]",
                summary: "Uncomment ws_check_match_result() Victory/Defeat checker.",
                lines: [
                    "// Called each frame by o_ws_core Step once Lesson 10 is uncommented",
                    "function ws_check_match_result() {",
                    "    if (!instance_exists(o_ws_core) || !variable_instance_exists(o_ws_core,",
                    "      \"game_state\")) return;",
                    "    if (o_ws_core.game_state != \"playing\") return;",
                    "",
                    "    // 1. Defeat rule: Core hit points reached 0",
                    "    if (o_ws_core.cur_hp <= 0) {",
                    "        o_ws_core.cur_hp = 0;",
                    "        o_ws_core.game_state = \"defeat\";",
                    "        ws_sfx(notice, 0.55, 150);",
                    "        return;",
                    "    }",
                    "",
                    "    // 2. Victory rule: every spawner finished all waves AND 0 monsters remain alive",
                    "    if (global.ws_stage >= 3 && instance_exists(o_ws_spawner) &&",
                    "      !instance_exists(o_ws_mon_parent)) {",
                    "        var all_done = true; // assume done until any spawner disagrees",
                    "        with (o_ws_spawner) {",
                    "            if (!variable_instance_exists(id, \"all_waves_done\") || !all_waves_done)",
                    "      all_done = false;",
                    "        }",
                    "        if (all_done) {",
                    "            o_ws_core.game_state = \"victory\";",
                    "            global.ws_stage_done[global.ws_stage] = true; // mark stage cleared on Hub!",
                    "            ws_sfx(moneysound, 0.55, 200);",
                    "        }",
                    "    }",
                    "}",
                ]
            },
            {
                label: "spawner Create",
                asset_path: "objects/o_ws_spawner/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 10]",
                summary: "Load ws_get_stage_waves() schedule for current stage.",
                lines: [
                    "// 1. Shrink 200x200 Monster Base sprite cleanly to 90x90 & draw behind monsters",
                    "image_xscale = 0.45;",
                    "image_yscale = 0.45;",
                    "depth = -4;",
                    "",
                    "// 2. Detect which Stage (3..7) this Spawner belongs to",
                    "var st_num = global.ws_stage;",
                    "if (room == rm_Stage3_MonsterPath)           st_num = 3;",
                    "else if (room == rm_Stage4_WavesAndCore)     st_num = 4;",
                    "else if (room == rm_Stage5_UpgradesWalls)    st_num = 5;",
                    "else if (room == rm_Stage6_SynergiesSpecials) st_num = 6;",
                    "else if (room == rm_Stage7_FullMiniGame)     st_num = 7;",
                    "",
                    "// 3. Load wave array from ws_get_stage_waves() and initialize wave cursors",
                    "waves = ws_get_stage_waves(st_num); // array of { name, count, interval, types }",
                    "cur_wave = 0;                       // index into waves[] currently spawning",
                    "spawned_in_wave = 0;                // monsters spawned so far in current wave",
                    "spawn_timer = 1.0;                  // 1.0s initial delay before first spawn",
                    "wave_gap_timer = 0;                 // 3.0s breather between consecutive waves",
                    "all_waves_done = (array_length(waves) == 0); // true once final monster spawns",
                ]
            },
            {
                label: "spawner Step",
                asset_path: "objects/o_ws_spawner/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 10]",
                summary: "Count down timers & spawn enemy waves in order.",
                lines: [
                    "// 1. Stop completely once every wave in waves[] has finished spawning",
                    "if (all_waves_done) exit;",
                    "",
                    "var dt = ws_dt();",
                    "if (dt <= 0) exit; // pause freezes wave timers",
                    "",
                    "// 2. If resting between waves, count down the 3.0s breather gap first",
                    "if (wave_gap_timer > 0) {",
                    "    wave_gap_timer -= dt;",
                    "    exit;",
                    "}",
                    "",
                    "// 3. Count down spawn_timer & spawn next enemy centered inside the 90x90 Base",
                    "var w = waves[cur_wave];",
                    "spawn_timer -= dt;",
                    "if (spawn_timer <= 0) {",
                    "    // Cycle evenly across wave's enemy list using mod (%)",
                    "    var mon_type = w.types[spawned_in_wave mod array_length(w.types)];",
                    "    instance_create_layer(x + 45, y + 45, \"Instances\", mon_type);",
                    "    spawned_in_wave += 1;",
                    "",
                    "    // 4. Advance to next wave or mark this Spawner finished",
                    "    if (spawned_in_wave >= w.count) {",
                    "        if (cur_wave + 1 < array_length(waves)) {",
                    "            cur_wave += 1;",
                    "            spawned_in_wave = 0;",
                    "            wave_gap_timer = 3.0; // 3-second breather before next wave",
                    "            spawn_timer = 0.4;",
                    "        } else {",
                    "            all_waves_done = true;",
                    "        }",
                    "    } else {",
                    "        spawn_timer = w.interval; // wait wave's interval before next spawn",
                    "    }",
                    "}",
                ]
            },
            {
                label: "spawner Draw",
                asset_path: "objects/o_ws_spawner/Draw_0.gml",
                event_name: "Draw",
                block_tag: "[LESSON 10]",
                summary: "Draw Monster Base sprite & active wave banner.",
                lines: [
                    "// Draw Monster Base sprite & active wave title centered above the 90px portal",
                    "draw_self();",
                    "if (array_length(waves) > 0 && !all_waves_done) {",
                    "    ws_draw_text(x + 45, y - 6, waves[cur_wave].name, ws_col_red(), 0.65, fa_center,",
                    "      fa_bottom);",
                    "}",
                    "exit;",
                ]
            },
            {
                label: "fast Create",
                asset_path: "objects/o_ws_mon_fast/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 10]",
                summary: "Set Phantom Runner stats: 140 HP, 3.4 spd, $35 bounty.",
                lines: [
                    "// 1. Run o_ws_mon_parent Create first",
                    "event_inherited();",
                    "",
                    "// 2. Customize fast Runner stats (nearly double Scout speed!)",
                    "_maxh = 140;   // slightly tougher than Scout",
                    "_h = _maxh;",
                    "spd = 3.4;     // fast dash speed (Frost slow helps catch them!)",
                    "bounty = 35;   // $35 gold reward per kill",
                    "twr_dmg = 45;  // melee bite damage to towers",
                    "core_dmg = 55; // Core damage on escape",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 11,
        tag: "L11",
        folder: "11_Upgrades_Sell_And_Walls",
        short_title: "Upgrades & Walls",
        title: "Upgrades [U], 60% Sell [X] & Fortress Wall",
        stage: 5,
        goal: "Add Lv 1-3 Upgrades [U], 60% Sell refunds [X]/Right-click & 600 HP Fortress Walls with Phalanx (-20% dmg).",
        verify: "Press F5 -> Stage 5: Upgrade Archer [U], Right-click to Sell +60% & place a Wall below the starter Wall for Phalanx!",
        files: [
            {
                label: "scr_ws_upgrades",
                asset_path: "scripts/scr_ws_upgrades/scr_ws_upgrades.gml",
                event_name: "Script",
                block_tag: "[LESSON 11]",
                summary: "Uncomment ws_upgrade_tower() (Lv 1-3) & ws_sell_tower() (60%).",
                lines: [
                    "// Upgrades tower twr by +1 level (max Lv 3), healing it to full & boosting max HP",
                    "function ws_upgrade_tower(twr) {",
                    "    if (!instance_exists(twr) || !instance_exists(o_ws_core)) return false;",
                    "    if (!variable_instance_exists(twr, \"lv\")) return false;",
                    "    if (twr.lv >= 3) return false; // already at max level 3",
                    "",
                    "    // 1. Compute upgrade cost: base upg_cost + $40 per existing upgrade",
                    "    var info = ws_tower_info(twr.object_index);",
                    "    var price = info.upg_cost + twr.lv * 40;",
                    "    if (o_ws_core.money < price) return false;",
                    "",
                    "    // 2. Pay gold, bump lv, and record spent total for 60% Sell calculation",
                    "    o_ws_core.money -= price;",
                    "    twr.lv += 1;",
                    "    twr.total_invested += price;",
                    "",
                    "    // 3. Fortress Walls gain +250 HP/lv; other towers gain +50 HP/lv (full heal!)",
                    "    var hp_gain = (twr.object_index == o_ws_wall) ? 250 : 50;",
                    "    twr.max_hp += hp_gain;",
                    "    twr.cur_hp = twr.max_hp;",
                    "",
                    "    // 4. Mark Coach goal + play golden ring, LV! popup & coin sound",
                    "    global.ws_stats.used_upgrade = true;",
                    "    ws_vfx_ring(twr.x, twr.y, 8, 42, make_color_rgb(245, 196, 81), 0.35, 2);",
                    "    ws_vfx_popup(twr.x, twr.y - 20, \"LV \" + string(twr.lv) + \"!\", make_color_rgb(245,",
                    "      196, 81));",
                    "    ws_sfx(moneysound, 0.35, 60);",
                    "    return true;",
                    "}",
                    "",
                    "// Sells tower twr, refunding 60% of total_invested back into o_ws_core.money",
                    "function ws_sell_tower(twr) {",
                    "    if (!instance_exists(twr) || !instance_exists(o_ws_core)) return;",
                    "    if (!variable_instance_exists(twr, \"total_invested\")) return;",
                    "",
                    "    // 1. Refund 60% of build + all upgrades spent on this tower",
                    "    var refund = round(twr.total_invested * 0.60);",
                    "    o_ws_core.money += refund;",
                    "    ws_vfx_popup(twr.x, twr.y - 16, \"+$\" + string(refund), make_color_rgb(245, 196,",
                    "      81));",
                    "    ws_vfx_burst(twr.x, twr.y, 8, make_color_rgb(245, 196, 81), 30, 90, 0.3, 3);",
                    "    ws_sfx(moneysound, 0.3, 60);",
                    "",
                    "    // 2. Clear Inspector panel if this tower was selected, then destroy instance",
                    "    if (global.ws_inspect == twr) {",
                    "        global.ws_inspect = noone;",
                    "    }",
                    "    instance_destroy(twr);",
                    "}",
                ]
            },
            {
                label: "wall Create",
                asset_path: "objects/o_ws_wall/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 11]",
                summary: "Inherit parent tower rules (600 HP + Phalanx armor synergy).",
                lines: [
                    "// Inherits 600 HP + automatic Phalanx check (2+ touching Walls = -20% melee dmg!)",
                    "event_inherited();",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 12,
        tag: "L12",
        folder: "12_Frost_And_Cannon",
        short_title: "Frost & Cannon",
        title: "Frost Slow + Cannon Shatter (+25%) Combo",
        stage: 6,
        goal: "Add the 40% slow Frost Tower and 95px splash Cannon Tower that deals +25% bonus SHATTER damage to chilled enemies!",
        verify: "Press F5 -> Stage 6: Frost [4] chills foes in cyan & Cannon [5] blasts them with SHATTER! (+25% dmg) popups!",
        files: [
            {
                label: "frost Create",
                asset_path: "objects/o_ws_frost/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 12]",
                summary: "Inherit parent stats for Frost Tower.",
                lines: [
                    "// Inherits HP, level & range drawing; slow aura is checked in o_ws_mon_parent Step!",
                    "event_inherited();",
                ]
            },
            {
                label: "frost Draw",
                asset_path: "objects/o_ws_frost/Draw_0.gml",
                event_name: "Draw",
                block_tag: "[LESSON 12]",
                summary: "Draw icy cyan 40% slow aura circle (145px + 20px/lv).",
                lines: [
                    "// 1. Draw translucent icy blue 40% slow zone (145px base + 20px per upgrade level)",
                    "var rng = ws_tower_info(o_ws_frost).range + lv * 20;",
                    "draw_set_alpha(0.08);",
                    "draw_set_color(make_color_rgb(100, 235, 255));",
                    "draw_circle(x, y, rng, false);",
                    "draw_set_alpha(0.42);",
                    "draw_circle(x, y, rng, true);",
                    "draw_set_alpha(1);",
                    "draw_set_color(c_white);",
                    "",
                    "// 2. Call parent Draw so Frost sprite, upgrade pips, selection & HP bar render cleanly",
                    "event_inherited();",
                    "exit;",
                ]
            },
            {
                label: "cannon Create",
                asset_path: "objects/o_ws_cannon/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 12]",
                summary: "Init Cannon stats (rate 1.70s, range 260px, dmg 55).",
                lines: [
                    "// 1. Run o_ws_tower_parent Create first",
                    "event_inherited();",
                    "",
                    "// 2. Copy Cannon stats from ws_tower_info()",
                    "var info = ws_tower_info(o_ws_cannon);",
                    "rate = info.rate; // slow heavy reload (base 1.70s)",
                    "rng = info.range; // long artillery radius (base 260px)",
                    "dmg = info.dmg;   // splash impact damage (base 55)",
                    "timer = 0;        // ready to shoot immediately",
                ]
            },
            {
                label: "cannon Step",
                asset_path: "objects/o_ws_cannon/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 12]",
                summary: "Target foes & fire explosive o_ws_shell projectiles.",
                lines: [
                    "// 1. Run parent tower Step (handles 0-HP destruction)",
                    "event_inherited();",
                    "",
                    "var dt = ws_dt();",
                    "if (dt <= 0) exit;",
                    "",
                    "// 2. Recompute upgraded reload rate, range & splash damage",
                    "var info = ws_tower_info(o_ws_cannon);",
                    "rate = max(0.85, info.rate - lv * 0.22); // -0.22s faster reload per lv",
                    "rng  = info.range + lv * 25;             // +25px range per lv",
                    "dmg  = info.dmg + lv * 22;               // +22 splash damage per lv",
                    "",
                    "// 3. Count down reload timer; when ready, fire an explosive shell at target's spot",
                    "timer = max(0, timer - dt);",
                    "if (timer <= 0) {",
                    "    var tgt = ws_find_target(x, y, rng, target_mode);",
                    "    if (tgt != noone) {",
                    "        var dir = point_direction(x, y, tgt.x, tgt.y);",
                    "        image_angle = dir - 90; // rotate upward-facing Cannon sprite toward target",
                    "",
                    "        // Unlike Arrow, Shell flies to fixed (aim_x, aim_y) & splashes 95px radius!",
                    "        var sh = instance_create_layer(x, y, \"Instances\", o_ws_shell);",
                    "        sh.aim_x = tgt.x;",
                    "        sh.aim_y = tgt.y;",
                    "        sh.dmg = dmg;",
                    "        sh.owner_twr = id;",
                    "",
                    "        ws_vfx_burst(x, y, 5, make_color_rgb(255, 175, 90), 30, 85, 0.22, 2.5);",
                    "        ws_sfx(shot, 0.36, 90);",
                    "        timer = rate;",
                    "    }",
                    "}",
                ]
            },
            {
                label: "shell Create",
                asset_path: "objects/o_ws_shell/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 12]",
                summary: "Init shell speed (420px/s) & 95px blast radius.",
                lines: [
                    "aim_x = x;         // world X destination to explode at (set by Cannon)",
                    "aim_y = y;         // world Y destination to explode at (set by Cannon)",
                    "dmg = 55;          // splash damage dealt to every monster in blast radius",
                    "splash_r = 95;     // explosion radius in pixels",
                    "spd = 420;         // flight speed in px/sec",
                    "owner_twr = noone; // Cannon tower id",
                    "image_xscale = 0.55; // shrink projectile cleanly",
                    "image_yscale = 0.55;",
                    "depth = -15;       // draw flying shell above towers (-10)",
                ]
            },
            {
                label: "shell Step",
                asset_path: "objects/o_ws_shell/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 12]",
                summary: "Explode on arrival dealing 95px AoE (+25% Shatter bonus).",
                lines: [
                    "var dt = ws_dt();",
                    "if (dt <= 0) exit;",
                    "",
                    "// 1. Fly steadily toward the locked destination (aim_x, aim_y)",
                    "var dir = point_direction(x, y, aim_x, aim_y);",
                    "var step_dist = spd * dt;",
                    "image_angle = dir;",
                    "",
                    "// 2. Detonate when within max(16, step_dist) pixels of aim spot",
                    "if (point_distance(x, y, aim_x, aim_y) <= max(16, step_dist)) {",
                    "    // Collect hit targets first before calling ws_damage_monster (safe if one dies!)",
                    "    var hit_list = [];",
                    "    var ex = aim_x;",
                    "    var ey = aim_y;",
                    "    var sr = splash_r;",
                    "    with (o_ws_mon_parent) {",
                    "        if (_h > 0 && point_distance(ex, ey, x, y) <= sr) {",
                    "            array_push(hit_list, id);",
                    "        }",
                    "    }",
                    "    // Pass kind=\"cannon\" so Frost-slowed monsters take +25% SHATTER! damage",
                    "    for (var i = 0; i < array_length(hit_list); i++) {",
                    "        ws_damage_monster(hit_list[i], dmg, \"cannon\", owner_twr);",
                    "    }",
                    "",
                    "    // Orange shockwave ring + fire burst, then destroy shell",
                    "    ws_vfx_ring(aim_x, aim_y, 10, splash_r, make_color_rgb(255, 145, 77), 0.34, 2.5);",
                    "    ws_vfx_burst(aim_x, aim_y, 12, make_color_rgb(255, 190, 90), 50, 150, 0.34, 3);",
                    "    instance_destroy();",
                    "} else {",
                    "    x += lengthdir_x(step_dist, dir);",
                    "    y += lengthdir_y(step_dist, dir);",
                    "}",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 13,
        tag: "L13",
        folder: "13_Tesla_And_Shields",
        short_title: "Tesla & Shields",
        title: "Tesla Coil Chain Lightning vs Cyan Shields",
        stage: 6,
        goal: "Add Tesla Coils that arc electricity across 3+lv unique enemies (+35% vs Shield!) & Aegis Guardians (120 Cyan Shield).",
        verify: "Press F5 -> Stage 6: Build Tesla [6] to shred Cyan Shielded Aegis Guardians and clear all 4 waves!",
        files: [
            {
                label: "tesla Create",
                asset_path: "objects/o_ws_tesla/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 13]",
                summary: "Init Tesla stats (range 220px, dmg 38, max_chains 3).",
                lines: [
                    "// 1. Run o_ws_tower_parent Create first",
                    "event_inherited();",
                    "",
                    "// 2. Load Tesla Coil stats from ws_tower_info()",
                    "var info = ws_tower_info(o_ws_tesla);",
                    "rate = info.rate; // base shock cooldown (1.15s)",
                    "rng = info.range; // initial target search radius (220px)",
                    "dmg = info.dmg;   // electric damage per enemy hit (38 base; +35% vs Shield!)",
                    "max_chains = 3;   // max enemies zapped per shot (3 + lv)",
                    "timer = 0;",
                ]
            },
            {
                label: "tesla Step",
                asset_path: "objects/o_ws_tesla/Step_0.gml",
                event_name: "Step",
                block_tag: "[LESSON 13]",
                summary: "Jump chain lightning across 3+lv unique enemies (+35% vs Shield).",
                lines: [
                    "// 1. Run parent tower Step (handles 0-HP destruction)",
                    "event_inherited();",
                    "",
                    "var dt = ws_dt();",
                    "if (dt <= 0) exit;",
                    "",
                    "// 2. Update upgraded reload speed, range, damage & chain count",
                    "var info = ws_tower_info(o_ws_tesla);",
                    "rate = max(0.55, info.rate - lv * 0.14);",
                    "rng  = info.range + lv * 25;",
                    "dmg  = info.dmg + lv * 14;",
                    "max_chains = 3 + lv; // 3 jumps at Lv0 -> up to 6 jumps at Lv3!",
                    "",
                    "// 3. Count down shock cooldown & search for initial target",
                    "timer = max(0, timer - dt);",
                    "if (timer <= 0) {",
                    "    var first = ws_find_target(x, y, rng, target_mode);",
                    "    if (first != noone) {",
                    "        var hit_ids = [first]; // list of monsters already zapped in this chain",
                    "        var pts = [{ x: x, y: y - 10 }, { x: first.x, y: first.y }]; // bolt vertices",
                    "        var cur_x = first.x;   // current arc endpoint X",
                    "        var cur_y = first.y;   // current arc endpoint Y",
                    "",
                    "        // 4. Hop up to (max_chains - 1) additional times to closest unseen foe <= 150px",
                    "        repeat (max_chains - 1) {",
                    "            var next_m = noone; // closest next monster found this hop",
                    "            var best_d = 150;   // maximum lightning jump reach in pixels",
                    "            with (o_ws_mon_parent) {",
                    "                if (_h <= 0) continue;",
                    "                var d = point_distance(cur_x, cur_y, x, y);",
                    "                if (d < best_d) {",
                    "                    var seen = false; // prevent zapping the same monster twice",
                    "                    for (var j = 0; j < array_length(hit_ids); j++) {",
                    "                        if (hit_ids[j] == id) { seen = true; break; }",
                    "                    }",
                    "                    if (!seen) {",
                    "                        best_d = d;",
                    "                        next_m = id;",
                    "                    }",
                    "                }",
                    "            }",
                    "            if (next_m == noone) break; // no more nearby enemies to chain into",
                    "            array_push(hit_ids, next_m);",
                    "            array_push(pts, { x: next_m.x, y: next_m.y });",
                    "            cur_x = next_m.x;",
                    "            cur_y = next_m.y;",
                    "        }",
                    "",
                    "        // 5. Draw electric polyline & apply \"tesla\" damage (+35% vs Cyan Shields!)",
                    "        ws_vfx_bolt(pts, make_color_rgb(100, 235, 255), 0.22);",
                    "        for (var i = 0; i < array_length(hit_ids); i++) {",
                    "            var m = hit_ids[i];",
                    "            if (instance_exists(m)) {",
                    "                ws_vfx_burst(m.x, m.y, 4, make_color_rgb(100, 235, 255), 35, 95, 0.22,",
                    "      2);",
                    "                ws_damage_monster(m, dmg, \"tesla\", id);",
                    "            }",
                    "        }",
                    "        ws_sfx(lazer, 0.26, 90);",
                    "        timer = rate;",
                    "    }",
                    "}",
                ]
            },
            {
                label: "shield Create",
                asset_path: "objects/o_ws_mon_shield/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 13]",
                summary: "Set Aegis Guardian stats: 150 HP + 120 Cyan Energy Shield.",
                lines: [
                    "// 1. Run o_ws_mon_parent Create first",
                    "event_inherited();",
                    "",
                    "// 2. Customize Aegis Guardian stats (protected by a Cyan Energy Shield!)",
                    "_maxh = 150;              // armored hull HP under shield",
                    "_h = _maxh;",
                    "max_shield = 120;         // cyan Shield absorbs damage before red HP is hurt",
                    "shield_hp = max_shield;   // Arrows deal 0.50x to Shield; Tesla deals 1.35x!",
                    "spd = 1.5;                // slower heavy pace",
                    "bounty = 50;              // $50 gold reward per kill",
                    "twr_dmg = 60;             // heavy melee damage to blocking towers",
                    "core_dmg = 70;            // Core damage on escape",
                ]
            },
        ]
    });
    array_push(steps, {
        num: 14,
        tag: "L14",
        folder: "14_Orbital_Laser_And_Boss",
        short_title: "Laser & Boss",
        title: "Orbital Laser [Q] & Final Blood Boss Battle",
        stage: 7,
        goal: "Unlock the Commander's Orbital Laser ($120, 140px blast for 220 dmg) & wake up the 800 HP Final Blood Boss!",
        verify: "Press F5 -> Stage 7: Press [Q] & click waves to fire Orbital Laser, defeat the Blood Boss & beat the game!",
        files: [
            {
                label: "scr_ws_laser",
                asset_path: "scripts/scr_ws_laser/scr_ws_laser.gml",
                event_name: "Script",
                block_tag: "[LESSON 14]",
                summary: "Uncomment ws_fire_laser(lx, ly) ($120, 15s CD, 140px / 220 dmg).",
                lines: [
                    "// Fires a 140px Orbital Laser strike at (lx, ly) costing $120 & 15s cooldown",
                    "function ws_fire_laser(lx, ly) {",
                    "    // 1. Check Core exists, cooldown is 0, and wallet has >= $120",
                    "    if (!instance_exists(o_ws_core)) return false;",
                    "    if (o_ws_core.laser_cd > 0 || o_ws_core.money < 120) return false;",
                    "",
                    "    // 2. Spend $120, start 15s cooldown & trigger strong camera shake",
                    "    o_ws_core.money -= 120;",
                    "    o_ws_core.laser_cd = 15.0;",
                    "    global.ws_stats.used_laser = true;",
                    "    global.ws_shake = 8;",
                    "",
                    "    // 3. Draw dramatic cyan blast ring, particle explosion & laser sound",
                    "    ws_vfx_ring(lx, ly, 10, 145, make_color_rgb(76, 201, 240), 0.45, 3);",
                    "    ws_vfx_burst(lx, ly, 18, make_color_rgb(100, 235, 255), 60, 190, 0.4, 3);",
                    "    ws_sfx(lazer, 0.45, 100);",
                    "",
                    "    // 4. Snapshot all monsters inside 140px radius, then deal 220 damage to each",
                    "    var hit_list = [];",
                    "    with (o_ws_mon_parent) {",
                    "        if (variable_instance_exists(id, \"_h\") && _h > 0 && point_distance(lx, ly, x, y)",
                    "      <= 140) {",
                    "            array_push(hit_list, id);",
                    "        }",
                    "    }",
                    "    for (var i = 0; i < array_length(hit_list); i++) {",
                    "        ws_damage_monster(hit_list[i], 220, \"laser\", noone);",
                    "    }",
                    "    return true;",
                    "}",
                ]
            },
            {
                label: "boss Create",
                asset_path: "objects/o_ws_mon_boss/Create_0.gml",
                event_name: "Create",
                block_tag: "[LESSON 14]",
                summary: "Set Blood Boss stats: 800 HP, 1.15 spd, $150 bounty.",
                lines: [
                    "// 1. Run o_ws_mon_parent Create first",
                    "event_inherited();",
                    "",
                    "// 2. Scale down large 200x200 boss sprite & assign massive Boss stats",
                    "image_xscale = 0.42;",
                    "image_yscale = 0.42;",
                    "_maxh = 800;   // huge HP pool (combine Frost + Cannon + Tesla + [Q] Laser!)",
                    "_h = _maxh;",
                    "spd = 1.15;    // slow relentless march",
                    "bounty = 150;  // $150 gold reward if defeated",
                    "twr_dmg = 120; // crushes unprotected towers quickly (use Walls!)",
                    "core_dmg = 200;// devastating hit if Boss reaches your Core",
                ]
            },
        ]
    });
    global.ws_guide_data = steps;
    return global.ws_guide_data;
}
// =========================================================================
// 1. AUTO-DETECTION: Checks live functions/instances to see if Lesson N is active
// =========================================================================
function ws_guide_step_auto(lesson_num) {
    switch (lesson_num) {
        case 1:
            return ws_ui_has_fn("ws_init") && ws_ui_has_fn("ws_dt") && ws_ui_has_fn("ws_tower_info") && ws_ui_has_fn("ws_stage_info");
        case 2:
            return ws_ui_has_fn("ws_vfx_init") && ws_ui_has_fn("ws_vfx_update") && ws_ui_has_fn("ws_vfx_draw");
        case 3:
            return instance_exists(o_ws_core) && variable_instance_exists(o_ws_core, "money");
        case 4:
            return instance_exists(o_ws_gold) && variable_instance_exists(o_ws_gold, "timer");
        case 5:
            return ws_ui_has_fn("ws_find_target") && ws_ui_has_fn("ws_damage_monster") && (!instance_exists(o_ws_dummy) || variable_instance_exists(o_ws_dummy, "bob_t"));
        case 6:
            return instance_exists(o_ws_archer) && variable_instance_exists(o_ws_archer, "timer");
        case 7:
            return instance_exists(o_ws_builder) && variable_instance_exists(o_ws_builder, "grid_x") && variable_instance_exists(o_ws_builder, "can_build");
        case 8:
            return ws_ui_has_fn("ws_grid_ensure") && ws_ui_has_fn("ws_grid_cleanup");
        case 9:
            return (instance_exists(o_ws_mon_parent) && variable_instance_exists(o_ws_mon_parent, "cur_path")) || global.ws_stage_done[3];
        case 10:
            return ws_ui_has_fn("ws_check_match_result") && (!instance_exists(o_ws_spawner) || variable_instance_exists(o_ws_spawner, "waves"));
        case 11:
            return ws_ui_has_fn("ws_upgrade_tower") && ws_ui_has_fn("ws_sell_tower");
        case 12:
            return (instance_exists(o_ws_frost) && variable_instance_exists(o_ws_frost, "lv"))
                || (instance_exists(o_ws_cannon) && variable_instance_exists(o_ws_cannon, "timer"))
                || global.ws_stage_done[6];
        case 13:
            return (instance_exists(o_ws_tesla) && variable_instance_exists(o_ws_tesla, "max_chains"))
                || (instance_exists(o_ws_mon_shield) && variable_instance_exists(o_ws_mon_shield, "shield_hp"))
                || global.ws_stage_done[6];
        case 14:
            return ws_ui_has_fn("ws_fire_laser");
        default:
            return false;
    }
}

// =========================================================================
// 2. PROGRESS LATCHING & STAGE MAPPING (Tracks global.ws_step_done[1..14])
// =========================================================================
// Updates completion status for all 14 lessons (latches instance lessons across rooms)
function ws_guide_refresh_progress() {
    ws_ui_ensure_globals();
    for (var s = 1; s <= 14; s++) {
        var auto_ok = ws_guide_step_auto(s); // live detection result
        if (s == 1 || s == 2 || s == 5 || s == 8 || s == 10 || s == 11 || s == 14) {
            global.ws_step_done[s] = auto_ok || global.ws_step_manual[s];
        } else {
            if (auto_ok) {
                global.ws_step_done[s] = true; // remember once observed in a stage room
            } else {
                global.ws_step_done[s] = global.ws_step_done[s] || global.ws_step_manual[s];
            }
        }
    }
}

// Count total lessons marked [OK] (0..14)
function ws_guide_done_count() {
    var cnt = 0;
    for (var s = 1; s <= 14; s++) {
        if (global.ws_step_done[s]) cnt += 1;
    }
    return cnt;
}

// Return 0-based index (0..13) of the first incomplete lesson
function ws_guide_next_step() {
    for (var s = 1; s <= 14; s++) {
        if (!global.ws_step_done[s]) return s - 1;
    }
    return 13;
}

// Maps Stage 1..7 to the Lesson indices required for that Stage
function ws_guide_stage_step_range(stage_num) {
    switch (stage_num) {
        case 1:  return { first_idx: 0,  last_idx: 5,  label: "LESSONS 01-06" };
        case 2:  return { first_idx: 6,  last_idx: 6,  label: "LESSON 07" };
        case 3:  return { first_idx: 7,  last_idx: 9,  label: "LESSONS 08-10" };
        case 4:  return { first_idx: 9,  last_idx: 9,  label: "LESSON 10" };
        case 5:  return { first_idx: 10, last_idx: 10, label: "LESSON 11" };
        case 6:  return { first_idx: 11, last_idx: 12, label: "LESSONS 12-13" };
        default: return { first_idx: 13, last_idx: 13, label: "LESSON 14" };
    }
}

// Returns the first incomplete prerequisite Lesson index (0..last_idx), or -1 if ready
function ws_guide_stage_next_step(stage_num) {
    var rng = ws_guide_stage_step_range(stage_num);
    for (var idx = 0; idx <= rng.last_idx; idx++) {
        if (!global.ws_step_done[idx + 1]) return idx;
    }
    return -1;
}

// =========================================================================
// 3. MODAL INPUT NAVIGATION & SYNTAX COLORING
// =========================================================================
// Opens the [G] Code Guide modal focused on step_index (or next incomplete lesson)
function ws_guide_open_step(step_index = -1) {
    ws_guide_refresh_progress();
    global.ws_guide_open = true;
    global.ws_guide_step = (step_index >= 0) ? clamp(step_index, 0, 13) : ws_guide_next_step();
    global.ws_guide_file = 0;
    global.ws_guide_scroll = 0;
}

// Handles keyboard arrows, Tab, PageUp/Down, mouse wheel & Esc/G inside modal
function ws_guide_step_input() {
    if (!global.ws_guide_open) return;

    var steps = ws_guide_get_steps();
    var st = steps[clamp(global.ws_guide_step, 0, 13)];
    var file_cnt = array_length(st.files);
    var cur_f = st.files[clamp(global.ws_guide_file, 0, file_cnt - 1)];
    var max_scr = max(0, array_length(cur_f.lines) - 20); // 20 visible lines per view

    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("G"))) {
        global.ws_guide_open = false;
        return;
    }
    if (keyboard_check_pressed(vk_left)) {
        global.ws_guide_step = max(0, global.ws_guide_step - 1);
        global.ws_guide_file = 0;
        global.ws_guide_scroll = 0;
    }
    if (keyboard_check_pressed(vk_right)) {
        global.ws_guide_step = min(13, global.ws_guide_step + 1);
        global.ws_guide_file = 0;
        global.ws_guide_scroll = 0;
    }
    if (keyboard_check_pressed(vk_tab) && file_cnt > 1) {
        global.ws_guide_file = (global.ws_guide_file + 1) mod file_cnt;
        global.ws_guide_scroll = 0;
    }
    if (keyboard_check_pressed(vk_up)) {
        global.ws_guide_scroll = max(0, global.ws_guide_scroll - 2);
    }
    if (keyboard_check_pressed(vk_down)) {
        global.ws_guide_scroll = min(max_scr, global.ws_guide_scroll + 2);
    }
    if (mouse_wheel_up()) {
        global.ws_guide_scroll = max(0, global.ws_guide_scroll - 3);
    }
    if (mouse_wheel_down()) {
        global.ws_guide_scroll = min(max_scr, global.ws_guide_scroll + 3);
    }
    if (keyboard_check_pressed(vk_pageup)) {
        global.ws_guide_scroll = max(0, global.ws_guide_scroll - 12);
    }
    if (keyboard_check_pressed(vk_pagedown)) {
        global.ws_guide_scroll = min(max_scr, global.ws_guide_scroll + 12);
    }
}

// Picks color tint per code line (green comments, cyan functions, lavender keywords)
function ws_guide_line_color(line_str) {
    var t = string_trim(line_str);
    if (t == "") return ws_col_text();
    if (string_copy(t, 1, 2) == "//") return make_color_rgb(134, 179, 146);
    if (string_copy(t, 1, 9) == "function ") return ws_col_cyan();
    if (string_copy(t, 1, 3) == "if " || string_copy(t, 1, 4) == "else"
        || string_copy(t, 1, 4) == "for " || string_copy(t, 1, 7) == "switch "
        || string_copy(t, 1, 5) == "case " || string_copy(t, 1, 7) == "default"
        || string_copy(t, 1, 6) == "return" || string_copy(t, 1, 5) == "with "
        || string_copy(t, 1, 4) == "exit") {
        return make_color_rgb(186, 174, 255);
    }
    return ws_col_text();
}

// =========================================================================
// 4. MODAL RENDERER: Left 14-Lesson Rail + Right Folder/File/Code Viewer
// =========================================================================
function ws_guide_draw_modal(mx, my) {
    var steps = ws_guide_get_steps();
    global.ws_guide_step = clamp(global.ws_guide_step, 0, 13);
    var st = steps[global.ws_guide_step];
    var file_cnt = array_length(st.files);
    global.ws_guide_file = clamp(global.ws_guide_file, 0, file_cnt - 1);
    var cur_f = st.files[global.ws_guide_file];
    var lines = cur_f.lines;
    var total_lines = array_length(lines);
    var vis_lines = 20;
    var max_scr = max(0, total_lines - vis_lines);
    global.ws_guide_scroll = clamp(global.ws_guide_scroll, 0, max_scr);

    // 1. Backdrop + Modal Shell
    draw_set_alpha(0.78);
    draw_set_color(c_black);
    draw_rectangle(0, 0, 1024, 768, false);
    draw_set_alpha(1);
    draw_set_color(c_white);

    ws_draw_panel(18, 16, 1006, 752, ws_col_panel(), ws_col_cyan(), 0.99);

    // 2. Header Bar (y=24..68)
    ws_draw_text(32, 24, "LESSON-BY-LESSON CODE GUIDE  (14 FOLDERS = 50 SINGLE-BLOCK FILES)", ws_col_cyan(), 0.90, fa_left, fa_top);
    ws_draw_text(32, 46, "Open each Lessons/NN folder in Asset Browser -> Uncomment ALL files inside -> Press F5!", ws_col_muted(), 0.68, fa_left, fa_top);

    var done_cnt = ws_guide_done_count();
    ws_draw_text(768, 44, "PROGRESS: " + string(done_cnt) + "/14", ws_col_gold(), 0.84, fa_right, fa_middle);

    var s_num = st.num;
    var auto_ok = ws_guide_step_auto(s_num);
    var cur_done = global.ws_step_done[s_num];
    var mark_lbl = auto_ok ? "AUTO OK" : (global.ws_step_manual[s_num] ? "MARKED OK" : "MARK DONE");
    var mark_col = (auto_ok || cur_done) ? ws_col_emerald() : ws_col_gold();
    if (ws_draw_button(782, 26, 888, 60, mark_lbl, mark_col, !auto_ok, mx, my, 0.68)) {
        global.ws_step_manual[s_num] = !global.ws_step_manual[s_num];
        ws_guide_refresh_progress();
    }
    if (ws_draw_button(896, 26, 994, 60, "CLOSE [G]", ws_col_red(), true, mx, my, 0.72)) {
        global.ws_guide_open = false;
        return;
    }

    // 3. Left 14-Lesson Rail (x=28..264, y=76..729)
    var next_idx = ws_guide_next_step();
    for (var i = 0; i < 14; i++) {
        var s_item = steps[i];
        var ry1 = 76 + i * 47;
        var ry2 = ry1 + 42;
        var is_sel = (i == global.ws_guide_step);
        var is_ok = global.ws_step_done[s_item.num];
        var is_next = (!is_ok && i == next_idx);

        var r_bg = is_sel ? make_color_rgb(38, 54, 82) : make_color_rgb(20, 28, 44);
        var r_brd = is_sel ? ws_col_cyan() : (is_ok ? ws_col_emerald() : (is_next ? ws_col_gold() : make_color_rgb(56, 70, 92)));
        ws_draw_panel(28, ry1, 264, ry2, r_bg, r_brd, 0.96);

        var tag_col = is_sel ? c_white : (is_ok ? ws_col_emerald() : (is_next ? ws_col_gold() : ws_col_muted()));
        ws_draw_text(38, ry1 + 5, s_item.tag + " (" + string(array_length(s_item.files)) + "f)", tag_col, 0.68, fa_left, fa_top);

        var badge_txt = is_ok ? "[OK]" : (is_next ? "[NEXT]" : "[TODO]");
        var badge_col = is_ok ? ws_col_emerald() : (is_next ? ws_col_gold() : ws_col_muted());
        ws_draw_text(254, ry1 + 5, badge_txt, badge_col, 0.62, fa_right, fa_top);

        ws_draw_text(38, ry1 + 21, s_item.short_title, is_sel ? ws_col_cyan() : ws_col_text(), 0.66, fa_left, fa_top);

        if (mx >= 28 && mx <= 264 && my >= ry1 && my <= ry2 && mouse_check_button_pressed(mb_left)) {
            global.ws_guide_step = i;
            global.ws_guide_file = 0;
            global.ws_guide_scroll = 0;
        }
    }

    // 4. Right Lesson Header, Folder Banner & Goal Box (x=276..994, y=76..154)
    ws_draw_panel(276, 76, 994, 154, make_color_rgb(18, 26, 40), ws_col_cyan(), 0.96);
    ws_draw_text(288, 82, "FOLDER: Lessons / " + st.folder + "   (Uncomment ALL files here!)", ws_col_gold(), 0.80, fa_left, fa_top);
    ws_draw_text(288, 102, st.tag + ": " + st.title, ws_col_cyan(), 0.78, fa_left, fa_top);
    draw_set_color(ws_col_text());
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_text_ext_transformed(288, 122, st.goal, 18, 780, 0.68, 0.68, 0);
    draw_set_color(c_white);

    if (ws_draw_button(856, 86, 984, 144, "TEST STAGE " + string(st.stage) + " >", ws_col_emerald(), true, mx, my, 0.68)) {
        global.ws_guide_open = false;
        ws_ui_goto_stage(st.stage);
        return;
    }

    // 5. File-Block Selector Grid (x=276..994, y=160..256)
    var cols = 3;
    var col_w = 234;
    var col_gap = 8;
    var row_h = (file_cnt <= 3) ? 28 : ((file_cnt <= 6) ? 26 : 24);
    var row_gap = 6;
    for (var f = 0; f < file_cnt; f++) {
        var ff = st.files[f];
        var fcol = f mod cols;
        var frow = f div cols;
        var fx1 = 276 + fcol * (col_w + col_gap);
        var fy1 = 160 + frow * (row_h + row_gap);
        var fx2 = fx1 + col_w;
        var fy2 = fy1 + row_h;
        var fsel = (f == global.ws_guide_file);
        var fhover = (mx >= fx1 && mx <= fx2 && my >= fy1 && my <= fy2);
        var fbg = fsel ? make_color_rgb(42, 62, 92) : (fhover ? make_color_rgb(30, 42, 64) : make_color_rgb(20, 28, 42));
        var fbrd = fsel ? ws_col_gold() : ws_col_muted();
        ws_draw_panel(fx1, fy1, fx2, fy2, fbg, fbrd, 0.96);
        ws_draw_text(fx1 + 8, (fy1 + fy2) * 0.5, string(f + 1) + ". " + ff.label, fsel ? ws_col_gold() : ws_col_text(), 0.66, fa_left, fa_middle);
        if (fhover && mouse_check_button_pressed(mb_left)) {
            global.ws_guide_file = f;
            global.ws_guide_scroll = 0;
        }
    }

    // 6. Active File Instruction Bar (x=276..994, y=262..310)
    ws_draw_panel(276, 262, 994, 310, make_color_rgb(20, 30, 46), ws_col_gold(), 0.96);
    ws_draw_text(288, 269, "OPEN: " + cur_f.asset_path + "   |   EVENT: " + cur_f.event_name + "   |   BLOCK: " + cur_f.block_tag, ws_col_cyan(), 0.71, fa_left, fa_top);
    ws_draw_text(288, 289, "DO THIS: Uncomment the single " + cur_f.block_tag + " block — " + cur_f.summary, ws_col_gold(), 0.67, fa_left, fa_top);

    // 7. Scrollable Dark Code Box (x=276..994, y=316..664)
    ws_draw_panel(276, 316, 994, 664, make_color_rgb(10, 14, 24), make_color_rgb(56, 76, 108), 0.99);

    var end_idx = min(total_lines, global.ws_guide_scroll + vis_lines);
    for (var li = global.ws_guide_scroll; li < end_idx; li++) {
        var row_idx = li - global.ws_guide_scroll;
        var ly = 326 + row_idx * 15;
        ws_draw_text(314, ly, string(li + 1), make_color_rgb(94, 114, 142), 0.64, fa_right, fa_top);
        var lstr = lines[li];
        ws_draw_text(324, ly, lstr, ws_guide_line_color(lstr), 0.66, fa_left, fa_top);
    }

    ws_draw_text(982, 324, "Lines " + string(global.ws_guide_scroll + 1) + "-" + string(end_idx) + " / " + string(total_lines), ws_col_muted(), 0.62, fa_right, fa_top);

    if (max_scr > 0) {
        var track_x1 = 978;
        var track_y1 = 374;
        var track_y2 = 602;
        draw_set_color(make_color_rgb(24, 34, 52));
        draw_rectangle(track_x1, track_y1, 986, track_y2, false);
        var scr_ratio = global.ws_guide_scroll / max_scr;
        var thumb_h = max(24, (vis_lines / total_lines) * (track_y2 - track_y1));
        var thumb_y = track_y1 + scr_ratio * ((track_y2 - track_y1) - thumb_h);
        draw_set_color(ws_col_cyan());
        draw_rectangle(track_x1, thumb_y, 986, thumb_y + thumb_h, false);
        draw_set_color(c_white);

        if (ws_draw_button(950, 346, 988, 368, "UP", ws_col_cyan(), global.ws_guide_scroll > 0, mx, my, 0.58)) {
            global.ws_guide_scroll = max(0, global.ws_guide_scroll - 5);
        }
        if (ws_draw_button(950, 608, 988, 630, "DN", ws_col_cyan(), global.ws_guide_scroll < max_scr, mx, my, 0.58)) {
            global.ws_guide_scroll = min(max_scr, global.ws_guide_scroll + 5);
        }
    }

    if (file_cnt > 1) {
        if (ws_draw_button(796, 634, 886, 658, "< FILE", ws_col_cyan(), true, mx, my, 0.62)) {
            global.ws_guide_file = (global.ws_guide_file - 1 + file_cnt) mod file_cnt;
            global.ws_guide_scroll = 0;
        }
        if (ws_draw_button(892, 634, 986, 658, "FILE >", ws_col_cyan(), true, mx, my, 0.62)) {
            global.ws_guide_file = (global.ws_guide_file + 1) mod file_cnt;
            global.ws_guide_scroll = 0;
        }
    }

    // 8. Bottom Check Banner + Prev/Next Lesson Navigation (y=672..740)
    ws_draw_panel(276, 672, 790, 740, make_color_rgb(16, 36, 30), ws_col_emerald(), 0.96);
    ws_draw_text(288, 680, "F5 CHECK:", ws_col_emerald(), 0.72, fa_left, fa_top);
    draw_set_color(ws_col_text());
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_text_ext_transformed(288, 699, st.verify, 18, 700, 0.68, 0.68, 0);
    draw_set_color(c_white);

    if (ws_draw_button(798, 672, 892, 740, "< PREV\nLESSON", ws_col_cyan(), global.ws_guide_step > 0, mx, my, 0.66)) {
        global.ws_guide_step = max(0, global.ws_guide_step - 1);
        global.ws_guide_file = 0;
        global.ws_guide_scroll = 0;
    }
    if (ws_draw_button(900, 672, 994, 740, "NEXT >\nLESSON", ws_col_gold(), global.ws_guide_step < 13, mx, my, 0.66)) {
        global.ws_guide_step = min(13, global.ws_guide_step + 1);
        global.ws_guide_file = 0;
        global.ws_guide_scroll = 0;
    }
}
