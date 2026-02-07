/// @description Insert description here
// You can write your code in this editor

var _guiHeight = display_get_gui_height();

if time < 240 {
	y += ((_guiHeight/4) - y) / 20;
} else {
	y -= 10;
	if y < -512 {
		instance_destroy();
	}
}

time++;