/// @description LESSON 07 — 64x64 Grid Build/Inspect (+ Auto Hooks for Sell & Orbital Laser).

// =========================================================================
// [LESSON 07] Grid Builder Interaction Loop (Uncomment during LESSON 07!)
// =========================================================================
/*
// 1. Do not place/inspect towers behind the open [G] Code Guide modal
if (variable_global_exists("ws_guide_open") && global.ws_guide_open) exit;
if (!instance_exists(o_ws_core) || o_ws_core.game_state != "playing") exit;

// 2. Read which towers are unlocked on the hotbar for this stage
var stage_cfg = ws_stage_info(global.ws_stage);
var unlocked = stage_cfg.unlocked_towers;

// 3. Hotkeys [1-6]: toggle hotbar slot (pressing same key again cancels)
for (var k = 1; k <= array_length(unlocked); k++) {
    if (keyboard_check_pressed(ord(string(k))) || keyboard_check_pressed(vk_numpad0 + k)) {
        var idx = k - 1;
        global.ws_laser_aim = false;
        global.ws_inspect = noone;
        global.ws_selected_slot = (global.ws_selected_slot == idx) ? -1 : idx;
    }
}

// 4. Snap mouse (x, y) to the exact center of the 64x64 tile under the cursor
grid_x = floor(mouse_x / 64) * 64 + 32;
grid_y = floor(mouse_y / 64) * 64 + 32;

// 5. Check whether building is allowed on this snapped 64x64 tile
can_build = false;
if (global.ws_selected_slot >= 0 && global.ws_selected_slot < array_length(unlocked)) {
    var obj = unlocked[global.ws_selected_slot];
    var inf = ws_tower_info(obj);
    // Keep inside playable grass border (x: 128..896, y: 128..576)
    var in_bounds = (grid_x >= 160 && grid_x <= 864 && grid_y >= 160 && grid_y <= 544);
    // Forbid stacking onto existing towers, rocks, Core, Spawners, or Dummies
    var blocked = (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y + 24, o_ws_tower_parent, false, true) != noone)
               || (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y + 24, o_ws_rock, false, true) != noone)
               || (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y + 24, o_ws_core, false, true) != noone)
               || (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y + 24, o_ws_spawner, false, true) != noone)
               || (collision_rectangle(grid_x - 24, grid_y - 24, grid_x + 24, grid_y + 24, o_ws_dummy, false, true) != noone);
    can_build = in_bounds && !blocked && (o_ws_core.money >= inf.cost);
}

// 6. Ignore world clicks while cursor is over Top HUD bar (y<80) or Bottom HUD (y>624)
var gui_my = device_mouse_y_to_gui(0);
if (gui_my < 80 || gui_my > 624) exit;

// 7. Auto-hook (Lesson 14): fire Orbital Laser [Q] if aiming mode is active
if (global.ws_laser_aim && ws_ui_has_fn("ws_fire_laser")) {
    if (mouse_check_button_pressed(mb_left)) {
        ws_ui_call("ws_fire_laser", [mouse_x, mouse_y]);
        global.ws_laser_aim = false;
    } else if (mouse_check_button_pressed(mb_right)) {
        global.ws_laser_aim = false;
    }
    exit;
}

// 8. Auto-hook (Lesson 11): Right-click a placed tower directly to Sell (+60%)
if (mouse_check_button_pressed(mb_right) && global.ws_selected_slot == -1 && ws_ui_has_fn("ws_sell_tower")) {
    var r_twr = instance_position(mouse_x, mouse_y, o_ws_tower_parent);
    if (r_twr != noone) {
        ws_ui_call("ws_sell_tower", [r_twr]);
        exit;
    }
}

// 9. Right-click cancels active build slot OR closes Inspector
if (mouse_check_button_pressed(mb_right)) {
    if (global.ws_selected_slot != -1) {
        global.ws_selected_slot = -1;
    } else {
        global.ws_inspect = noone;
    }
    exit;
}

// 10. Left-click: build selected tower on valid grass, OR click tower to inspect it
if (mouse_check_button_pressed(mb_left)) {
    if (global.ws_selected_slot >= 0 && global.ws_selected_slot < array_length(unlocked)) {
        if (can_build) {
            var twr_obj = unlocked[global.ws_selected_slot];
            var inf = ws_tower_info(twr_obj);
            o_ws_core.money -= inf.cost; // pay tower cost
            instance_create_layer(grid_x, grid_y, "Instances", twr_obj);
            global.ws_stats.towers_built += 1;

            ws_vfx_ring(grid_x, grid_y, 8, 42, ws_col_cyan(), 0.28, 2);
            ws_sfx(notice, 0.28, 40);

            // Auto-deselect if we can't afford another copy of this tower
            if (o_ws_core.money < inf.cost) {
                global.ws_selected_slot = -1;
            }
        }
    } else {
        // Check if player clicked an existing tower to open the Inspector
        var clicked = instance_position(mouse_x, mouse_y, o_ws_tower_parent);
        global.ws_inspect = clicked;
        if (clicked != noone && clicked.object_index == o_ws_archer) {
            global.ws_stats.inspected_tower = true;
        }
    }
}
*/
