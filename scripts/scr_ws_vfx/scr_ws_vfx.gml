/// @description LESSON 02 — Particle Bursts, Expanding Rings, Lightning Bolts & Floating Text Popups.
/// EVERYTHING IS COMMENTED OUT BEFORE LESSON 02. Uncomment during LESSON 02!

// =========================================================================
// [LESSON 02] Visual Effects Pool (Remove /* below and */ at bottom!)
// =========================================================================
/*
// 1. Create empty arrays for every effect layer + reset camera shake intensity
function ws_vfx_init() {
    global.ws_particles = []; // flying pixel sparks { x, y, vx, vy, col, life, ... }
    global.ws_rings = [];     // expanding shockwave rings { x, y, r0, r1, life, ... }
    global.ws_bolts = [];     // Tesla chain lightning polylines { pts, col, life }
    global.ws_popups = [];    // rising +$25 / -32 / SHATTER! labels
    global.ws_shake = 0;      // remaining camera shake strength in pixels
}

// 2. Spawn cnt sparks bursting outward in random 360-degree directions
function ws_vfx_burst(px, py, cnt, col, spd_min, spd_max, life, sz) {
    for (var i = 0; i < cnt; i++) {
        var ang = random(360);                 // random travel angle in degrees
        var sp = random_range(spd_min, spd_max); // random speed in px/sec
        array_push(global.ws_particles, {
            x: px, y: py,                      // current world position
            vx: lengthdir_x(sp, ang),          // horizontal velocity (px/sec)
            vy: lengthdir_y(sp, ang),          // vertical velocity (px/sec)
            col: col,
            life: life,                        // remaining seconds alive
            max_life: max(0.05, life),         // starting lifetime (avoids /0 fade)
            sz: sz                             // circle radius in pixels
        });
    }
}

// 3. Queue an expanding circle ring that grows smoothly from r_start -> r_end
function ws_vfx_ring(px, py, r_start, r_end, col, life, thick) {
    array_push(global.ws_rings, {
        x: px, y: py, r0: r_start, r1: r_end,
        col: col, life: life, max_life: max(0.05, life), thick: thick
    });
}

// 4. Queue a jagged lightning chain connecting an array of { x, y } points
function ws_vfx_bolt(pts, col, dur) {
    array_push(global.ws_bolts, {
        pts: pts, col: col, life: dur, max_life: max(0.05, dur)
    });
}

// 5. Spawn rising text popup (slightly jittered horizontally so numbers don't stack)
function ws_vfx_popup(px, py, txt, col) {
    array_push(global.ws_popups, {
        x: px + random_range(-6, 6), y: py - 10,
        txt: txt, col: col, life: 0.75, max_life: 0.75
    });
}

// 6. Tick all VFX pools once per frame (uses ws_real_dt so VFX still animate on Pause)
function ws_vfx_update() {
    var dt = ws_real_dt(); // real frame seconds (keeps UI bursts smooth if paused)
    if (dt <= 0) return;

    global.ws_shake = max(0, global.ws_shake - dt * 18); // decay screen shake smoothly

    // Loop backward (len-1 down to 0) so array_delete never skips the next element!
    for (var i = array_length(global.ws_particles) - 1; i >= 0; i--) {
        var p = global.ws_particles[i];
        p.x += p.vx * dt;
        p.y += p.vy * dt;
        p.life -= dt;
        if (p.life <= 0) array_delete(global.ws_particles, i, 1);
    }
    for (var i = array_length(global.ws_rings) - 1; i >= 0; i--) {
        var rg = global.ws_rings[i];
        rg.life -= dt;
        if (rg.life <= 0) array_delete(global.ws_rings, i, 1);
    }
    for (var i = array_length(global.ws_bolts) - 1; i >= 0; i--) {
        var b = global.ws_bolts[i];
        b.life -= dt;
        if (b.life <= 0) array_delete(global.ws_bolts, i, 1);
    }
    for (var i = array_length(global.ws_popups) - 1; i >= 0; i--) {
        var pop = global.ws_popups[i];
        pop.y -= 28 * dt; // float upward at 28 px/sec
        pop.life -= dt;
        if (pop.life <= 0) array_delete(global.ws_popups, i, 1);
    }
}

// 7. Render rings, sparks, lightning bolts & popups in world space (called by o_ws_coach)
function ws_vfx_draw() {
    // Expanding shockwave rings
    for (var i = 0; i < array_length(global.ws_rings); i++) {
        var rg = global.ws_rings[i];
        var prog = 1 - (rg.life / rg.max_life); // 0.0 at spawn -> 1.0 at finish
        var rad = lerp(rg.r0, rg.r1, prog);     // blend radius between r0 and r1
        draw_set_alpha(clamp(rg.life / rg.max_life, 0, 1));
        draw_set_color(rg.col);
        draw_circle(rg.x, rg.y, rad, true);
    }
    // Flying particle dots
    for (var i = 0; i < array_length(global.ws_particles); i++) {
        var p = global.ws_particles[i];
        draw_set_alpha(clamp(p.life / p.max_life, 0, 1));
        draw_set_color(p.col);
        draw_circle(p.x, p.y, p.sz, false);
    }
    // Electric lightning segments with random +/-9px midpoint jitter
    for (var i = 0; i < array_length(global.ws_bolts); i++) {
        var b = global.ws_bolts[i];
        draw_set_alpha(clamp(b.life / b.max_life, 0, 1));
        draw_set_color(b.col);
        for (var k = 0; k < array_length(b.pts) - 1; k++) {
            var p1 = b.pts[k];
            var p2 = b.pts[k + 1];
            var midx = (p1.x + p2.x) * 0.5 + random_range(-9, 9);
            var midy = (p1.y + p2.y) * 0.5 + random_range(-9, 9);
            draw_line_width(p1.x, p1.y, midx, midy, 2.5);
            draw_line_width(midx, midy, p2.x, p2.y, 2.5);
        }
    }
    // Floating text popups (+$25, -32, SHATTER!)
    for (var i = 0; i < array_length(global.ws_popups); i++) {
        var pop = global.ws_popups[i];
        draw_set_alpha(clamp(pop.life / pop.max_life, 0, 1));
        ws_draw_text(pop.x, pop.y, pop.txt, pop.col, 0.72, fa_center, fa_bottom);
    }
    // Always restore default draw alpha & white color after custom drawing
    draw_set_alpha(1);
    draw_set_color(c_white);
}
*/
