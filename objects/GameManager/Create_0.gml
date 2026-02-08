/// @description Insert description here
// You can write your code in this editor
instance_create_depth(0,0,0,GameDrawing)
instance_create_depth(room_width/2,room_height,0,obj_player);
instance_create_depth(0,0,0,TutorialManager);

global.gameInstances = [obj_player,obj_obstacle,obj_decoration] // all things to treat specially

prevDistance = 0;
playerDistance = 0;

runTime = 0;

gameEnd = 0;
gameWin = 0;
endAnimation = 0;

obstacleSpawnRate = 1;
enemySpawnRate = 1;
fuelSpawnRate = 2;

obstacleRarity = 100;
patternRarity = 2000;
windRarity = 100;
decoRarity = 20;
fuelRarity = 1111;

enemyCooldown1 = infinity;
enemyCooldown2 = infinity;
enemyCooldown4 = infinity;

function dist_meet_frequency(_rarity) {
	return (floor(playerDistance/_rarity) > floor(prevDistance/_rarity))
}

hitstop = 0;
hitcolor = c_white;
hitlines = [];

maxPlayerFuel = 1200;
playerFuel = maxPlayerFuel;
playerFuelCooldown = 0;
playerStyle = 0;
playerTempStyle = 0;
playerStyleActivity = 0;
maxPlayerStyleActivity = 20000;
playerStyleDisplayDecay = 0;

thresholds = [
	10_000, // 0
	30_000, // 1
	50_000, // 2
	80_000, // 3
	120_000, // 4
	150_000, // 5
	200_000, // 6
	300_000, // 7
	400_000, // 8
	666_666, // 9
	999_999_999
]
currentThreshold = 0;

thresholdTexts = [
	"YOU'VE CAUGHT SOMEONE'S ATTENTION...", // 1
	"KEEP GOING!!", // 2
	"YOUR ENEMIES GROW AGGRESSIVE", // 3
	"AN OMINOUS FEELING OVERCOMES YOU...", // 4
	"SOMETHING IS COMING!", // 5
	"THE CHALLENGER APPEARS!", // 6
	"THE CHALLENGER FALLS...", // 7
	"SOMETHING ELSE IS COMING", // 8
	"THE FINAL CHALLENGER HAS ARRIVED!", // 9
	"THE FINAL CHALLENGER FALLS..." // 10
]

parryStreak = 0;
function player_parry() {
	parryStreak++;
	playerFuelCooldown = 120;
	obj_player.hasDash = true;
	award_style(x,y,global.StyleTypes.PARRY,parryStreak)
	if instance_exists(TutorialManager) {
		TutorialManager.phase2count ++;
	}
}
function player_damage() {
	parryStreak = 0;
	obj_player.iframes = 60;
	if playerFuelCooldown > 0 {
		playerFuelCooldown = 0;
	} else {
		playerFuel -= maxPlayerFuel/8;
	}
	award_style(x,y,global.StyleTypes.DAMAGE,1)
	if instance_exists(TutorialManager) {
		TutorialManager.phase1timer = 400;
	}
}

audio_play_sound(mus_bigmode,100,1);

styleHelpers = [];

function draw_circle_bar(_x,_y,_r,_startAngle,_diff,_weight) {
	for (var _i = 0; abs(_i) < abs(_diff); _i += 0.2*sign(_diff)) {
		draw_circle(_x+lengthdir_x(_r,_startAngle+_i),_y+lengthdir_y(_r,_startAngle+_i),_weight,false);
	}
}