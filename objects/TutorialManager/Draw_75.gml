phaseText = [
	[
		"USE [A] [D] or [L ARROW] [R ARROW] to strafe!",
		"[MOVE AROUND TO CONTINUE]"
	], [
		"PRESS [SPACE] TO JUMP",
		"HOLD [SPACE] TO JUMP HIGHER",
		"USE THIS AND STRAFING TO AVOID OBSTACLES"
	], [
		"PRESS [SHIFT] TO DASH",
		"DASH INTO GREEN OBJECTS TO PARRY THEM",
	], [
		"PARRY GREEN OBJECTS TO GET [STYLE]",
		"THIS IS THE GOAL OF THE GAME -- ",
		"--  TO AMASS STYLE POINTS"
	], [
		"YOUR NEXT STYLE GOAL IS IN THE TOP RIGHT",
		"(THOUGH IT DOESNT MATTER FOR THIS TUTORIAL)"
	], [
		"IF YOU RUN OUT OF FUEL YOUR RUN ENDS",
		"PICK UP FUEL CANISTERS TO REFUEL YOUR ROCKET",
		"ALSO, YOU CAN PRESS [F11] TO FULLSCREEN THE GAME"
	], [
		"PARRY AIRBORNE BIOHAZARD BARRELS TO GET FUEL & STYLE",
		"THESE DROP FROM DEAD ENEMIES,",
		"AND ARE THE BEST SOURCE OF STYLE",
		"YOU MUST BE DASHING TO PARRY THESE"
	],[
		"TAKING DAMAGE LOSES SPEED, STYLE, AND FUEL",
		"SPEED GETS YOU MORE STYLE AND STYLE GETS YOU MORE SPEED",
		"TO FINISH THE TUTORIAL (AS WELL AS SKIP IT ON FUTURE RUNS),",
		"PRESS [P]"
	]
]

var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

draw_set_valign(fa_middle)
draw_set_halign(fa_center)
for (var _i = 0; _i < array_length(phaseText[phase]); _i++) {
	draw_text_background(_guiWidth/2,_guiHeight/4+64*_i,phaseText[phase][_i],4,5,c_black)
}