GameManager.playerDistance = 0;
//GameManager.playerStyle = 0;

GameManager.playerFuel = 600;
GameManager.runTime = 0;

if keyboard_check(ord("P")) instance_destroy();

step++;

switch phase {
	case 0:
		phase0movement += abs(obj_player.x - phase0prevx);
		phase0prevx = obj_player.x;
		if phase0movement > 2000 {
			phase++;
		}
		break;
	case 1:
		if (step % 120) == 0 {
			for (var _i = 0; _i < room_width; _i += 32) {
				create_obstacle(_i,0,0,,,10,,false)
			}
		}
		if phase1timer <= 0 {
			phase++;
			instance_destroy(obj_obstacle);
		}
		phase1timer--;
		break;
	case 2:
		if (step % 120) == 0 {
			for (var _i = random(256); _i < room_width; _i += 256) {
				create_obstacle(_i,0,0,,,10,,true)
			}
		}
		if phase2count >= 4 {
			phase++;
			instance_destroy(obj_obstacle);
		}
		break;
	case 3:
		if (step % 120) == 0 {
			for (var _i = random(256); _i < room_width; _i += 256) {
				create_obstacle(_i,0,0,,,10,,true)
			}
			for (var _j = 0; _j < 4; _j++) {
				for (var _i = random(256); _i < room_width; _i += 256) {
					create_obstacle(_i,-32*(1+_j),0,,,10,,false)
				}
			}
		}
		if phase2count >= 8 {
			phase++;
			instance_destroy(obj_obstacle);
		}
		break;
	case 4:
		if (step % 120) == 0 {
			for (var _i = random(256); _i < room_width; _i += 256) {
				create_obstacle(_i,0,0,,,10,,true)
			}
			for (var _j = 0; _j < 4; _j++) {
				for (var _i = random(256); _i < room_width; _i += 256) {
					create_obstacle(_i,-32*(1+_j),0,,,10,,false)
				}
			}
		}
		if phase2count >= 8 {
			phase++;
			instance_destroy(obj_obstacle);
		}
		break;
}