xsp=0;
var sliderindex = obj_crank.index * 2;

if (keyboard_check(ord("A"))) {
	xsp = -sliderindex;
    image_index = 1;
} else if (keyboard_check(ord("D"))) {
	xsp = sliderindex;
    image_index = 1;
} else {
	image_index = 0;
}

if (!place_meeting(x, y+1, obj_solid)) {
    ysp += delta_time / 1000000 * a;
    xsp *= 2;
    // In Air
} else {
    if (keyboard_check(ord("W"))) {
    	ysp = -sqrt(2 * a * 2);
        // 1x während Jump
        audio_play_sound(sfx_jump, 0, false, 1, 0, random_range(0.8, 1.2));
    } else {
        ysp -= 0.0001;
    }
}
move_and_collide(xsp, ysp, obj_solid);

if (place_meeting(x,y, obj_spike)) {
    audio_play_sound(sfx_die, 0, false, 1, 0, random_range(0.8, 1.2));
	room_restart();
}
if (place_meeting(x,y, obj_flag)) {
    audio_play_sound(sfx_win, 0, false, 1, 0, random_range(0.8, 1.2));
	room_goto_next();
}