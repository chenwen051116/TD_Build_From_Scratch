/// @description LESSON 08 — Build & Free the 32x32 mp_grid Navigation Map Around Rocks.

// =========================================================================
// [LESSON 08] Pathfinding Grid Setup & Cleanup (Remove /* below and */ at bottom!)
// =========================================================================
/*
// Called each frame by o_ws_core: builds the 32x32 A* obstacle grid once per room
function ws_grid_ensure() {
    if (!instance_exists(o_ws_core) || !variable_instance_exists(o_ws_core, "grid_ready")) return;
    if (!o_ws_core.grid_ready) {
        o_ws_core.grid_ready = true;
        // Destroy any leftover grid first so repeated room loads never leak RAM
        if (global.ws_grid != noone) mp_grid_destroy(global.ws_grid);
        // Divide room into 32x32 pixel cells for smooth A* enemy pathing
        global.ws_grid = mp_grid_create(0, 0, ceil(room_width / 32), ceil(room_height / 32), 32, 32);
        // Mark every o_ws_rock obstacle instance as an unwalkable solid cell
        mp_grid_add_instances(global.ws_grid, o_ws_rock, false);
    }
}

// Called on Room End / Stage Switch to free the mp_grid cleanly from memory
function ws_grid_cleanup() {
    if (global.ws_grid != noone) {
        mp_grid_destroy(global.ws_grid);
        global.ws_grid = noone;
    }
}
*/
