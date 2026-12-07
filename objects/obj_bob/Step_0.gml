ysp+=0.1;
xsp=0;

var sliderindex = obj_slider.index;

if (keyboard_check(ord("A"))) {
	xsp = -sliderindex;
}
if (keyboard_check(ord("D"))) {
	xsp = sliderindex;
}

if (place_meeting(x, y+1, obj_solid)) {
	ysp=0;
    if (keyboard_check(ord("W"))) {
    	ysp=-2;
    }
}
move_and_collide(xsp, ysp, obj_solid);

if (place_meeting(x,y, obj_spike)) {
	room_restart();
}
if (place_meeting(x,y, obj_flag)) {
	room_goto_next();
}