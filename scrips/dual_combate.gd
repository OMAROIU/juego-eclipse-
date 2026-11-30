
extends RefCounted

# Sistema de combate de doble espada.
# Alba Roja es la espada principal y Luna Negra la secundaria.

# Recursos utilizados para crear los golpes y efectos.
const TAJO := preload("res://scrips/golpe_tajo.gd")
const BURST := preload("res://scrips/golpe_burst.gd")
const ESP := preload("res://scrips/espada_fx.gd")
const EPF := preload("res://scrips/espada_poder_fx.gd")
const ESTELA := preload("res://scrips/hoja_estela.gd")
const RIG := preload("res://scrips/conejo_rig.gd")

# Activa el sistema nuevo de doble espada.
const ENABLED := true

# Configuración visual de las espadas.
const SHOW_OFFHAND_AT_REST := true
const COL := [
    Color(1.0, 0.36, 0.2),
    Color(0.72, 0.4, 1.0)
]
const TEX := [
    "res://characters/arma_espada.png",
    "res://characters/arma_yamato.png"
]

# Ajustes de movimiento y animación.
const GRIP := [Vector2(5.0, 8.0), Vector2(7.0, 6.0)]
const WPN_HD := 3.0
const TRAIL_MIN_SPEED := 420.0
const BLEND_T := 0.14

# Niveles de carga del ataque fuerte.
const CHARGE_LVL := [0.30, 0.65, 1.05]
const CHARGE_MAX := 1.25

# Pausa tras el remolino aéreo.
const AIR_FINAL_CD := 0.2

# Combos terrestres:
# Z = ataque ligero.
# X = ataque fuerte.
# C = embestida.
# U = arriba + Z, ataque ascendente.
const GROUND := {
    "Z": "d_tajo_d",
    "ZZ": "d_tajo_i",
    "ZZZ": "d_cruz",
    "ZZZZ": "d_danza",

    "X": "d_carga",
    "ZX": "d_tijera",
    "ZZX": "d_rafaga",
    "ZZZX": "d_remate",
    "ZZZZX": "x:eclipse",

    "C": "d_embestida",
    "ZC": "x:barrido",
    "ZZC": "x:doble",
    "ZZZC": "x:lead",

    "ZZU": "d_alza",
    "ZZZU": "d_alza",
    "ZZZZU": "d_alza"
}

# Combos aéreos:
# Z encadena ataques.
# X ejecuta el ataque Meteoro.
# C realiza una embestida aérea.
const AIR := {
    "Z": "a_tajo_d",
    "ZZ": "a_tajo_i",
    "ZZZ": "a_cruz",
    "ZZZZ": "a_remolino",
    "X": "a_meteoro",
    "C": "a_embestida"
}

# Movimientos clásicos reutilizados en algunos remates.
const XMOVES := {
    "barrido": [2, 2, "BARRIDO", "BARRIDO", false],
    "doble": [3, 3, "DOBLE EMBESTIDA", "DOBLE EMBESTIDA", false],
    "lead": [14, 33, "LANZA CARMESI", "DECAPITACION", true],
    "eclipse": [18, 38, "ECLIPSE ROJO", "ECLIPSE LUNAR", true]
}

# Descripciones de los movimientos especiales.
const XDESC := {
    "barrido": "Giro bajo con las dos hojas que aturde",
    "doble": "Avanzas cortando con ambas espadas",
    "lead": "Remate de la espada lider",
    "eclipse": "Gran final: tormenta de cortes"
}

# Movimientos especiales que aparecen en la lista de combos.
const SPECIAL_ROWS := [
    ["X", "CARGA DOBLE", "Manten X para cargar las hojas."],
    ["C", "EMBESTIDA ECLIPSE", "Avanzas hacia el enemigo con ambas hojas."],
    ["U", "TAJO ASCENDENTE", "Arriba + Z: golpe hacia arriba."],
    ["DX", "PODER DE LA ESPADA", "Abajo + X: poder de la espada."],
    ["DC", "MOVIMIENTO DE LA ESPADA", "Abajo + C: movimiento especial."],
    ["DZ", "PICADA / REBOTE", "Abajo + Z en el aire."]
]
