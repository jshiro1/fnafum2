if (victoria && !guardado) {
    ini_open("partida.ini");
    // no bajar el avance si se rejuega una noche anterior
    var anterior = ini_read_real("juego", "noche", 1);
    ini_write_real("juego", "noche", max(anterior, min(6, global.noche + 1)));
    ini_close();
    guardado = true;
}