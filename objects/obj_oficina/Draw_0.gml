var fondo = asset_get_index("spr_bg_oficina");

if (sprite_exists(fondo)) {
    draw_sprite_stretched(fondo, 0, 0, 0, 1600, 768);
} else {
    draw_set_color(c_maroon);
    draw_rectangle(0, 0, 533, 768, false);
    draw_set_color(c_dkgray);
    draw_rectangle(534, 0, 1066, 768, false);
    draw_set_color(c_navy);
    draw_rectangle(1067, 0, 1600, 768, false);
}
draw_set_color(c_white);