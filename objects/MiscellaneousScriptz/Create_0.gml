/// @description Insert description here
// You can write your code in this editor
instance_create_depth(room_width/2,room_height,0,obj_player);
instance_create_depth(0,0,0,GameDrawing)

global.gameInstances = [obj_player,obj_obstacle,obj_decoration] // all things to treat specially

prevDistance = 0;
playerDistance = 0;

obstacleRarity = 100;
patternRarity = 2000;
windRarity = 100;
decoRarity = 20;

function dist_meet_frequency(_rarity) {
	return (floor(playerDistance/_rarity) > floor(prevDistance/_rarity))
}

hitstop = 0;

audio_play_sound(mus_temp,-1,1);