/// @description PRE-ENABLED UI — Hub Keyboard Shortcuts ([G] Code Guide, [1-7] Stages).

// 1. Re-evaluate which Lesson folders (1..14) are active each frame
ws_guide_refresh_progress();

// 2. When [G] Code Guide modal is open, route keys/scroll exclusively to it
if (global.ws_guide_open) {
    ws_guide_step_input();
    exit;
}

// 3. Pressing [G] opens the next incomplete Lesson inside the Code Guide
if (keyboard_check_pressed(ord("G"))) {
    ws_guide_open_step(-1);
    exit;
}

// 4. Number keys [1]..[7] jump straight into Stages 1..7
for (var k = 1; k <= 7; k++) {
    if (keyboard_check_pressed(ord(string(k))) || keyboard_check_pressed(vk_numpad0 + k)) {
        ws_ui_goto_stage(k);
        exit;
    }
}
