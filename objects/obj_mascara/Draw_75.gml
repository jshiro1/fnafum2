with (obj_oficina) {
    mascara = other.puesta;
    if (game_over || victoria) {
        other.p = 0;
        continue;
    }

    // 0 = en la mesa, 1 = puesta. El 8 es lo que tarda en caer (en cuadros)
    other.p = clamp(other.p + (mascara ? 1 : -1) / 8, 0, 1);
    if (camaras || other.p <= 0) continue;

    var w = display_get_gui_width();
    var h = display_get_gui_height();
    var dentro = asset_get_index("spr_mascara_dentro");

    if (sprite_exists(dentro)) {
        // cae desde arriba y al quitarla vuelve a subir
        var k = other.p * other.p;
        var my = lerp(-(h + 16), -8, k);
        if (other.p >= 1) my += sin(current_time / 500) * 6;
        draw_sprite_stretched(dentro, 0, -10, my, w + 20, h + 16);
    }

    if (other.p >= 1) {
        draw_set_color(c_white);
        draw_text(w - 80, 20, hora == 0 ? "12 AM" : string(hora) + " AM");
    }
}