/// @description Insert description here
// You can write your code in this editor

var _guiWidth = display_get_gui_width();

draw_set_halign(fa_center)
draw_set_valign(fa_middle);
draw_text_background(_guiWidth/2,y,text,4,0,make_color_hsv(0,0,255*sin(time*2*pi/60)))