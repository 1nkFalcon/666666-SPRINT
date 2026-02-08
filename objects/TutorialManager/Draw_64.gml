phaseText = [
	"USE [A] [D] or [L ARROW] [R ARROW] to strafe!"
]

var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_text_background(_guiWidth/2,_guiHeight/2,phaseText[phase],4,0,c_black)