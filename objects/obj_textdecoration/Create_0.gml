/// @description Insert description here
// You can write your code in this editor
event_inherited();

z = 0;

drawScale = 4;

lifespan = 120;
displayText = [""];
textAngle = random_range(-20,20);
color = c_white;

function draw_text_background(_x,_y,_string,_scale,_angle,_color) {
	draw_set_color(c_white)
	var _displacement = 1*_scale;
	draw_text_transformed(_x-_displacement,_y-_displacement,_string,_scale/4,_scale/4,_angle)
	draw_text_transformed(_x+_displacement,_y+_displacement,_string,_scale/4,_scale/4,_angle)
	draw_set_color(_color)
	draw_text_transformed(_x,_y,_string,_scale/4,_scale/4,_angle)
}

selfDraw = function(_x,_y,_scale) {
	draw_set_halign(fa_center)
	draw_set_valign(fa_center);
	draw_set_font(fnt_base);
	draw_set_alpha(0);
	for (var _i = 0; _i < array_length(displayText); _i++) {
		draw_text_background(
			_x,
			_y+(-z+_i*12)*_scale,
			displayText[_i],
			_scale,
			textAngle,
			make_colour_hsv(color,255*(0.7+0.2*sin(lifespan/8)),255)
		)
	}
	draw_set_alpha(1);
}