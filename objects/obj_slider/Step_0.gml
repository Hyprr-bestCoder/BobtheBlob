if (keyboard_check_pressed(vk_left) and index >= 2) {
	index --;
}

if (keyboard_check_pressed(vk_right) and index <= 10) {
	index ++;
}

image_index = round(index - 1);
