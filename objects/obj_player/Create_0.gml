//Movimentação do player
#region // Variaveis
//velocidade
vel=2;

//timer para o tiro
timer_tiro=0;
//contagem de x frames para o proximo tiro
espera_tiro = 10;
//level do tiro
level_tiro=1;

//vida
vidas = 3;

//escudo
escudos = 3;
escudo_ativo = noone;

//invencibilidade
//na maior parte do tempo não estou invencivel
tempo_invencivel = game_get_speed(gamespeed_fps)*2;
timer_invencivel = 0;


#endregion
#region//Metodos

controla_player = function()
{
	//diminuindo o timer da invencibilidade
	timer_invencivel--;	
		
	var _cima, _baixo, _esquerda, _direita, _atira
	
	//definindo os controles do player
	_cima = keyboard_check(ord("W")) or keyboard_check(vk_up);
	_baixo = keyboard_check(ord("S")) or keyboard_check(vk_down);
	_esquerda = keyboard_check(ord("A")) or keyboard_check(vk_left);
	_direita = keyboard_check(ord("D")) or keyboard_check(vk_right);
	_atira = keyboard_check(vk_space) or mouse_check_button(mb_left);
	
	//movendo o player de verdade
	
	//velocidade horizontal
	var _velh = (_direita - _esquerda) * vel;
	x=x+_velh;
	
	//velocidade vertical
	var _velv = (_baixo - _cima) * vel;
	y=y+_velv;
	
	
	//Limitando o player dentro da room
	//menor medida - metade da sprite do player
	//maior medida - tamanho da medida da room menos metade da sprite do player
	y=clamp(y, sprite_height/2, room_height - sprite_height/2);
	x=clamp(x, sprite_width/2, room_width - sprite_width/2);
	
	
	
	
	//movendo o player de verdade
	/*if(_cima == true)	y=y-2;		//show_debug_message("estou me movendo para cima");
	if(_baixo == true)	y=y+2;		//show_debug_message("estou me movendo para baixo");
	if(_direita == true) x=x+2;			//show_debug_message("estou me movendo para a direita");
	if(_esquerda == true) x=x-2;			//show_debug_message("estou me movendo para a esquerda");
	
	//Limitando o player dentro da room
	
	if(x <= 21) x=21;
	if(x >= 267) x=267;
	if(y <= 19) y=19;	
	if(y >= 493) y=493;*/
	
	//FAZENDO O PLAYER ATIRAR
	//antes de atirar de novo, o timer tem que zerar
	
		
	
	timer_tiro--;
	
	if(_atira == true && timer_tiro <=0)	
	{	
		if(level_tiro==1) tiro_1();
		if(level_tiro==2) tiro_2();
		if(level_tiro==3) tiro_3();
		
		//criando o tempo de espera entre um tiro e outro
		timer_tiro = espera_tiro;		
	
	}
		
}


//Criando os diferentes tipos de tiro
tiro_1 = function()
{
	//guardando o tiro na memoria para individualiza-lo
	var _tiro_player = instance_create_layer(x,y,"tiros", obj_tiro_player);
	
	//dando velocidade e direção para o tiro
	_tiro_player.vspeed=-15;

}

tiro_2 = function()
{
	//guardando o tiro na memoria para individualiza-lo
	var _tiro_player = instance_create_layer(x-13,y,"tiros", obj_tiro_player);
	_tiro_player.vspeed=-12;
	_tiro_player = instance_create_layer(x+13,y,"tiros", obj_tiro_player);
	_tiro_player.vspeed=-12;
	//dando velocidade e direção para o tiro
	
}
tiro_3 = function()
{
	//guardando o tiro na memoria para individualiza-lo
	var _tiro_player = instance_create_layer(x,y,"tiros", obj_tiro_player);
	_tiro_player.vspeed=-10;
	_tiro_player = instance_create_layer(x-13,y,"tiros", obj_tiro_player);
	_tiro_player.vspeed=-10;
	_tiro_player = instance_create_layer(x+13,y,"tiros", obj_tiro_player);
	_tiro_player.vspeed=-10;
	//dando velocidade e direção para o tiro
	
}


//Metodo ganha level para o tiro
ganha_level_tiro = function()
{
	if(level_tiro < 3) level_tiro++;
}

//desenhando os icones de vida e escudo
desenha_icone = function(_icone = spr_gui_vida, _quantidade=1, _y = 20)
{
	//desenhando a vida e o escudo do player
	
	var _espaco = 0;	

	//desenhando os icones 
	//usa a função repeat para desenhar repetidas vezes o numero de vidas e escudos que quero

	repeat(_quantidade)
	{
		draw_sprite_ext(_icone,0,30 + _espaco,_y,1,1,0,c_white,0.5);
		_espaco+=30;
	}
	
}
//perdendo vida
perde_vida = function()
{
	//so perco vida se não estou invencivel
	if(timer_invencivel > 0) return;
	
	if(vidas>1)
	{
		vidas--;
		timer_invencivel = tempo_invencivel;
	}
	
	else
	{
		instance_destroy();		
	}
	
}

//efeito_invencivel = function()
//{
//	if (timer_invencivel > 0)
//	{
//		image_alpha = 0.5;
//		image_blend = c_gray;
//	}
//	else
//	{
//		image_alpha = 1;
//		image_blend = c_white;		
//	}
	
	
//}

//perde_vida = function()
//{
//	vidas--;
//	if(vidas<=0)
//	{
//		instance_destroy();
//	}
//}

//usando o escudo
usa_escudo = function()
{
	if(escudos>=1 && escudo_ativo=noone)
	{
		escudos--;
		escudo_ativo = instance_create_layer(x,y,"escudo",obj_escudo);
		
	}	
}

#endregion