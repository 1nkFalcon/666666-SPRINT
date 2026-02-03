/// @description Insert description here
// You can write your code in this editor
instance_create_depth(room_width/2,room_height,0,obj_player);
instance_create_depth(0,0,0,GameDrawing)

global.gameInstances = [obj_player,obj_obstacle,obj_decoration] // all things to treat specially

spawnCooldown = 0;
decoCooldown = 0;

prevDistance = 0;
playerDistance = 0;

hitstop = 0;