var f = game_get_speed(gamespeed_fps);

if (habia_anim && t < 0) {
    with (obj_oficina) camaras = false;
}
habia_anim = (t >= 0);

if (rota[5] && !antes_rota) cuenta_sw = f * 7;
var arreglada = (!rota[5] && antes_rota && cuenta_sw > 0);
antes_rota = rota[5];

var fin = false;
if (cuenta_sw > 0 && !arreglada) {
    cuenta_sw--;
    fin = (cuenta_sw == 0);
}

with (obj_oficina) {
    if (game_over || victoria) continue;
    for (var i = 0; i < array_length(enemigos); i++) {
        var e = enemigos[i];
        if (e.clave != "sw" || e.dentro) continue;
        if (arreglada) {
            e.paso = 0;
            e.tiempo = e.espera;
        } else if (fin) {
            e.dentro = true;
            e.ataque = f * 1.5;   // tiempo para la mascara
            camaras = false;
            other.rota[5] = false;
            other.antes_rota = false;
            other.arreglo = 0;
        } else if (other.t >= 0 || other.cuenta_sw > 0) {
            e.tiempo = e.espera;
        }
    }
}
if (arreglada || fin) cuenta_sw = -1;