draw_set_alpha(1);
draw_set_color(c_black);
draw_rectangle(0, 0, 1024, 768, false);
draw_set_color(c_white);

// logo
if (estado == 0) {
    draw_rectangle(0, 0, 1024, 768, false);
    draw_set_alpha(clamp(min(t / seg, (seg * 6 - t) / seg), 0, 1));
    draw_set_color(c_black);
    draw_set_halign(fa_center);
    draw_text_transformed(512, 340, "SHIRO GAMES", 5, 5, 0);
    draw_set_halign(fa_left);
    draw_set_alpha(1);
    exit;
}

// carga antes de la noche
if (estado == 4) {
    var puntos = string_repeat(".", 1 + ((t div 20) mod 3));
    draw_text_transformed(840, 710, "Loading" + puntos, 2, 2, 0);
    exit;
}

// advertencias
if (estado == 2) {
    draw_set_alpha(min(1, t / seg));
    draw_set_halign(fa_center);
    draw_text_transformed(512, 300, "AVISO", 2, 2, 0);
    draw_text_transformed(512, 370, "Este juego contiene sustos repentinos", 1.5, 1.5, 0);
    draw_text_transformed(512, 410, "y ruidos fuertes.", 1.5, 1.5, 0);
    draw_set_halign(fa_left);
    draw_set_alpha(1);
    exit;
}

// menu principal
var spr = asset_get_index("spr_menu");
if (sprite_exists(spr)) draw_sprite_stretched_ext(spr, 0, 0, 0, 1024, 768, c_white, 0.35);

draw_set_alpha(0.15);
for (var i = 0; i < 600; i++) {
    var px = irandom(1024);
    var py = irandom(768);
    draw_rectangle(px, py, px + 6, py + 2, false);
}
var by = (t * 3) mod 768;
draw_rectangle(0, by, 1024, by + 40, false);
draw_set_alpha(1);

draw_set_color(c_yellow);
draw_text_transformed(80, 80, "SHIRO", 7, 7, 0);
draw_set_color(c_fuchsia);
draw_text_transformed(80, 210, "EL ULTIMO SUSPIRO", 3, 3, 0);

for (var i = 0; i < array_length(opciones); i++) {
    draw_set_color(sel == i ? c_yellow : c_white);
    draw_text_transformed(80, 360 + i * 55, opciones[i], 2, 2, 0);
}

draw_set_color(c_black);
draw_set_alpha(max(0, 1 - t / seg));
draw_rectangle(0, 0, 1024, 768, false);
draw_set_alpha(1);
draw_set_color(c_white);