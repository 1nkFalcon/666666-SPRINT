/// @description Insert description here
// You can write your code in this editor
event_inherited();

if GameManager.hitstop <= 0 {
	if (x < 0 && Xv < 0) || (x > room_width && Xv > 0) {
		Xv *= -random_range(1,2);
	}
}