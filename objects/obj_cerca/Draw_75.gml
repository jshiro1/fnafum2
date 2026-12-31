with (obj_oficina) {
    if (game_over || victoria) continue;

    var f = game_get_speed(gamespeed_fps);
    if (other.enfriado > 0) other.enfriado--;

    if (!camaras) {
        if (other.t >= 0) other.rota[other.cam_anim] = true;
        other.t = -1;
        other.cam_prev = -1;
        other.mirando = 0;
        other.arreglo = 0;
        continue;
    }

    var w = display_get_gui_width();
    var h = display_get_gui_height();

    if (camara_actual != other.cam_prev) {
        if (other.t >= 0) other.rota[other.cam_anim] = true;
        other.t = -1;
        other.cam_prev = camara_actual;
        other.mirando = 0;
        other.arreglo = 0;
    }

    if (camara_actual == 5 && other.t < 0 && !other.rota[5] && other.enfriado <= 0) {
        var esta = false;
        for (var i = 0; i < array_length(enemigos); i++) {
            var e = enemigos[i];
            if (e.clave == "sw" && !e.dentro && e.ruta[e.paso] == 5) esta = true;
        }

        if (!esta || !sprite_exists(asset_get_index("spr_sw_cerca"))) {
            other.mirando = 0;
        } else {
            other.mirando++;
            if (other.mirando >= f * 1.5) {
                other.t = 0;
                other.cam_anim = 5;
                other.mirando = 0;
                other.enfriado = f * 20;
            }
        }
    }

    if (other.t >= 0) {
        var velocidad = 3;
        var spr = asset_get_index("spr_sw_cerca");
        var cuadro = min(other.t div velocidad, sprite_get_number(spr) - 1);
        var ancho = h * sprite_get_width(spr) / sprite_get_height(spr);

        draw_set_color(c_black);
        draw_rectangle(0, 0, w, h, false);
        draw_sprite_stretched(spr, cuadro, (w - ancho) / 2, 0, ancho, h);

        other.t++;
        if (other.t >= sprite_get_number(spr) * velocidad) {
            other.t = -1;
            other.rota[5] = true;
        }
        continue;
    }

    if (!other.rota[camara_actual]) continue;

    draw_set_color(c_black);
    draw_rectangle(0, 0, w, h, false);
    draw_set_color(c_gray);
    for (var i = 0; i < 350; i++) {
        var rx = irandom(w - 20);
        var ry = irandom(h - 3);
        draw_rectangle(rx, ry, rx + 20, ry + 2, false);
    }
    draw_set_color(c_white);
    draw_text(w / 2 - 90, 200, "CAM " + string(camara_actual + 1) + " - SIN SENAL");

    var bx = w / 2 - 130;
    var by = 420;
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if (mouse_check_button(mb_left) && point_in_rectangle(mx, my, bx, by, bx + 260, by + 60)) {
        other.arreglo++;
    } else {
        other.arreglo = 0;
    }

    var meta = f * 3;
    if (other.arreglo >= meta) {
        other.rota[camara_actual] = false;
        other.arreglo = 0;
    }

    draw_set_color(c_black);
    draw_rectangle(bx, by, bx + 260, by + 60, false);
    draw_set_color(c_green);
    draw_rectangle(bx, by, bx + 260 * min(1, other.arreglo / meta), by + 60, false);
    draw_set_color(c_white);
    draw_rectangle(bx, by, bx + 260, by + 60, true);
    draw_text(bx + 40, by + 20, "MANTEN: REINICIAR");

    for (var i = 0; i < array_length(nombres); i++) {
        var cx = mapa_x + (i mod 4) * 100;
        var cy = mapa_y + (i div 4) * 55;
        draw_set_color(i == camara_actual ? c_green : c_black);
        draw_rectangle(cx, cy, cx + 90, cy + 45, false);
        draw_set_color(c_white);
        draw_rectangle(cx, cy, cx + 90, cy + 45, true);
        draw_text(cx + 15, cy + 12, "CAM " + string(i + 1));
    }
}

// contador rojo
if (cuenta_sw > 0) {
    var seg = ceil(cuenta_sw / game_get_speed(gamespeed_fps));
    with (obj_oficina) {
        if (game_over || victoria) continue;
        draw_set_color(c_red);
        draw_text(20, 110, "REPARA CAM 6: " + string(seg));
    }
}