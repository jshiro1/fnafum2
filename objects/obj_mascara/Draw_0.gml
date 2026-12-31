var bg = asset_get_index("spr_bg_oficina_mascara");
if (p <= 0 && sprite_exists(bg)) {
    draw_sprite_stretched(bg, 0, 0, 0, 1600, 768);
}