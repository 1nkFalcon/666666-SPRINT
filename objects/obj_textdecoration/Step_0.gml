/// @description Insert description here
// You can write your code in this editor
x += Xv;
y += Yv;

if y > room_height { instance_destroy(); };

if lifespan <= 0 {
	instance_destroy();
}

z += (64 - z) / 8;

lifespan--