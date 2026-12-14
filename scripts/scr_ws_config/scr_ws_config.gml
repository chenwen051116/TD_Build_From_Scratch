/// @description LESSON 01 — Global State, Master Tower Stats, Stage Catalog, Wave Tables & Delta Time.
/// EVERYTHING IS COMMENTED OUT BEFORE LESSON 01. Remove /* and */ during LESSON 01!

// =========================================================================
// [LESSON 01] Game Config & Shared Globals (Remove /* below and */ at bottom!)
// =========================================================================
/*
// Reset per-match HUD selection and live tutorial goal counters
function ws_reset_stage_stats() {
    global.ws_selected_slot = -1; // -1 = no hotbar tower selected to build
    global.ws_inspect = noone;    // instance id of clicked tower, or noone
    global.ws_laser_aim = false;  // true while Commander is aiming [Q] Laser

    // Coach goal flags tracked live during each stage (0..2 goals per room)
    global.ws_stats = {
        gold_ticks: 0,           // times a Gold Mine paid out (+$25)
        dummies_hit: 0,          // Training Dummies defeated (HP reached 0)
        towers_built: 0,         // towers placed on grid by player
        used_speed_or_pause: false, // toggled [Space] Pause or [F] 2x/3x speed
        used_upgrade: false,     // upgraded any tower with [U] or button
        used_phalanx: false,     // 2+ touching Walls activated -20% armor
        used_shatter: false,     // Cannon hit a Frost-slowed monster (+25%)
        used_tesla_shield: false,// Tesla zapped a Cyan Shield (+35%)
        used_laser: false,       // fired [Q] Orbital Laser at enemies
        used_f3: false,          // toggled [F3] A* debug paths
        inspected_tower: false,  // clicked Archer in Stage 1 to view range
        called_wave: false       // pressed [N] to call next wave early
    };
}

// One-time startup: sets GUI resolution and world-wide globals (runs safely multiple times)
function ws_init() {
    // Guard: skip if we already ran ws_init() once before
    if (variable_global_exists("ws_initialized") && global.ws_initialized) {
        return;
    }
    global.ws_initialized = true;

    randomize();                  // pick a fresh random seed every launch
    display_set_gui_size(1024, 768); // lock HUD coordinates to 1024x768

    global.ws_speed = 1;          // game speed multiplier: 1x, 2x, or 3x
    global.ws_paused = false;     // true pauses combat/waves/timers cleanly
    global.ws_muted = false;      // [M] toggles sound effects on/off
    global.ws_debug = false;      // [F3] shows green/cyan A* enemy paths
    global.ws_grid = noone;       // mp_grid handle for 32x32 A* pathfinding
    global.ws_stage = 0;          // 0 = Hub Menu, 1..7 = current Stage room
    global.ws_stage_done = array_create(8, false); // cleared status per stage
    global.ws_sfx_cd = {};        // tracks last play time per sound (anti-spam)

    ws_reset_stage_stats();
}

// Single source of truth for all 6 tower stats (cost, HP, range, rate, dmg, color)
function ws_tower_info(obj) {
    // Each struct field: key=[1-6], cost=build $, upg_cost=upgrade base $,
    // hp=max health, range=px radius, rate=sec cooldown, dmg=base value, col=tint
    switch (obj) {
        case o_ws_gold:
            return { name: "Gold Mine", short_name: "Gold", key: 1, cost: 100, upg_cost: 100, hp: 160, range: 0, rate: 2.2, dmg: 25, desc: "Earns +25 gold every 2.2s (+12 per level).", col: make_color_rgb(245, 196, 81) };
        case o_ws_archer:
            return { name: "Archer Tower", short_name: "Archer", key: 2, cost: 120, upg_cost: 120, hp: 180, range: 230, rate: 0.70, dmg: 32, desc: "Fast homing arrows (+14 dmg & +25 range/lv).", col: make_color_rgb(56, 211, 159) };
        case o_ws_wall:
            return { name: "Fortress Wall", short_name: "Wall", key: 3, cost: 75, upg_cost: 80, hp: 600, range: 0, rate: 0, dmg: 0, desc: "Blocks monsters! 2 adjacent walls gain Phalanx (-20% dmg).", col: make_color_rgb(148, 163, 184) };
        case o_ws_frost:
            return { name: "Frost Tower", short_name: "Frost", key: 4, cost: 160, upg_cost: 150, hp: 200, range: 145, rate: 0, dmg: 0, desc: "Slows monsters 40% & sets up Cannon Frost Shatter (+25%).", col: make_color_rgb(100, 235, 255) };
        case o_ws_cannon:
            return { name: "Cannon Tower", short_name: "Cannon", key: 5, cost: 220, upg_cost: 200, hp: 220, range: 260, rate: 1.70, dmg: 55, desc: "95px splash bomb! Deals +25% SHATTER vs chilled enemies.", col: make_color_rgb(255, 145, 77) };
        case o_ws_tesla:
            return { name: "Tesla Coil", short_name: "Tesla", key: 6, cost: 250, upg_cost: 220, hp: 200, range: 220, rate: 1.15, dmg: 38, desc: "Chains lightning across 3+lv foes (+35% vs Cyan Shield).", col: make_color_rgb(76, 201, 240) };
        default:
            return { name: "Unknown", short_name: "?", key: 0, cost: 0, upg_cost: 0, hp: 100, range: 0, rate: 1, dmg: 0, desc: "", col: c_white };
    }
}

// Metadata for Stages 1-7: room asset, unlocked hotbar towers, starting gold, Core HP, goals
function ws_stage_info(stage_num) {
    // unlocked_towers=[] hides hotbar in Stage 1; start_gold/core_hp set Core init
    switch (stage_num) {
        case 1:
            return {
                num: 1, rm: rm_Stage1_FirstTowers, title: "1. First Towers: Gold & Archer",
                concept: "Create & Step events, timers, targeting, and bullets.",
                open_files: "Lessons/01..06 (Config..Archer)",
                unlocked_towers: [], start_gold: 200, core_hp: 500,
                goals: ["Watch Gold Mine earn 2 ticks", "Watch Archer defeat 2 Dummies", "Click Archer to inspect range"],
                tip: "Notice how Gold counts down timer -> +$25, while Archer spawns o_ws_arrow!"
            };
        case 2:
            return {
                num: 2, rm: rm_Stage2_GridBuilding, title: "2. Grid Placement & Gold",
                concept: "64x64 grid snapping with floor(mouse_x/64)*64 + 32.",
                open_files: "Lessons/07_Grid_Builder",
                unlocked_towers: [o_ws_gold, o_ws_archer], start_gold: 400, core_hp: 500,
                goals: ["Build a Gold Mine [1]", "Build an Archer Tower [2]", "Defeat 4 Training Dummies"],
                tip: "Press [1] or [2], move mouse inside the green zone, and Left-Click to build!"
            };
        case 3:
            return {
                num: 3, rm: rm_Stage3_MonsterPath, title: "3. Monsters, Rocks & Paths",
                concept: "mp_grid_create + mp_grid_path steer enemies around rocks.",
                open_files: "Lessons/08_Rocks .. 10_Waves",
                unlocked_towers: [o_ws_gold, o_ws_archer], start_gold: 420, core_hp: 500,
                goals: ["Press [F3] to view mp_grid paths", "Build 2 towers along the lane", "Defeat all 8 Scouts"],
                tip: "Press [F3] anytime to reveal the cyan A* path lines monsters follow!"
            };
        case 4:
            return {
                num: 4, rm: rm_Stage4_WavesAndCore, title: "4. Timed Waves & Core HP",
                concept: "Wave lists, spawn intervals, Core HP, Pause [Space] & 2x/3x [F].",
                open_files: "Lessons/10_Waves_And_Runners",
                unlocked_towers: [o_ws_gold, o_ws_archer], start_gold: 460, core_hp: 500,
                goals: ["Try Pause [Space] or Speed [F]", "Survive or Call Wave 2 [N]", "Win all 3 waves"],
                tip: "Monsters split around the middle rocks! [N] calls the next wave for +$60."
            };
        case 5:
            return {
                num: 5, rm: rm_Stage5_UpgradesWalls, title: "5. Upgrades, Selling & Walls",
                concept: "Parent inheritance, upgrades [U], selling [X], and Phalanx synergy.",
                open_files: "Lessons/11_Upgrades_Sell_And_Walls",
                unlocked_towers: [o_ws_gold, o_ws_archer, o_ws_wall], start_gold: 520, core_hp: 500,
                goals: ["Upgrade any tower [U]", "Place 2 adjacent Walls (Phalanx)", "Win all 3 waves"],
                tip: "Build 2 Walls side by side in the narrow gate to trigger silver Phalanx armor!"
            };
        case 6:
            return {
                num: 6, rm: rm_Stage6_SynergiesSpecials, title: "6. Frost, Cannon & Tesla Shields",
                concept: "Damage rules: Frost Shatter (+25% Cannon) & Tesla vs Energy Shields.",
                open_files: "Lessons/12_Frost .. 13_Tesla",
                unlocked_towers: [o_ws_gold, o_ws_archer, o_ws_wall, o_ws_frost, o_ws_cannon, o_ws_tesla], start_gold: 700, core_hp: 600,
                goals: ["Trigger Frost Shatter (Frost+Cannon)", "Zap a Shielded enemy with Tesla", "Win all 4 waves"],
                tip: "Aegis Guardians have Cyan Shields that halve arrows -> zap them with Tesla [6]!"
            };
        default:
            return {
                num: 7, rm: rm_Stage7_FullMiniGame, title: "7. Full Mini-TD & Blood Boss!",
                concept: "Combining dual spawners, synergies, Orbital Laser [Q], and Boss fight.",
                open_files: "Lessons/14_Orbital_Laser_And_Boss",
                unlocked_towers: [o_ws_gold, o_ws_archer, o_ws_wall, o_ws_frost, o_ws_cannon, o_ws_tesla], start_gold: 850, core_hp: 750,
                goals: ["Build defenses & upgrade a tower", "Fire Orbital Laser [Q] ($120)", "Defeat the Blood Boss & Win!"],
                tip: "Two portals attack at once! Combine Frost + Cannon + Tesla and [Q] Laser!"
            };
    }
}

// Enemy wave schedule for Stages 3-7 (consumed by o_ws_spawner in Lesson 10)
function ws_get_stage_waves(stage_num) {
    // Each wave struct: name=banner text, count=spawns, interval=sec gap, types=enemy list
    switch (stage_num) {
        case 3:
            return [{ name: "Wave 1: Scouts", count: 8, interval: 1.5, types: [o_ws_mon_scout] }];
        case 4:
            return [
                { name: "Wave 1: Scouts",  count: 6, interval: 1.5, types: [o_ws_mon_scout] },
                { name: "Wave 2: Runners", count: 6, interval: 1.3, types: [o_ws_mon_scout, o_ws_mon_fast] },
                { name: "Wave 3: Rush!",   count: 8, interval: 1.1, types: [o_ws_mon_scout, o_ws_mon_fast] }
            ];
        case 5:
            return [
                { name: "Wave 1: Scouts",   count: 7,  interval: 1.4, types: [o_ws_mon_scout] },
                { name: "Wave 2: Phantoms", count: 7,  interval: 1.2, types: [o_ws_mon_scout, o_ws_mon_fast] },
                { name: "Wave 3: Siege",    count: 10, interval: 1.0, types: [o_ws_mon_fast, o_ws_mon_scout] }
            ];
        case 6:
            return [
                { name: "Wave 1: Warmup",   count: 6, interval: 1.3, types: [o_ws_mon_scout] },
                { name: "Wave 2: Swarm",    count: 8, interval: 1.1, types: [o_ws_mon_fast, o_ws_mon_scout] },
                { name: "Wave 3: Shields",  count: 6, interval: 1.5, types: [o_ws_mon_shield, o_ws_mon_scout] },
                { name: "Wave 4: Phalanx!", count: 9, interval: 1.1, types: [o_ws_mon_shield, o_ws_mon_fast] }
            ];
        case 7:
            return [
                { name: "Wave 1: Vanguard", count: 5, interval: 1.4, types: [o_ws_mon_scout] },
                { name: "Wave 2: Flankers", count: 6, interval: 1.2, types: [o_ws_mon_fast, o_ws_mon_scout] },
                { name: "Wave 3: Shields",  count: 5, interval: 1.4, types: [o_ws_mon_shield, o_ws_mon_fast] },
                { name: "Wave 4: Heavy",    count: 7, interval: 1.1, types: [o_ws_mon_shield, o_ws_mon_fast] },
                { name: "Wave 5: BOSS!",    count: 3, interval: 2.0, types: [o_ws_mon_boss, o_ws_mon_shield, o_ws_mon_fast] }
            ];
        default:
            return [];
    }
}

// Convert microseconds since last frame -> seconds, clamped at 0.05s to stop lag jumps
function ws_real_dt() {
    return min(0.05, delta_time / 1000000.0);
}

// Scaled gameplay delta-time: returns 0 if paused/ended, else real_dt * 1x/2x/3x speed
function ws_dt() {
    if (global.ws_paused) return 0;
    if (instance_exists(o_ws_core) && o_ws_core.game_state != "playing") return 0;
    return ws_real_dt() * global.ws_speed;
}

// Play sound at volume vol (0..1) unless muted or still inside cd_ms cooldown window
function ws_sfx(snd, vol, cd_ms) {
    if (global.ws_muted || !audio_exists(snd)) return;
    var key = string(snd);        // struct key for this sound asset
    var now = current_time;       // ms since game started
    if (variable_struct_exists(global.ws_sfx_cd, key)) {
        if (now - variable_struct_get(global.ws_sfx_cd, key) < cd_ms) return;
    }
    variable_struct_set(global.ws_sfx_cd, key, now);
    audio_sound_gain(snd, vol, 0);
    audio_play_sound(snd, 10, false);
}

// Safely switch rooms: free any active mp_grid first so memory never leaks
function ws_goto_stage(stage_num) {
    if (global.ws_grid != noone) {
        mp_grid_destroy(global.ws_grid);
        global.ws_grid = noone;
    }
    ws_reset_stage_stats();
    global.ws_paused = false;
    global.ws_stage = clamp(stage_num, 0, 7);

    if (global.ws_stage == 0) {
        room_goto(rm_Hub);
    } else {
        var st = ws_stage_info(global.ws_stage); // lookup target room asset
        room_goto(st.rm);
    }
}
*/
