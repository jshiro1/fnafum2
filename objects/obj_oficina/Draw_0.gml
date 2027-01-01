var fondo = asset_get_index("spr_bg_oficina");
var escena = asset_get_index("spr_escena_oficina_sw");
for (var i = 0; i < array_length(enemigos); i++) {
    if (enemigos[i].clave == "sw" && enemigos[i].dentro && sprite_exists(escena)) fondo = escena;
}

if (sprite_exists(fondo)) {
    draw_sprite_stretched(fondo, 0, 0, 0, 1600, 768);
}
draw_set_color(c_white);