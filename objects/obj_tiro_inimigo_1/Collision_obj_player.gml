instance_destroy();
//criando a particula da colisao do tiro
instance_create_layer(x,y,layer,obj_explosao_tiro);
//dando dano no player
other.perde_vida();