if (victoria && !guardado) {
    ini_open("partida.ini");
    ini_write_real("juego", "noche", min(6, global.noche + 1));
    ini_close();
    guardado = true;
}