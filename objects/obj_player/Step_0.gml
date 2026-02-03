/// @description Insert description here
// You can write your code in this editor
if MiscellaneousScriptz.hitstop <= 0 {
	var _keyLeft = keyboard_check(vk_left) || keyboard_check(ord("A"));
	var _keyRight = keyboard_check(vk_right) || keyboard_check(ord("D"));

	var _keyJump = keyboard_check(vk_up) || keyboard_check(ord("W")) || keyboard_check(vk_space);

	var _xInput = _keyRight - _keyLeft;

	var _grounded = z <= 0;

	Xv += _xInput * (_grounded ? groundAcceleration : airAcceleration);
	Xv *= (_grounded ? groundFriction : airFriction);

	if x < 0 && Xv < 0 {
		Xv -= 1;
		Xv *= -0.5;
	}
	if x > room_width && Xv > 0 {
		Xv += 1;
		Xv *= -0.5;
	}

	Zv -= 0.1;

	if _grounded {
		Zv = 0;
	}
	if _keyJump && z == 0 {
		Zv = 4;
	}

	x += Xv;
	z += Zv;
	MiscellaneousScriptz.playerDistance += Yv;
}