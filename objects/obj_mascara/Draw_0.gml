var bg = asset_get_index("spr_bg_oficina_mascara");
var escena = asset_get_index("spr_escena_oficina_sw");
var sw_aqui = false;
with (obj_oficina) {
    for (var i = 0; i < array_length(enemigos); i++) {
        if (enemigos[i].clave == "sw" && enemigos[i].dentro) sw_aqui = true;
    }
}
if (p <= 0 && sprite_exists(bg) && !(sw_aqui && sprite_exists(escena))) {
    draw_sprite_stretched(bg, 0, 0, 0, 1600, 768);
}