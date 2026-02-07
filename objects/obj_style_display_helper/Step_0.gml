/// @description Insert description here
// You can write your code in this editor

var _targetx = order >= 0 ? 0 : -256;

if abs(x - _targetx) < 0.1 && order < 0 {
	instance_destroy();
}

x += (_targetx - x) / 8;
y += (style_position(order) - y) / 8