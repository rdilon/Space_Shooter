//Ativando o metodo o tempo todo do jogo
controla_player();

//Ativando ou desativando o debug 
if(keyboard_check(vk_tab)) global.debug=!global.debug;


//Mudando o level do tiro

//if(keyboard_check_pressed(ord("O"))) level_tiro++;

//if(keyboard_check_pressed(ord("L"))) level_tiro--;

//perdendo vida
if(keyboard_check_pressed(vk_enter)) perde_vida();

if(keyboard_check_pressed(ord("E"))) usa_escudo();
