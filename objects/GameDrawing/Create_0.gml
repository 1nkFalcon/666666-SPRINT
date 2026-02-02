/// @description Insert description here
// You can write your code in this editor

gameInstances = [obj_player,obj_obstacle] // all things to treat specially

horizonHeight = room_height/2; // height at which the horizon STARTS
horizonWidth = 128; // width of the horizon

closeWidth = room_width * 2; // how wide the world is at the player's perspective

function translate_point(_x,_y) {
	var _xdiff = _x - obj_player.x;
	var _ypercentage = _y / room_height;
	
	//_ypercentage = 2-2/(1+_ypercentage);
	_ypercentage = 1/(1-power(_ypercentage,4)/2)-1;
	
	var _startx = _xdiff / room_width * horizonWidth;
	var _endx = _xdiff / room_width * closeWidth;
	var _fx = lerp(_startx,_endx,_ypercentage) + room_width/2;
	var _fy = lerp(horizonHeight,room_height,_ypercentage);
	var _scale = lerp(0.05,5,_ypercentage)
	return [_fx, _fy, _scale];
}