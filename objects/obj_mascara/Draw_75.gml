with (obj_oficina) {
    mascara = other.puesta;
    if (game_over || victoria) {
        other.p = 0;
        continue;
    }

    // 0 = en la mesa, 1 = puesta
    other.p = clamp(other.p + (mascara ? 1 : -1) / 16, 0, 1);
    if (camaras) continue;

    var w = display_get_gui_width();
    var h = display_get_gui_height();
    var spr = asset_get_index("spr_mascara");

    if (other.p < 1) {
        var k = other.p * other.p * (3 - 2 * other.p);
        var mw = w * lerp(0.2, 1.6, k);
        var mh = h * lerp(0.15, 1.6, k);
        var cx = lerp(835 - camera_get_view_x(view_camera[0]), w * 0.5, k);
        var cy = lerp(690, h * 0.5, k);

        if (sprite_exists(spr) && (other.p > 0 || !sprite_exists(asset_get_index("spr_bg_oficina_mascara")))) {
            var tono = merge_color(make_color_rgb(170, 135, 125), c_white, k);
            draw_sprite_stretched_ext(spr, 0, cx - mw / 2, cy - mh / 2, mw, mh, tono, 1);
        }
    } else {
        var dentro = asset_get_index("spr_mascara_dentro");
        if (sprite_exists(dentro)) {
            var respira = sin(current_time / 500) * 6;
            draw_sprite_stretched(dentro, 0, -10, -8 + respira, w + 20, h + 16);
        }
        draw_set_color(c_white);
        draw_text(w - 80, 20, hora == 0 ? "12 AM" : string(hora) + " AM");
    }
}