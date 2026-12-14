//Se a animação é quase 0, porque se for zero a animação não acaba
//e se a velocidade da animação é negativa
// o escudo se destroi
if(image_index<0.5 && image_speed<0) instance_destroy();
