/// @description Insert description here
// You can write your code in this editor
if GameManager.hitstop <= 0 {
	x += Xv;
	y += Yv;
	
	Yv += 0.1;
	
	if y > room_height + 32 {
		if collision_special(x) {
			if obj_player.dashTime > 0 {
				freeze(40,c_purple,snd_deflect);
				audio_play_sound(snd_refuel,0,0);
				award_style(x,y,global.StyleTypes.HARVEST,1)
				GameManager.player_parry();
				repeat(5) {
					instance_create_depth(x,y,0,obj_projectile)
				}
			}
			
			GameManager.playerFuel += GameManager.maxPlayerFuel * 0.5;
		}
		instance_destroy(); 
	};
	
	z = 64 + 32*sin(y/200);
}