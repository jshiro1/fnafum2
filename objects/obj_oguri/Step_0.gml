if (!instance_exists(obj_oficina)) exit;
var ofi = obj_oficina.id;
var f = game_get_speed(gamespeed_fps);

if (!preparado) {
    for (var i = array_length(ofi.enemigos) - 1; i >= 0; i--) {
        if (ofi.enemigos[i].clave == "oguri") array_delete(ofi.enemigos, i, 1);
    }
    if (global.noche >= 2) {
        horarios = [
            irandom_range(ofi.dura_hora, ofi.dura_hora * 2.5),
            irandom_range(ofi.dura_hora * 3.5, ofi.dura_hora * 5)
        ];
    }
    preparado = true;
}
if (ofi.game_over || ofi.victoria) exit;

if (estado == 0) {
    if (eventos_hechos < array_length(horarios) && ofi.tiempo_noche >= horarios[eventos_hechos]) {
        eventos_hechos++;
        estado = 1;
        reloj = f * 15;
        sonido_t = 0;
        ofi.camaras = false;
        if (instance_exists(obj_reglas)) estab_guardada = obj_reglas.estab;

        var libres = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
        comida = [];
        for (var i = 0; i < 3; i++) {
            var k = irandom(array_length(libres) - 1);
            array_push(comida, {
                cam: libres[k],
                px: irandom_range(150, 520),
                py: irandom_range(430, 560),
                lista: false
            });
            array_delete(libres, k, 1);
        }
    }
}
else if (estado == 1) {
    // modo cruel: el reloj nunca se pausa
    reloj--;

    sonido_t--;
    if (sonido_t <= 0) {
        var s = asset_get_index("snd_hambre");
        if (audio_exists(s)) audio_play_sound(s, 5, false);
        sonido_t = max(f, reloj * 0.3);
    }

    if (ofi.camaras && mouse_check_button_pressed(mb_left)) {
        var mx = device_mouse_x_to_gui(0);
        var my = device_mouse_y_to_gui(0);
        for (var i = 0; i < 3; i++) {
            var c = comida[i];
            if (!c.lista && c.cam == ofi.camara_actual && point_distance(mx, my, c.px, c.py) < 65) {
                c.lista = true;
            }
        }
    }

    if (comida[0].lista && comida[1].lista && comida[2].lista) {
        estado = 2;
        reloj = f * 2;
    } else if (reloj <= 0) {
        array_push(ofi.enemigos, { nombre: "Oguri Cap", clave: "oguri", senal: 0 });
        ofi.atacante = array_length(ofi.enemigos) - 1;
        ofi.camaras = false;
        ofi.mascara = false;
        ofi.game_over = true;
        estado = 0;
    }
}
else {
    reloj--;
    if (reloj <= 0) estado = 0;
}