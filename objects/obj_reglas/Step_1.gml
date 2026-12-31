if (bateria <= 0) keyboard_clear(ord("F"));

with (obj_oficina) {
    nombres[10] = "Archivo de recuerdos";
    if (game_over || victoria) continue;

    if (linterna) other.bateria -= 100 / (other.f * 60);

    // Noche 1: todo quieto hasta las 2 AM
    if (global.noche == 1 && hora < 2) {
        for (var i = 0; i < array_length(enemigos); i++) enemigos[i].tiempo = enemigos[i].espera;
        continue;
    }

    // Manhattan Cafe espera a que Haru y Rice dejen el escenario
    var en_escenario = false;
    for (var i = 0; i < array_length(enemigos); i++) {
        var e = enemigos[i];
        if ((e.clave == "haru" || e.clave == "rice") && e.paso == 0 && !e.dentro) en_escenario = true;
    }
    for (var i = 0; i < array_length(enemigos); i++) {
        var e = enemigos[i];
        if (e.clave == "cafe" && e.paso == 0 && (global.noche == 1 || en_escenario)) e.tiempo = e.espera;
    }

    if (!other.fallo) {
        var segundos = max(40, 80 - global.noche * 5);
        other.estab -= 100 / (other.f * segundos);

        var mx = device_mouse_x_to_gui(0);
        var my = device_mouse_y_to_gui(0);
        if (camaras && camara_actual == 10 && mouse_check_button(mb_left)
            && point_in_rectangle(mx, my, 40, 640, 300, 700)) {
            other.estab += 100 / (other.f * 8);
        }
        other.estab = clamp(other.estab, 0, 100);

        var nueva = 5;
        if (other.estab > 20) nueva = 4;
        if (other.estab > 40) nueva = 3;
        if (other.estab > 60) nueva = 2;
        if (other.estab > 80) nueva = 1;
        other.fase = max(other.fase, nueva);

        if (other.estab <= 0) {
            other.fallo = true;
            other.cuenta = irandom_range(other.f * 5, other.f * 10);
            other.ruido = other.f * 1.5;
        }
    } else {
        other.ruido--;
        other.cuenta--;
        if (other.cuenta <= 0) {
            array_push(enemigos, { nombre: "Agnes Tachyon", clave: "tachyon", senal: 0 });
            atacante = array_length(enemigos) - 1;
            camaras = false;
            game_over = true;
        }
    }
}