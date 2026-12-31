if (game_over || victoria) {
    if (game_over) susto_t++;
    if (keyboard_check_pressed(ord("R")) && (victoria || susto_t > 90)) room_goto(rm_menu);
    exit;
}

var f = game_get_speed(gamespeed_fps);
tiempo_noche++;
hora = floor(tiempo_noche / dura_hora);
if (hora >= 6) {
    victoria = true;
    exit;
}

if (keyboard_check_pressed(vk_space) && !camaras) mascara = !mascara;
if (keyboard_check_pressed(ord("C")) && !mascara) camaras = !camaras;
linterna = keyboard_check(ord("F")) && !camaras && !mascara;

if (camaras) {
    if (mouse_check_button_pressed(mb_left)) {
        var mx = device_mouse_x_to_gui(0);
        var my = device_mouse_y_to_gui(0);
        for (var i = 0; i < array_length(nombres); i++) {
            var bx = mapa_x + (i mod 4) * 100;
            var by = mapa_y + (i div 4) * 55;
            if (point_in_rectangle(mx, my, bx, by, bx + 90, by + 45)) camara_actual = i;
        }
    }
} else {
    var cam = view_camera[0];
    var cx = camera_get_view_x(cam);
    var mx = device_mouse_x_to_gui(0);
    var ancho = display_get_gui_width();
    if (mx < ancho * 0.25) cx -= 10;
    if (mx > ancho * 0.75) cx += 10;
    camera_set_view_pos(cam, clamp(cx, 0, room_width - 1024), 0);
}

for (var i = 0; i < array_length(enemigos); i++) {
    var e = enemigos[i];
    if (!variable_struct_exists(e, "quieta")) e.quieta = 0;

    // En la oficina (o Gold Ship corriendo)
    if (e.dentro) {
        if (e.clave == "gs") {
            if (linterna) e.alumbrado++;
            if (e.alumbrado < f) {
                e.ataque--;
                if (e.ataque > 0) continue;
                game_over = true;
                atacante = i;
                camaras = false;
                break;
            }
        } else if (e.quieta > 0) {
            // se queda mirando: no te quites la mascara
            if (!mascara) {
                game_over = true;
                atacante = i;
                camaras = false;
                break;
            }
            e.quieta--;
            if (e.quieta > 0) continue;
        } else {
            // tiempo para ponerte la mascara
            e.ataque--;
            if (e.ataque > 0) continue;
            if (!mascara) {
                game_over = true;
                atacante = i;
                camaras = false;
                break;
            }
            e.quieta = irandom_range(f * 5, f * 10);
            continue;
        }
        // regresa
        var del_escenario = (e.clave == "haru" || e.clave == "rice" || e.clave == "cafe");
        e.dentro = false;
        e.paso = del_escenario ? 1 : 0;
        e.tiempo = e.espera;
        e.alumbrado = 0;
        e.quieta = 0;
        e.amago = false;
        continue;
    }

    // Interferencia de Agnes Digital
    if (e.senal > 0) {
        if (!camaras) {
            e.senal = 0;
            e.paso = 0;
            e.tiempo = e.espera;
        } else {
            e.senal--;
            if (e.senal <= 0) {
                e.dentro = true;
                e.ataque = e.reaccion;
                camaras = false;
            }
        }
        continue;
    }

    // Gold Ship y Rice Shower no avanzan si las miras
    if ((e.clave == "gs" || e.clave == "rice") && camaras && camara_actual == e.ruta[e.paso]) continue;

    e.tiempo--;
    if (e.tiempo > 0) continue;
    e.tiempo = e.espera;
    if (e.clave == "daiwa") e.tiempo = e.espera * (1 - hora * 0.07);
    if (irandom_range(1, 20) > e.nivel) continue;

    // Vodka hace un amague
    if (e.clave == "vodka" && e.paso > 0 && !e.amago && irandom(3) == 0) {
        e.paso--;
        e.amago = true;
        continue;
    }

    var destino = e.paso + 1;
    // Haru a veces salta el aula
    if (e.clave == "haru" && e.paso == 0 && irandom(2) == 0) destino = 2;
    if (destino < array_length(e.ruta)) {
        e.paso = destino;
        continue;
    }
    if (e.clave == "digital") {
        e.senal = f * 3;
        continue;
    }

    // Solo en la noche 1 no entran dos a la vez
    var ocupado = false;
    for (var j = 0; j < array_length(enemigos); j++) {
        if (enemigos[j].dentro && enemigos[j].clave != "gs") ocupado = true;
    }
    if (global.noche <= 1 && ocupado && e.clave != "gs") continue;

    e.dentro = true;
    e.ataque = e.reaccion;
    if (e.clave != "gs") camaras = false;
}