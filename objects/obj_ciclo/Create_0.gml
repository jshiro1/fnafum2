f = game_get_speed(gamespeed_fps);

// cada texto dice quienes estan fuera del escenario
estados = [
    "haru", "haru rice", "haru cafe", "haru rice cafe",
    "rice", "rice cafe", "rice haru", "haru rice cafe",
    "cafe", "cafe rice", "cafe haru", "haru rice cafe"
];

actual = -1;
duracion = f * 30;   // cuanto dura cada paso
reloj = f * 5;