for (var i = 0; i < array_length(enemigos); i++) {
    var e = enemigos[i];
    var es_haru = (e.clave == "haru");
    if (!es_haru && e.clave != "rice" && e.clave != "cafe") continue;

    var sortear = false;
    if (!variable_struct_exists(e, "antes")) {
        e.antes = 0;
        sortear = true;
    } else if (e.paso != e.antes) {
        sortear = (e.paso == 1);
        e.antes = e.paso;
    }
    if (!sortear) continue;

    if (es_haru) {
        // aula, trofeos, recreativa o comedor; entra solo por el pasillo
        e.ruta = [0, choose(1, 3, 4, 6), choose(1, 3, 4, 6), 5];
    } else {
        e.ruta = [0, irandom_range(1, 7), irandom_range(1, 7), choose(5, 8, 9)];
    }
}