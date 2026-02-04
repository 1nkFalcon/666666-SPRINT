// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function freeze(_duration,_soundid=-1) {
	MiscellaneousScriptz.hitstop = max(MiscellaneousScriptz.hitstop,_duration);
	audio_pause_all();
	if _soundid != -1 {
		audio_play_sound(_soundid,0,0);
	}
}

function collision_special(_x) {
	if place_meeting(_x,obj_player.y,obj_player) {
		if abs(obj_player.z - z) < 32 {
			return true;
		}
	}
	return false;
}