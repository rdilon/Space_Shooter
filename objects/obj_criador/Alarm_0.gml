//criando power ups
instance_create_layer(random_range(32,256),-32,"criador", obj_power_up_tiro);
alarm[0] = game_get_speed(gamespeed_fps)*10;