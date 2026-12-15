//Ativando o metodo o tempo todo do jogo
controla_player();

//Ativando ou desativando o debug 
if(keyboard_check(vk_tab)) global.debug=!global.debug;


//Mudando o level do tiro

//if(keyboard_check_pressed(ord("O"))) level_tiro++;

//if(keyboard_check_pressed(ord("L"))) level_tiro--;

//perdendo vida
//if(keyboard_check_pressed(vk_enter)) perde_vida();

// se clicar com o botao direito, eu uso o escudo
if(mouse_check_button(mb_right)) usa_escudo();

//se eu estiver escudo ativado e a instanci dele existir, ele me segue

if(instance_exists(escudo_ativo))
{
	escudo_ativo.x = x;
	escudo_ativo.y = y;
}
else // a instancia dele sumiu quando o timer acabou, ele volta a ficar vazio
{
	escudo_ativo=noone;
}