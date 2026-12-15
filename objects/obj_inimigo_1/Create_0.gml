image_xscale=1.5;
image_yscale=1.5;
vspeed=0.3;

//timer para o tiro
alarm[0] = game_get_speed (gamespeed_fps)*random_range(1,2);

atirando = function()
{
	var _tiro = instance_create_layer(x,y,"tiros",obj_tiro_inimigo_1);
	_tiro.vspeed = 4;
}


