/// @description LESSON 10 — Count Down Spawn Timers & Create Monsters Wave by Wave.

// =========================================================================
// [LESSON 10] Wave Spawner Loop (Uncomment during LESSON 10!)
// =========================================================================
/*
// 1. Stop completely once every wave in waves[] has finished spawning
if (all_waves_done) exit;

var dt = ws_dt();
if (dt <= 0) exit; // pause freezes wave timers

// 2. If resting between waves, count down the 3.0s breather gap first
if (wave_gap_timer > 0) {
    wave_gap_timer -= dt;
    exit;
}

// 3. Count down spawn_timer & spawn next enemy centered inside the 90x90 Base
var w = waves[cur_wave];
spawn_timer -= dt;
if (spawn_timer <= 0) {
    // Cycle evenly across wave's enemy list using mod (%)
    var mon_type = w.types[spawned_in_wave mod array_length(w.types)];
    instance_create_layer(x + 45, y + 45, "Instances", mon_type);
    spawned_in_wave += 1;

    // 4. Advance to next wave or mark this Spawner finished
    if (spawned_in_wave >= w.count) {
        if (cur_wave + 1 < array_length(waves)) {
            cur_wave += 1;
            spawned_in_wave = 0;
            wave_gap_timer = 3.0; // 3-second breather before next wave
            spawn_timer = 0.4;
        } else {
            all_waves_done = true;
        }
    } else {
        spawn_timer = w.interval; // wait wave's interval before next spawn
    }
}
*/
