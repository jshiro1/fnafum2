t++;
var clic = mouse_check_button_pressed(mb_left);

// logo SHIRO GAMES -> directo a las advertencias
if (estado == 0) {
    if (t >= seg * 6 || (clic && t > 10)) { estado = 2; t = 0; }
    exit;
}
if (estado == 2) {
    if (t >= seg * 4 || (clic && t > 10)) { estado = 3; t = 0; }
    exit;
}
// carga antes de empezar la noche
if (estado == 4) {
    if (t >= seg * 2) room_goto(Room1);
    exit;
}

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

sel = -1;
for (var i = 0; i < array_length(opciones); i++) {
    if (point_in_rectangle(mx, my, 80, 360 + i * 55, 420, 405 + i * 55)) sel = i;
}

if (!clic || sel == -1) exit;

if (eligiendo) {
    if (sel < 6) {
        global.noche = sel + 1;
        estado = 4;
        t = 0;
    } else {
        eligiendo = false;
        opciones = ["Nueva partida", "Continuar", "Elegir noche"];
    }
} else if (sel == 2) {
    eligiendo = true;
    opciones = ["Noche 1", "Noche 2", "Noche 3", "Noche 4", "Noche 5", "Noche 6", "Volver"];
} else {
    ini_open("partida.ini");
    if (sel == 0) ini_write_real("juego", "noche", 1);
    global.noche = ini_read_real("juego", "noche", 1);
    ini_close();
    estado = 4;
    t = 0;
}