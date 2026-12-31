var f = game_get_speed(gamespeed_fps);

// al terminar la animacion: cerrar camaras y dar tiempo
if (habia_anim && t < 0) {
    with (obj_oficina) camaras = false;
    gracia = f * 2;
}
habia_anim = (t >= 0);

// proteccion durante animacion, reparacion y gracia
if (t >= 0 || arreglo > 0 || gracia > 0) {
    with (obj_oficina) {
        if (game_over || victoria) continue;
        for (var i = 0; i < array_length(enemigos); i++) {
            var e = enemigos[i];
            if (e.dentro) e.ataque = max(e.ataque, e.reaccion);
        }
    }
    with (obj_reglas) {
        if (fallo) cuenta = max(cuenta, f * 2);
    }
}
if (gracia > 0) gracia--;

// se rompio la camara: empiezan los 10 segundos
if (rota[5] && !antes_rota) cuenta_sw = f * 10;

// la arreglaste a tiempo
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
            e.paso = 0;              // regresa a los trofeos
            e.tiempo = e.espera;
        } else if (fin) {
            e.dentro = true;         // va directo a la oficina
            e.ataque = f * 1;        // tiempo para la mascara
            camaras = false;
            other.rota[5] = false;
            other.antes_rota = false;
            other.arreglo = 0;
            other.gracia = 0;
        } else if (other.t >= 0 || other.cuenta_sw > 0) {
            e.tiempo = e.espera;     // ella espera
        }
    }
}

if (arreglada || fin) cuenta_sw = -1;