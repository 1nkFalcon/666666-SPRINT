/// @description Insert description here
// You can write your code in this editor
var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

draw_sprite_ext(spr_styledisplay,0,_guiWidth,_guiHeight,16,16,0,c_white,1);

draw_set_halign(fa_right);
draw_set_valign(fa_bottom);

draw_set_font(fnt_base);
var _shake = max(0,playerTempStyle/40)
var _xshake = random_range(-_shake,_shake);
var _yshake = random_range(-_shake,_shake);
draw_text_background(_guiWidth+_xshake,_guiHeight+_yshake,string("{0} STYLE POINTS",playerStyle),4,0,c_blue);

with obj_style_display_helper {
	draw_text_background(_guiWidth-x,y,text,2,0,color);
}


draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_background(_guiWidth/2,48,string("{0}m",playerDistance/20),5,0,#998e1a);
draw_text_background(_guiWidth/2,104,"DISTANCE TRAVELED",3,0,c_black);

draw_set_color(c_black);
var _x, _y;
if instance_exists(GameDrawing) {
	_x = _guiWidth/2 + (obj_player.x - GameDrawing.x) * _guiWidth / room_width;
} else {
	_x = _guiWidth/2
}
_y = _guiHeight/2;
draw_circle_bar(_x,_y,512,225,-90,24);
draw_set_color(c_orange);
draw_circle_bar(_x,_y,512,225,-max(0,90*playerFuel/maxPlayerFuel),20);
draw_set_color(c_green);
draw_circle_bar(_x,_y,512,225,-max(0,90*playerFuelCooldown/120),20);
draw_text_background(_x+lengthdir_x(512,130),_y+lengthdir_y(512,130),"FUEL",3,-50,c_black)

draw_set_color(c_black);
draw_circle_bar(_x,_y,512,-45,90,24);
draw_set_color(c_green);
draw_circle_bar(_x,_y,512,-45,max(0,90*obj_player.Yv/obj_player.maxSpeed),20);
draw_text_background(_x+lengthdir_x(512,50),_y+lengthdir_y(512,50),"SPEED",3,50,c_black)

draw_set_color(c_black);
draw_circle_bar(_x,_y,576,-45,90,24);
draw_set_color(c_green);
draw_circle_bar(_x,_y,576,-45,max(0,90*playerStyleActivity/maxPlayerStyleActivity),20);
draw_text_background(_x+lengthdir_x(576,-50),_y+lengthdir_y(576,-50),"STYLE",3,-50,c_black)

/*
draw_set_color(hitcolor);
if hitstop >= 0 {
	for (var _i = 0; _i < array_length(hitlines); _i++) {
		var _x1 = _guiWidth/2 + lengthdir_x(hitlines[_i][1],hitlines[_i][0])
		var _x2 = _guiWidth/2 + lengthdir_x(hitlines[_i][1]+1000,hitlines[_i][0])
		var _y1 = _guiHeight/2 + lengthdir_y(hitlines[_i][1],hitlines[_i][0])
		var _y2 = _guiHeight/2 + lengthdir_y(hitlines[_i][1]+1000,hitlines[_i][0])
		draw_line_width(_x1,_y1,_x2,_y2,64);
	}
}*/