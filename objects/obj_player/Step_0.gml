/// @description Insert description here
// You can write your code in this editor


var _keyDashPressed = keyboard_check_pressed(vk_shift) * takeInput;
if _keyDashPressed {
	dashBuffer = 20;
}
var _keyJumpPressed = keyboard_check_pressed(vk_space) * takeInput;
if _keyJumpPressed {
	jumpBuffer = 20;
}

if GameManager.hitstop <= 0 {
	var _keyLeft = keyboard_check(vk_left) || keyboard_check(ord("A"));
	var _keyRight = keyboard_check(vk_right) || keyboard_check(ord("D"));
	
	var _keyUp = keyboard_check(vk_up) || keyboard_check(ord("W"));
	var _keyDown = keyboard_check(vk_down) || keyboard_check(ord("S"));

	//var _keyJump = keyboard_check(vk_up) || keyboard_check(ord("W")) || keyboard_check(vk_space);
	//var _keyJumpPressed = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_space);

	var _keyJump = keyboard_check(vk_space) * takeInput;

	var _xInput = _keyRight - _keyLeft;
	var _zInput = _keyUp - _keyDown;
	_xInput *= takeInput;
	_zInput *= takeInput;
	
	var _grounded = z <= 0;
	
	loop_sound(_xInput != 0 && _grounded,snd_slide)
	loop_sound(_xInput == 0 && _grounded,snd_drift)
	loop_sound(!_grounded,snd_hover)
	
	if _grounded {
		z = 0;
	}
	
	if dashTime < 0 {
		Xv += _xInput * (_grounded ? groundAcceleration : airAcceleration);
		Xv *= (_grounded ? groundFriction : airFriction);
	}

	if x < 0 && Xv < 0 {
		Xv -= 1;
		Xv *= -1.5;
	}
	if x > room_width && Xv > 0 {
		Xv += 1;
		Xv *= -1.5;
	}
	
	if dashTime < 0 {
		Zv -= 0.2;
	}
	
	if _grounded {
		Zv = 0;
		hasDash = true;
	}
	if _keyJump && jumpBuffer > 0 && z == 0 {
		jumpBuffer = 0;
		Zv = 4.5;
		jumping = true;
		audio_play_sound(snd_jump,0,0)
	}
	
	if (!_keyJump && jumping) || Zv < 0 {
		jumping = false;
		if Zv > 0 {
			Zv *= 0.2
		}
	}
	if dashBuffer > 0 && hasDash && dashTime < 10 {
		dashBuffer = 0;
		dashTime = dashMaxTime+1;
		hasDash = false;
		audio_play_sound(snd_dash,0,0)
	}
	
	if dashTime == dashMaxTime {
		Xv = _xInput * 20;
		Zv = _zInput * 2;
		Yv += 2;
		repeat (30) {
			instance_create_depth(x+random_range(-512,512),y-random_range(256,512),0,obj_windeffect);
		}
		Rv = 10;
	}
	
	if iframes >= 0 {
		image_alpha = 0.5+0.5*sin(iframes*2*pi/10);
	} else {
		image_alpha = 0;
	}

	x += Xv;
	z += Zv;
	GameManager.playerDistance += Yv;
	
	Yv += (baseSpeed - Yv) / 100;
	
	jumpBuffer--;
	dashBuffer--;
	dashTime --;
	iframes--;
}