with (obj_oficina) {
    if (victoria) continue;
    var w = display_get_gui_width();
    var h = display_get_gui_height();

    // susto
    if (game_over) {
        var velocidad = 4;
        var susto = asset_get_index("spr_" + enemigos[atacante].clave + "_susto");
        if (susto_t <= 90 && sprite_exists(susto)) {
            draw_set_color(c_black);
            draw_rectangle(0, 0, w, h, false);
            var cuadro = min(susto_t div velocidad, sprite_get_number(susto) - 1);
            var ancho = h * sprite_get_width(susto) / sprite_get_height(susto);
            draw_sprite_stretched(susto, cuadro, (w - ancho) / 2, 0, ancho, h);
        }
        continue;
    }

    draw_set_color(c_white);
    draw_text(20, 50, "Bateria: " + string(ceil(other.bateria)) + "%");
    if (!camaras || camara_actual != 10) continue;

    var actividades = ["Leyendo documentos", "Buscando informacion", "Recolectando frascos",
                       "Mezclando", "Sellando el experimento"];
    if (!other.fallo) {
        // si ya existe la escena completa, no se dibuja nada encima
        if (!sprite_exists(asset_get_index("spr_escena_cam11_fase" + string(other.fase)))) {
            var spr = asset_get_index("spr_tachyon_fase" + string(other.fase));
            if (sprite_exists(spr)) {
                var alto = h * 0.6;
                var largo = alto * sprite_get_width(spr) / sprite_get_height(spr);
                draw_sprite_stretched(spr, 0, w / 2 - largo / 2, h * 0.15, largo, alto);
            } else {
                draw_text(w * 0.35, h * 0.45, "FASE " + string(other.fase) + ": " + actividades[other.fase - 1]);
            }
        }
    } else {
        draw_text(w * 0.4, h * 0.45, "HABITACION VACIA");
        if (other.ruido > 0) {
            for (var i = 0; i < 400; i++) {
                var rx = irandom(w);
                var ry = irandom(h);
                draw_rectangle(rx, ry, rx + 20, ry + 3, false);
            }
        }
    }

    // terminal
    draw_set_color(c_black);
    draw_rectangle(40, 640, 300, 700, false);
    draw_set_color(other.estab < 25 ? c_red : c_green);
    draw_rectangle(40, 640, 40 + 260 * other.estab / 100, 700, false);
    draw_set_color(c_white);
    draw_rectangle(40, 640, 300, 700, true);
    draw_text(50, 660, "MANTEN: CALIBRAR " + string(ceil(other.estab)) + "%");
}