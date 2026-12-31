window_set_size(800, 600);
randomize();

mascara = false;
camaras = false;
linterna = false;
camara_actual = 0;
nombres = ["Auditorio principal", "Aula de clases", "Biblioteca", "Sala de trofeos",
           "Sala recreativa", "Pasillo principal", "Comedor estudiantil", "Sala de descanso",
           "Ventilacion izquierda", "Ventilacion derecha", "Club de jardineria"];

mapa_x = 604;
mapa_y = 560;

var f = game_get_speed(gamespeed_fps);
if (!variable_global_exists("noche")) global.noche = 1;

// nombre, clave, color, ruta (0 = CAM 1), niveles N1-N6, segundos, lado en oficina
var lista = [
    ["Special Week",   "sw",      c_yellow,  [3, 5],    [5,6,7,8,9,10], 5,  0.5],
    ["Haru Urara",     "haru",    c_fuchsia, [0, 1, 8], [3,4,5,6,7,8],  5,  0.2],
    ["Manhattan Cafe", "cafe",    c_purple,  [0, 7, 9], [1,4,5,6,7,8],  5,  0.8],
    ["Gold Ship",      "gs",      c_red,     [4],       [0,0,4,5,6,8],  5,  0.5],
    ["Rice Shower",    "rice",    c_blue,    [0, 2, 8], [3,3,4,5,6,7],  6,  0.3],
    ["Vodka",          "vodka",   c_orange,  [4, 1, 5], [0,0,0,5,7,8],  4,  0.35],
    ["Daiwa Scarlet",  "daiwa",   c_maroon,  [6, 7, 9], [0,0,0,0,5,8],  5,  0.65],
    ["Agnes Digital",  "digital", c_lime,    [4, 3],    [0,0,0,0,0,6],  10, 0.5]
];

enemigos = [];
var n = clamp(global.noche, 1, 6) - 1;

for (var i = 0; i < array_length(lista); i++) {
    var d = lista[i];
    if (d[4][n] == 0) continue;

    var e = {
        nombre: d[0], clave: d[1], tono: d[2], ruta: d[3],
        nivel: d[4][n], espera: f * d[5], tiempo: f * d[5], lado: d[6],
        reaccion: f * 2, retirada: 0, paso: 0, ataque: 0,
        dentro: false, alumbrado: 0, amago: false, senal: 0
    };

    if (e.clave == "sw") { e.reaccion = f * 1.5; e.retirada = 1; }
    if (e.clave == "gs") e.reaccion = f * 6;

    array_push(enemigos, e);
}

tiempo_noche = 0;
dura_hora = f * 45;
hora = 0;
victoria = false;
game_over = false;
guardado = false;

atacante = 0;
susto_t = 0;