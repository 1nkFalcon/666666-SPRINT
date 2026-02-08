/// @description Insert description here
// You can write your code in this editor
var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

var _endAnim = endAnimation * _guiWidth;

draw_sprite_ext(spr_styledisplay,0,_guiWidth + _endAnim,_guiHeight,16,16,0,c_white,1);

draw_set_halign(fa_right);
draw_set_valign(fa_bottom);

draw_set_font(fnt_base);
var _shake = max(0,playerTempStyle/40)
var _xshake = random_range(-_shake,_shake);
var _yshake = random_range(-_shake,_shake);
draw_text_background(_guiWidth+_xshake + _endAnim,_guiHeight+_yshake,string("{0} STYLE POINTS",playerStyle),4,0,c_blue);

with obj_style_display_helper {
	draw_text_background(_guiWidth-x,y,text,2,0,color);
}

draw_set_valign(fa_middle);

draw_text_background(_guiWidth - 32 + _endAnim,104,string(thresholds[currentThreshold]-playerStyle),5,0,#998e1a);
draw_text_background(_guiWidth - 32 + _endAnim,48,"MORE STYLE REQUIRED",3,0,c_black);

draw_set_halign(fa_left);
draw_text_background(32 + _endAnim,_guiHeight-104,string("{0}m",playerDistance/20),5,0,#998e1a);
draw_text_background(32 + _endAnim,_guiHeight-48,"DISTANCE TRAVELED",3,0,c_black);

draw_text_background(32 + _endAnim,104,"RUN TIME",3,0,c_black);
draw_text_background(32 + _endAnim,48,string("{0}SEC",runTime/60),5,0,#998e1a);

draw_set_halign(fa_center);
draw_set_color(c_black);
var _x, _y;
if instance_exists(GameDrawing) {
	_x = _guiWidth/2 + (obj_player.x - GameDrawing.x) * _guiWidth / room_width + _endAnim;
} else {
	_x = _guiWidth/2 + _endAnim;
}
_y = _guiHeight/2;

var _barSpread = 80;

draw_circle_bar(_x,_y,512,180+_barSpread/2,-_barSpread,24);
draw_set_color(c_orange);
draw_circle_bar(_x,_y,512,180+_barSpread/2,-max(0,_barSpread*playerFuel/maxPlayerFuel),20);
draw_set_color(c_green);
draw_circle_bar(_x,_y,512,180+_barSpread/2,-max(0,_barSpread*playerFuelCooldown/120),20);
draw_text_background(_x+lengthdir_x(512,180-_barSpread/2-5),_y+lengthdir_y(512,180-_barSpread/2-5),"FUEL",3,-_barSpread/2-5,c_black)

draw_set_color(c_black);
draw_circle_bar(_x,_y,512,-_barSpread/2,_barSpread,24);
draw_set_color(c_green);
draw_circle_bar(_x,_y,512,-_barSpread/2,max(0,_barSpread*obj_player.Yv/obj_player.maxSpeed),20);
draw_text_background(_x+lengthdir_x(512,_barSpread/2+5),_y+lengthdir_y(512,_barSpread/2+5),"SPEED",3,_barSpread/2+5,c_black)

draw_set_color(c_black);
draw_circle_bar(_x,_y,576,-_barSpread/2,_barSpread,24);
draw_set_color(c_green);
draw_circle_bar(_x,_y,576,-_barSpread/2,max(0,_barSpread*playerStyleActivity/maxPlayerStyleActivity),20);
draw_text_background(_x+lengthdir_x(576,-_barSpread/2-5),_y+lengthdir_y(576,-_barSpread/2-5),"STYLE",3,-_barSpread/2-5,c_black)

draw_set_color(c_black);
draw_set_alpha(0.8);
draw_rectangle(0,0,_endAnim,_guiHeight,false);

var _bossExists = false;
with obj_enemy {
	if boss {
		_bossExists = true;
	}
}

if _bossExists {
	_barSpread = 60;
	draw_set_color(c_black);
	draw_circle_bar(_x,_y+128,576,90-_barSpread/2,_barSpread,24);
	draw_set_color(c_green);
	var _percentage = (playerStyle - thresholds[currentThreshold-1])/(thresholds[currentThreshold]-thresholds[currentThreshold-1]);
	show_debug_message(_percentage);
	draw_circle_bar(_x,_y+128,576,90+_barSpread/2,-_barSpread*max(0,1-_percentage),20);
	draw_text_background(_x,_y-576,"PROGRESS",3,0,c_red)
}

var _lines = [
	string("STYLE EARNED (YOUR GOAL): {0}",playerStyle),
	string("DISTANCE TRAVELLED: {0}m",playerDistance/20),
	string("TIME SURVIVED: {0}SEC",runTime/60),
	"",
	gameWin ? "CONGRATULATIONS! YOU WON!" : "BETTER LUCK NEXT TIME.",
	gameWin ? "YOUR TIME ACTS AS YOUR \"SCORE\". CAN YOU DO BETTER?" :  "WHY NOT GIVE IT ANOTHER SHOT?",
	"",
	"THANKS FOR PLAYING!",
	"GAME BY 1NKFALCON AND PYXIS",
	"PRESS [P] TO TRY ANOTHER RUN"
]

draw_set_halign(fa_left);
draw_set_valign(fa_top);
for (var _i = 0; _i < array_length(_lines); _i++) {
	draw_text_background(32-_guiWidth+_endAnim,64*(_i+1),_lines[_i],4,0,c_blue)
}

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