if (keyboard_check(vk_enter) or keyboard_check(vk_space) or mouse_check_button_pressed(mb_left)) {
	room_goto_next();
    audio_play_sound(sfx_click, 0, false, 1, 0, random_range(0.8, 1.2));
}