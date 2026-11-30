# juego-eclipse-
codigo y descipcion del juego

ECLIPSE

Juego de acción 2D con combate de dos espadas, enemigos con IA propia y jefes con fases. Hecho con Godot 4.5 y GDScript para Ingeniería de Software 2.

Captura o GIF del juego: agrega uno en docs/captura.png y quita esta línea.

Versión presentada: v199 · Equipo: [Nombre del equipo] · Integrantes: [Nombres]

1. Problema

Quien busca acción 2D con combate profundo se encuentra con juegos repetitivos, con enemigos que se dejan golpear sin reaccionar y que hay que instalar antes de poder probarlos.

2. Solución

Eclipse ofrece:

Combate de dos espadas (Alba Roja y Luna Negra) con combos terrestres y aéreos, lanzadores, remates y poderes.
Enemigos con IA por tipo: bloquean, esquivan, contraatacan, resisten el levantamiento según su peso y rompen combos infinitos.
20 enemigos (12 bichos y 8 criaturas del eclipse) y jefes con fases.
Niveles y mundo explorable con cofres que mejoran al personaje, hogueras que guardan y atajos.
Tres dificultades (fácil, normal y difícil) que escalan la IA de los enemigos.
Teclado y mando; la ayuda cambia sola según el control conectado.
Versión web para jugar en el navegador.
3. Cómo ejecutarlo

Con Godot (recomendado para revisar el código)

Instala Godot 4.5 (probado con 4.5.2).
Abre project.godot desde el Administrador de proyectos.
Pulsa F5. La escena principal es el menú (menu.tscn).

En el navegador (Windows)

Instala las plantillas de exportación en Godot (Editor → Administrar plantillas de exportación).
Haz doble clic en JUGAR_WEB.bat. La primera vez te pide la ruta de godot.exe, exporta el juego y lo abre en http://localhost:8060.
Más detalles en web/LEEME_WEB.txt.
4. Controles
Acción	Teclado
Mover	A / D
Saltar (doble salto)	W
Esquiva (dash)	Q
Forma Eclipse	V
Espada 1 / 2 / cambiar	1 / 2 / R
Ataque ligero	Z o clic izquierdo
Ataque fuerte (mantener = carga)	X
Embestida	C
Lanzador	Z Z + arriba + Z
Armas a distancia	E o clic derecho (4 pistolas, 5 escopeta, 6 centella, F cambia)
Lista de combos	Tab
Pantalla completa	F11

Con mando: Z = X, X = Y, C = B. El resto de combos está en COMBOS.txt.

5. Arquitectura
menu.gd (menú, partidasguardadas)
GameManager (autoload:progreso, guardado,dificultad)
nivel.gd / mapa.gd (nivelesy mundo explorable)
character_body_2d.gd(jugador)
dual_combate.gd (dosespadas y combos)
enemigo_base.gd +n_base.gd / ec_base.gd(enemigos)
dmc_perfiles.gd(comportamiento por tipo)
boss_base.gd + b_*.gd(jefes con fases)
FX y FEEL (autoloads:efectos y sensación degolpe)
Mando y Pantalla(autoloads: entrada yventana)

Decisiones de diseño

Autoloads para lo que se comparte en todo el juego: GameManager, FX, FEEL, Pantalla, Mando, Transicion y el complemento DialogueManager.
Comportamiento de enemigos guiado por datos: todos los números (quién bloquea, esquiva, pesa cuánto) viven en scrips/dmc_perfiles.gd; la lógica común está en scrips/enemigo_base.gd. Para balancear se edita un solo archivo.
Contenido generado por código: los enemigos, jefes y mapas se dibujan con scripts de Python en herramientas/ y se guardan como hojas de animación. Así se puede regenerar todo al cambiar el estilo.
Guardado en JSON dentro de user:// (partida y mundo explorable) con ranuras.
6. Estructura del repositorio
text
├── project.godot          Configuración del proyecto (Godot 4.5, GL Compatibility)
├── menu.tscn / menu.gd    Escena principal
├── character_body_2d.gd   Jugador
├── scrips/                Lógica del juego (131 scripts de GDScript)
├── niveles/  zonas/       Escenas de niveles y zonas
├── characters/            Hojas de animación de enemigos y jefes
├── personaje/ spritesheet/ tileset/ interfaz/   Arte del jugador, mapas y UI
├── sfx/  musica/          Sonidos y música
├── dialogues/             Diálogos
├── herramientas/          Generadores en Python y autopruebas
├── web/                   Plantilla HTML y servidor para la versión web
└── *.txt                  Documentación de sistemas (combos, combate, sensación de golpe)
7. Implementación y pruebas
GDScript: unas 54 000 líneas en 131 scripts. Python: 52 scripts de generación.
Autoprueba del combate en herramientas/test_dmc.gd.
Cada versión queda documentada en LEEME.txt (qué se cambió y qué archivos tocó).
8. Mejoras pendientes
Hojas de enemigos más ligeras para cargar más rápido en el navegador.
Más variedad de patrones y fases en los jefes.
Pruebas automáticas de combate y de balance.
Controles táctiles para móviles.
