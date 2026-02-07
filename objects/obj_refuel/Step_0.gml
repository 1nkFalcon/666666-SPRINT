/// @description Insert description here
// You can write your code in this editor
if GameManager.hitstop <= 0 {
	x += Xv;
	y += Yv;
	
	z = obj_player.z;
	
	if y > room_height + 32 {
		if collision_special(x) {
			award_style(x,y,global.StyleTypes.REFUEL,1)
			GameManager.playerFuel += GameManager.maxPlayerFuel * 0.5;
			freeze(30,c_purple,snd_refuel)
		}
		instance_destroy(); 
	};
	
	z = 64 + 32*sin(y/200);
}