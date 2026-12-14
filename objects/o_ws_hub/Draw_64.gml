/// @description PRE-ENABLED UI — Draw the 7-Stage Workshop Hub Launcher Menu & [G] 14-Lesson Code Guide!

// 1. Track mouse in GUI space; hide hover/clicks from background when modal is open
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var ui_mx = global.ws_guide_open ? -999 : mx; // disabled coords if modal open
var ui_my = global.ws_guide_open ? -999 : my;

// 2. Paint full-screen dark navy Hub backdrop
draw_set_color(ws_col_bg());
draw_rectangle(0, 0, 1024, 768, false);
draw_set_color(c_white);

// 3. Draw Top Header Banner (title, progress counters & next lesson folder)
ws_draw_panel(28, 14, 996, 128, ws_col_panel(), ws_col_cyan(), 0.96);
ws_draw_text(48, 26, "TD BUILD FROM SCRATCH  —  14 LESSON FOLDERS", ws_col_cyan(), 1.12, fa_left, fa_top);

var steps_done = ws_guide_done_count(); // number of completed lessons (0..14)
var done_cnt = 0;                       // number of cleared stages (0..7)
for (var d = 1; d <= 7; d++) {
    if (global.ws_stage_done[d]) done_cnt += 1;
}
ws_draw_text(976, 28, "LESSONS: " + string(steps_done) + "/14  |  STAGES: " + string(done_cnt) + "/7", ws_col_gold(), 0.88, fa_right, fa_top);

// Show which folder to uncomment next, plus prominent [G] Code Guide button
var guide_steps = ws_guide_get_steps();
var next_idx = ws_guide_next_step();
var next_st = guide_steps[next_idx];
if (steps_done < 14) {
    ws_draw_text(48, 70, "NEXT FOLDER: Lessons/" + next_st.folder + "  (" + next_st.short_title + ")", ws_col_gold(), 0.82, fa_left, fa_top);
    ws_draw_text(48, 94, "Uncomment ALL files in that folder & press F5!  (Press [G] for exact code)", ws_col_text(), 0.72, fa_left, fa_top);
} else {
    ws_draw_text(48, 78, "ALL 14 LESSON FOLDERS ACTIVE! Click any stage below to play!", ws_col_emerald(), 0.90, fa_left, fa_top);
}

if (ws_draw_button(756, 68, 982, 116, "[G] CODE GUIDE (14 LESSONS)", ws_col_gold(), true, ui_mx, ui_my, 0.72)) {
    ws_guide_open_step(-1);
}

// 4. Lay out the 7 Stage cards (Row 0 = 4 cards, Row 1 = 3 centered cards)
var card_w = 226; // width of each card in pixels
var card_h = 252; // height of each card in pixels
var gap = 20;     // horizontal spacing between cards

for (var i = 0; i < 7; i++) {
    var st = stages[i];
    var row = (i < 4) ? 0 : 1;             // cards 0..3 top row, 4..6 bottom row
    var col_idx = (row == 0) ? i : (i - 4);
    var row_x0 = (row == 0) ? 28 : 151;    // center the 3-card bottom row neatly
    var x1 = row_x0 + col_idx * (card_w + gap);
    var y1 = 142 + row * (card_h + 18);
    var x2 = x1 + card_w;
    var y2 = y1 + card_h;

    var cleared = global.ws_stage_done[st.num];
    var rng = ws_guide_stage_step_range(st.num);
    var stage_req = ws_guide_stage_next_step(st.num);
    var brd = cleared ? ws_col_emerald() : ((stage_req == -1) ? ws_col_cyan() : ws_col_gold());
    ws_draw_panel(x1, y1, x2, y2, ws_col_panel(), brd, 0.95);

    ws_draw_text(x1 + 12, y1 + 14, "STAGE " + string(st.num), cleared ? ws_col_emerald() : ws_col_gold(), 0.80, fa_left, fa_top);
    if (cleared) {
        ws_draw_text(x1 + 88, y1 + 16, "[OK]", ws_col_emerald(), 0.64, fa_left, fa_top);
    }

    // Top-right badge displays which Lesson range unlocks this Stage
    var badge_col = (stage_req == -1) ? ws_col_emerald() : ((next_idx >= rng.first_idx && next_idx <= rng.last_idx) ? ws_col_gold() : ws_col_cyan());
    ws_draw_text(x2 - 12, y1 + 15, rng.label, badge_col, 0.60, fa_right, fa_top);

    draw_set_color(c_white);
    draw_text_ext(x1 + 12, y1 + 42, st.title, 18, card_w - 24);
    draw_set_color(ws_col_muted());
    draw_text_ext(x1 + 12, y1 + 92, st.concept, 16, card_w - 24);
    ws_draw_text(x1 + 12, y1 + 162, st.open_files, ws_col_cyan(), 0.64, fa_left, fa_top);

    // Bottom buttons: PLAY opens the room, CODE opens that Stage's next Lesson in [G]
    if (ws_draw_button(x1 + 12, y2 - 48, x1 + 116, y2 - 14, "PLAY [" + string(st.num) + "]", cleared ? ws_col_emerald() : ws_col_cyan(), true, ui_mx, ui_my, 0.78)) {
        ws_ui_goto_stage(st.num);
    }
    if (ws_draw_button(x1 + 122, y2 - 48, x2 - 12, y2 - 14, "CODE", ws_col_gold(), true, ui_mx, ui_my, 0.78)) {
        ws_guide_open_step((stage_req >= 0 && stage_req <= rng.last_idx) ? max(rng.first_idx, stage_req) : rng.first_idx);
    }
}

ws_draw_text(512, 748, "Press [G] for 14-Lesson Folder Guide (all 50 single-block files)  |  Press [1-7] to launch any Stage!", ws_col_muted(), 0.76, fa_center, fa_bottom);

// 5. Render interactive [G] Code Guide modal overlay on top if open
if (global.ws_guide_open) {
    ws_guide_draw_modal(mx, my);
}
