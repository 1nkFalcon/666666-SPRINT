/// @description Insert description here
// You can write your code in this editor
event_inherited();

if GameManager.hitstop <= 0 {
	Zv -= 0.2;
	if z < 0 {
		Xv = 0;
		Yv = 0;
		Zv = 0;
		z = 0;
		ignorePlayerMovement = false;
	}
}