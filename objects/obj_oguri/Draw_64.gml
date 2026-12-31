if (!instance_exists(obj_oficina)) exit;
var ofi = obj_oficina.id;
if (ofi.game_over || ofi.victoria) exit;

var f = game_get_speed(gamespeed_fps);
var h = display_get_gui_height();

var dibujar = function(nombre, cx, base, alto) {
    var spr = asset_get_index(nombre);
    var respira = 1 + sin(current_time / 450) * 0.015;
    if (sprite_exists(spr)) {
        var largo = alto * sprite_get_width(spr) / sprite_get_height(spr);
        var cuadro = (current_time div 125) mod sprite_get_number(spr);
        draw_sprite_stretched(spr, cuadro, cx - largo / 2, base - alto * respira, largo, alto * respira);
    } else {
        draw_set_color(c_ltgray);
        draw_circle(cx, base - alto / 2, 60, false);
        draw_set_color(c_white);
        draw_text(cx - 70, base - alto / 2 + 70, nombre);
    }
};

if (ofi.camaras) {
    if (estado == 1) {
        var nombres_comida = ["spr_comida_hamburguesa", "spr_comida_onigiri", "spr_comida_arroz"];
        for (var i = 0; i < 3; i++) {
            var c = comida[i];
            if (!c.lista && c.cam == ofi.camara_actual) {
                dibujar(nombres_comida[i], c.px, c.py + 55, 110);
            }
        }
    }
} else if (estado > 0 && !ofi.mascara) {
    var cx = 800 - camera_get_view_x(view_camera[0]);
    // si hay otra en la oficina, Oguri se hace a un lado
    for (var i = 0; i < array_length(ofi.enemigos); i++) {
        var e = ofi.enemigos[i];
        if (e.dentro && e.clave != "gs") {
            cx = display_get_gui_width() * (e.lado < 0.5 ? 0.85 : 0.15);
        }
    }
    if (estado == 1) {
        var cerca = 1 + 0.3 * (1 - reloj / (f * 15));
        dibujar("spr_oguri_hambre", cx, h, h * 0.75 * cerca);
    } else {
        dibujar("spr_oguri_feliz", cx, h, h * 0.75);
    }
}

if (estado == 1) {
    var listas = comida[0].lista + comida[1].lista + comida[2].lista;
    draw_set_color(c_white);
    draw_text(20, 80, "Comida: " + string(listas) + "/3");
}