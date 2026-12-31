guardado = [];
luz = false;

with (obj_oficina) {
    // apaga la linterna vieja solo mientras dibuja
    other.luz = linterna;
    linterna = false;

    for (var i = 0; i < array_length(enemigos); i++) {
        var e = enemigos[i];
        if (!variable_struct_exists(e, "ruta")) continue;
        if (e.clave == "gs") e.ruta = [-1];   // nunca sale en camaras

        if (!camaras || game_over || victoria) continue;

        var es_gs = (e.clave == "gs" && e.dentro);
        var en_pasillo = (camara_actual == 5 && !e.dentro && e.ruta[e.paso] == 5
            && sprite_exists(asset_get_index("spr_capa_cam6_" + e.clave)));
        if (!es_gs && !en_pasillo) continue;

        array_push(other.guardado, { quien: e, ruta: e.ruta, dentro: e.dentro });

        var r = [];
        array_copy(r, 0, e.ruta, 0, array_length(e.ruta));
        r[e.paso] = -1;
        e.ruta = r;
        e.dentro = false;
    }
}