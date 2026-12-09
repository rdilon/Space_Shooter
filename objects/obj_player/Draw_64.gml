
//Exibir debug quando ativo
if(global.debug)
{
	draw_text(100,20,"Tiro LVL" + string(level_tiro));
}

//desenhando a vida e o escudo do player
//para desenhar na altura e na largura da tela do jogo
//se usa a função display gui_height e gui_width

var _gui_height = display_get_gui_height();
var _gui_width = display_get_gui_width();

//desenhando os icones 
//usa a função repeat para desenhar repetidas vezes o numero de vidas e escudos que quero

repeat(vidas)
{
	draw_sprite_ext(spr_gui_vida,0,_gui_width-402,_gui_height-60,1,1,0,c_white,0.5);
	_gui_width+=30;

}

var _gui_height = display_get_gui_height();
var _gui_width = display_get_gui_width();

repeat(escudos)
{
	draw_sprite_ext(spr_gui_escudo,0,_gui_width-402,_gui_height-30,1,1,0,c_white,0.5);
	_gui_width+=30;
}
