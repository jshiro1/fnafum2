var w = display_get_gui_width();
var h = display_get_gui_height();

for (var i = 0; i < array_length(guardado); i++) {
    guardado[i].quien.ruta = guardado[i].ruta;
    guardado[i].quien.dentro = guardado[i].dentro;
}

// linterna solo en el pasillo, y Gold Ship
with (obj_oficina) {
    linterna = other.luz;
    if (!linterna || camaras || game_over || victoria) continue;

    var cx = 800 - camera_get_view_x(view_camera[0]);   // centro del pasillo
    var x1 = cx - 215;
    var x2 = cx + 215;

    gpu_set_blendmode_ext(bm_dest_colour, bm_one);
    repeat (3) {
        draw_ellipse_colour(x1, 150, x2, 610, make_color_rgb(255, 240, 215), c_black, false);
    }
    gpu_set_blendmode(bm_add);
    draw_ellipse_colour(x1, 150, x2, 610, make_color_rgb(75, 64, 50), c_black, false);
    gpu_set_blendmode(bm_normal);

    for (var i = 0; i < array_length(enemigos); i++) {
        var e = enemigos[i];
        if (e.clave != "gs" || !e.dentro) continue;

        var s = asset_get_index("spr_gs_oficina");
        if (sprite_exists(s)) {
            var alto = h * 0.55;
            var ancho = alto * sprite_get_width(s) / sprite_get_height(s);
            draw_sprite_stretched(s, 0, cx - ancho / 2, h * 0.76 - alto, ancho, alto);
        } else {
            draw_set_color(c_red);
            draw_circle(cx, h * 0.5, 70, false);
            draw_set_color(c_white);
            draw_text(cx - 40, h * 0.5 + 80, e.nombre);
        }
    }
}

var lugar = {
    vodka: [450, 272, 192, make_color_rgb(135, 160, 185)],
    rice:  [643, 357, 205, make_color_rgb(170, 190, 210)],
    haru:  [212, 569, 200, make_color_rgb(200, 210, 225)],
    cafe:  [515, 910, 600, make_color_rgb(195, 205, 220)],
    sw:    [822, 535, 320, make_color_rgb(165, 185, 205)]
};

var dibujo = false;
for (var k = 0; k < array_length(quienes); k++) {
    for (var i = 0; i < array_length(guardado); i++) {
        if (guardado[i].quien.clave != quienes[k]) continue;

        var s = asset_get_index("spr_capa_cam6_" + quienes[k]);
        var izq = sprite_get_bbox_left(s);
        var arr = sprite_get_bbox_top(s);
        var an = sprite_get_bbox_right(s) - izq + 1;
        var al = sprite_get_bbox_bottom(s) - arr + 1;

        if (an >= sprite_get_width(s) * 0.95
            || (sprite_get_width(s) == 1024 && al < sprite_get_height(s) * 0.6)) {
            draw_sprite_stretched(s, 0, 0, 0, w, h);
        } else {
            var p = variable_struct_get(lugar, quienes[k]);
            var esc = p[2] / al;
            draw_sprite_part_ext(s, 0, izq, arr, an, al,
                p[0] - an * esc / 2, p[1] - al * esc, esc, esc, p[3], 1);
        }
        dibujo = true;
        break;
    }
}

if (!dibujo) exit;
with (obj_oficina) {
    draw_set_color(c_white);
    draw_text(w * 0.4, h * 0.08, "CAM 6: " + nombres[5]);
    draw_text(20, 20, "ESPACIO = mascara   C = camaras   F = linterna");
    draw_text(w - 80, 20, "Noche " + string(global.noche));
    draw_text(w - 80, 45, hora == 0 ? "12 AM" : string(hora) + " AM");

    for (var i = 0; i < array_length(nombres); i++) {
        var bx = mapa_x + (i mod 4) * 100;
        var by = mapa_y + (i div 4) * 55;
        draw_set_color(i == camara_actual ? c_green : c_black);
        draw_rectangle(bx, by, bx + 90, by + 45, false);
        draw_set_color(c_white);
        draw_rectangle(bx, by, bx + 90, by + 45, true);
        draw_text(bx + 15, by + 12, "CAM " + string(i + 1));
    }
}