window_set_size(800, 600);
display_set_gui_size(1024, 768);

if (!variable_global_exists("visto")) global.visto = false;

// 0=logo 1=cargando 2=aviso 3=menu 4=cargando noche
estado = global.visto ? 3 : 0;
global.visto = true;
t = 0;
seg = game_get_speed(gamespeed_fps);

eligiendo = false;
sel = -1;
opciones = ["Nueva partida", "Continuar", "Elegir noche"];