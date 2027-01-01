var w = display_get_gui_width();
var h = display_get_gui_height();

if (game_over) {
    draw_set_color(c_black);
    draw_rectangle(0, 0, w, h, false);
    var susto = asset_get_index("spr_" + enemigos[atacante].clave + "_susto");
    if (!(susto_t <= 90 && sprite_exists(susto))) {
        draw_set_color(c_white);
        draw_text(w * 0.3, h * 0.5, "TE ATRAPO " + enemigos[atacante].nombre + "! R = volver al menu");
    }
    exit;
}
if (victoria) {
    draw_set_color(c_black);
    draw_rectangle(0, 0, w, h, false);
    draw_set_color(c_white);
    draw_text(w * 0.35, h * 0.5, "6 AM - SOBREVIVISTE! R = volver al menu");
    exit;
}

var visibles = [];
var interferencia = false;
for (var i = 0; i < array_length(enemigos); i++) {
    var e = enemigos[i];
    if (e.senal > 0) interferencia = true;
    var ver = false;
    if (camaras) {
        if (e.dentro) ver = (e.clave == "gs" && camara_actual == 5);
        else ver = (e.ruta[e.paso] == camara_actual);
    } else {
        ver = e.dentro && (e.clave != "gs" || linterna);
    }
  if (!camaras && e.clave == "sw" && sprite_exists(asset_get_index("spr_escena_oficina_sw"))) ver = false;
if (ver) array_push(visibles, e);
}

if (camaras) {
    var fondo = asset_get_index("spr_bg_cam" + string(camara_actual + 1));

    // CAM 07: Oguri comiendo
    var con_oguri = asset_get_index("spr_bg_cam7_oguri");
    if (camara_actual == 6 && sprite_exists(con_oguri) && instance_exists(obj_oguri) && obj_oguri.estado == 0) {
        fondo = con_oguri;
    }

    // CAM 04: Special Week con el trofeo
    var escena_sw = asset_get_index("spr_escena_cam4_sw");
    if (camara_actual == 3 && sprite_exists(escena_sw)) {
        for (var i = array_length(visibles) - 1; i >= 0; i--) {
            if (visibles[i].clave == "sw") {
                fondo = escena_sw;
                array_delete(visibles, i, 1);
            }
        }
    }

    // CAM 11: escena de Tachyon segun su fase
    if (camara_actual == 10 && instance_exists(obj_reglas) && !obj_reglas.fallo) {
        var escena = asset_get_index("spr_escena_cam11_fase" + string(obj_reglas.fase));
        if (sprite_exists(escena)) fondo = escena;
    }

    if (sprite_exists(fondo)) {
        draw_sprite_stretched(fondo, 0, 0, 0, w, h);
    } else {
        draw_set_color(c_dkgray);
        draw_rectangle(0, 0, w, h, false);
    }
}

// linterna
if (linterna) {
    var bg = asset_get_index("spr_bg_oficina");
    if (sprite_exists(bg)) {
        var uv = sprite_get_uvs(bg, 0);
        var vx = camera_get_view_x(view_camera[0]);
        gpu_set_blendmode(bm_add);
        repeat (3) {
            draw_primitive_begin_texture(pr_trianglefan, sprite_get_texture(bg, 0));
            var cx = w * 0.5;
            var cy = h * 0.5;
            draw_vertex_texture_colour(cx, cy,
                lerp(uv[0], uv[2], (vx + cx) / 1600), lerp(uv[1], uv[3], cy / 768), c_white, 1);
            for (var a = 0; a <= 360; a += 10) {
                var qx = cx + lengthdir_x(270, a);
                var qy = cy + lengthdir_y(300, a);
                draw_vertex_texture_colour(qx, qy,
                    lerp(uv[0], uv[2], (vx + qx) / 1600), lerp(uv[1], uv[3], qy / 768), c_white, 0);
            }
            draw_primitive_end();
        }
        gpu_set_blendmode(bm_normal);
    }
}

// lugares del auditorio: rice, haru, cafe (X, pies)
var orden = ["rice", "haru", "cafe"];
var sitio_x = [0.545, 0.652, 0.760];
var sitio_y = [0.427, 0.470, 0.513];
var alto_tarima = 0.19;

