with (obj_oficina) {
    if (game_over || victoria) continue;
    if (global.noche == 1 && hora < 2) continue;

    other.reloj--;
    var cambio = false;
    if (other.reloj <= 0) {
        other.actual = (other.actual + 1) mod array_length(other.estados);
        other.reloj = other.duracion;
        cambio = true;
    }

    for (var i = 0; i < array_length(enemigos); i++) {
        var e = enemigos[i];
        if (e.clave != "haru" && e.clave != "rice" && e.clave != "cafe") continue;
        if (!variable_struct_exists(e, "volvio")) e.volvio = false;

        // en la oficina: recordar que viene de atacar
        if (e.dentro) {
            e.volvio = true;
            continue;
        }

        var fuera = (other.actual >= 0 && string_pos(e.clave, other.estados[other.actual]) > 0);

        if (fuera) {
            e.volvio = false;
            e.nivel = min(20, 8 + global.noche);
            if (cambio && e.paso == 0) {
                e.paso = 1;
                e.tiempo = e.espera;
            }
        } else {
            // solo regresa a la tarima si ya termino su recorrido
            if (e.volvio) {
                e.paso = 0;
                e.volvio = false;
            }
            // las que estan en la tarima se quedan
            if (e.paso == 0) e.tiempo = e.espera;
        }
    }
}