if (camaras && camara_actual == 0) {
    for (var k = 0; k < 3; k++) {
        for (var i = 0; i < array_length(visibles); i++) {
            if (visibles[i].clave != orden[k]) continue;
            var s = asset_get_index("spr_capa_cam1_" + orden[k]);
            if (!sprite_exists(s)) break;
            var izq = sprite_get_bbox_left(s);
            var arr = sprite_get_bbox_top(s);
            var an = sprite_get_bbox_right(s) - izq + 1;
            var al = sprite_get_bbox_bottom(s) - arr + 1;
            var esc = h * alto_tarima / al;
            var px = w * sitio_x[k];
            var pies = h * sitio_y[k];
            draw_set_color(c_black);
            draw_set_alpha(0.45);
            draw_ellipse(px - 32, pies - 8, px + 32, pies + 8, false);
            draw_set_alpha(1);
            draw_sprite_part_ext(s, 0, izq, arr, an, al,
                px - an * esc / 2, pies - al * esc, esc, esc,
                make_color_rgb(165, 185, 215), 1);
            array_delete(visibles, i, 1);
            break;
        }
    }
}

// las demas salas y la oficina
var poses = ["escenario", "pasillo", "bodega"];
var total = array_length(visibles);
for (var i = 0; i < total; i++) {
    var e = visibles[i];
    var px = (camaras || total > 1) ? w * (i + 1) / (total + 1) : w * e.lado;
    var pies = camaras ? h * 0.78 : h * 0.85;
    var alto = camaras ? h * 0.36 : h * 0.7;
    var pose = "oficina";
    if (camaras) {
        if (e.dentro) pose = "pasillo";
        else if (e.ruta[e.paso] == 8 || e.ruta[e.paso] == 9) pose = "vent";
        else pose = poses[min(e.paso, 2)];
    }
    var spr = asset_get_index("spr_" + e.clave + "_" + pose);
    if (camaras) {
        var porcam = asset_get_index("spr_" + e.clave + "_cam" + string(camara_actual + 1));
        if (sprite_exists(porcam)) spr = porcam;
    }
    if (!sprite_exists(spr)) spr = asset_get_index("spr_" + e.clave + "_escenario");

    var luz = (camaras && !linterna) ? make_color_rgb(170, 190, 215) : c_white;
    if (sprite_exists(spr)) {
        var largo = alto * sprite_get_width(spr) / sprite_get_height(spr);
        var cuadro = (current_time div 125) mod sprite_get_number(spr);
        draw_sprite_stretched_ext(spr, cuadro, px - largo / 2, pies - alto, largo, alto, luz, 1);
    } else {
        draw_set_color(merge_color(e.tono, c_black, 0.55));
        draw_circle(px, pies - alto * 0.3, alto * 0.16, false);
        draw_set_color(c_gray);
        draw_text(px - 55, pies + 8, e.nombre);
    }
}

if (camaras) {
    draw_set_color(c_white);
    draw_set_alpha(0.07);
    for (var i = 0; i < 60; i++) {
        var ry = irandom(h);
        draw_rectangle(0, ry, w, ry + 1, false);
    }
    draw_set_alpha(1);
    draw_text(w * 0.4, h * 0.08, "CAM " + string(camara_actual + 1) + ": " + nombres[camara_actual]);

    if (interferencia) {
        for (var i = 0; i < 400; i++) {
            var rx = irandom(w);
            var ry = irandom(h);
            draw_rectangle(rx, ry, rx + 20, ry + 3, false);
        }
        draw_text(w * 0.4, h * 0.2, "!! INTERFERENCIA !!");
    }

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

if (mascara) {
    var masc = asset_get_index("spr_mascara");
    if (sprite_exists(masc)) {
        draw_sprite_stretched(masc, 0, 0, 0, w, h);
    } else {
        draw_set_color(c_black);
        draw_rectangle(0, 0, w, h * 0.2, false);
        draw_rectangle(0, h * 0.8, w, h, false);
        draw_rectangle(0, 0, w * 0.15, h, false);
        draw_rectangle(w * 0.85, 0, w, h, false);
    }
}

draw_set_color(c_white);
draw_text(20, 20, "ESPACIO = mascara C = camaras F = linterna");
draw_text(w - 80, 20, "Noche " + string(global.noche));
draw_text(w - 80, 45, hora == 0 ? "12 AM" : string(hora) + " AM");