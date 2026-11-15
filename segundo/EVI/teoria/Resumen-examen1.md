---
title: "Resumen EVI Examen 1"
papersize: a4
geometry:
  - top=2cm
  - bottom=2cm
  - left=1.5cm
  - right=1.5cm
---

# Entretenimiento y Videojuegos (EVI) — Análisis por temas

> **Guía de estudio · Test 1 · Curso 2026–2027 · UPV**  
> Material de referencia: *Lessons* (teoría/libro), materiales de teoría y seminarios, prácticas de Unity y planificación de la asignatura.  
> **Alcance:** hasta el examen tipo test del **17/11/2026** (incluidos gestión del tiempo y detección/resolución de colisiones). Quedan fuera los contenidos posteriores de audio, multijugador/Photon, dispositivos, móvil y realidad virtual.  
> **Advertencia documental:** este documento sintetiza el temario y las explicaciones trabajadas a lo largo de la conversación. He podido cotejar el calendario de la asignatura, pero **no volver a abrir todos los PDF originales ni `Seminarios.zip` en esta sesión**. Las referencias por título orientan dónde repasar; no certifican una auditoría página a página de todos los archivos.

## Índice

1. [Ludología: juego, diversión, decisiones y flujo](#1-ludología-juego-diversión-decisiones-y-flujo)
2. [Ciclo de vida, preproducción y documentos](#2-ciclo-de-vida-preproducción-y-documentos)
3. [Equipo profesional y proceso de pruebas](#3-equipo-profesional-y-proceso-de-pruebas)
4. [Diseño de interfaces y experiencia de usuario](#4-diseño-de-interfaces-y-experiencia-de-usuario)
5. [Unity: escena, GameObjects, componentes y prefabs](#5-unity-escena-gameobjects-componentes-y-prefabs)
6. [Fundamentos gráficos, transformaciones y cámaras](#6-fundamentos-gráficos-transformaciones-y-cámaras)
7. [Grafos de escena, visibilidad y LOD](#7-grafos-de-escena-visibilidad-y-lod)
8. [Iluminación, sombras y materiales](#8-iluminación-sombras-y-materiales)
9. [UI en Unity: Canvas, RectTransform y controles](#9-ui-en-unity-canvas-recttransform-y-controles)
10. [Programación C# y scripting de Unity](#10-programación-c-y-scripting-de-unity)
11. [Animación, Animator y humanoides](#11-animación-animator-y-humanoides)
12. [Gestión del tiempo y sincronización](#12-gestión-del-tiempo-y-sincronización)
13. [Simulación física y métodos numéricos](#13-simulación-física-y-métodos-numéricos)
14. [Detección y resolución de colisiones](#14-detección-y-resolución-de-colisiones)
15. [Relaciones con las prácticas](#15-relaciones-con-las-prácticas)
16. [Errores frecuentes y diferencias fundamentales](#16-errores-frecuentes-y-diferencias-fundamentales)
17. [Guía de fuentes por bloque](#17-guía-de-fuentes-por-bloque)

\newpage

## 1. Ludología: juego, diversión, decisiones y flujo

### 1.1. Qué es un juego

Un juego es una actividad voluntaria realizada dentro de un **marco** definido, bajo unas reglas y con objetivos. Las elecciones de quien juega influyen en el desarrollo de la experiencia; su resultado puede ser incierto. El juego es además una forma de aprendizaje y práctica de habilidades.

Conviene distinguir tres palabras:

- **Marco:** frontera conceptual que separa el contexto del juego de la vida real.
- **Mecánica:** acciones y procedimientos que utiliza el jugador para jugar.
- **Interfaz:** medio de comunicación entre el jugador y el sistema, tanto de entrada como de salida.

Ejemplo: en una aventura, pulsar un botón para saltar forma parte de la interacción mecánica; el botón del mando y la representación en pantalla participan en la interfaz. Las reglas que establecen cuándo se puede saltar pertenecen al sistema de juego.

### 1.2. Categorías de diversión

Los apuntes presentan tres categorías que **se pueden solapar**:

| Categoría | Capacidades o experiencias predominantes | Ejemplos |
|---|---|---|
| Física | Coordinación, movimiento y destreza corporal | Juegos de baile o actividad motora |
| Social | Comunicación, relación y cooperación/competición | Juegos cooperativos y experiencias multijugador |
| Mental | Patrones, razonamiento, planificación y aprendizaje | Puzles y estrategia |

**No son géneros de videojuegos**: acción, aventura y estrategia son etiquetas de género, no las tres categorías de diversión de esta clasificación.

### 1.3. Objetivos y decisiones

Los **objetivos globales** describen la meta principal de la experiencia; los **objetivos locales** son pasos que permiten acercarse a ella. Una decisión significativa ofrece consecuencias comprensibles y relevantes. Si todas las decisiones llevan al mismo resultado, escoger pierde interés.

El jugador necesita **realimentación**: información que explique el resultado de sus acciones. Una buena interfaz ayuda a mostrar esa consecuencia sin sobrecargar la experiencia.

### 1.4. Convexidad

La *convexidad* organiza puntos de decisión que se abren en varias rutas y luego vuelven a converger. Permite ofrecer libertad mientras se mantiene cierto control sobre la progresión narrativa. Puede aplicarse a misiones, niveles o a todo un juego.

La explicación del material se vincula a estructuras clásicas de **planteamiento, nudo y desenlace**, y a series de puntos con pocas o muchas decisiones.

### 1.5. Flujo, dificultad y aprendizaje

El **flujo** es un estado de concentración sostenida cuando los desafíos se ajustan a las habilidades. La dificultad demasiado baja favorece el aburrimiento; una dificultad demasiado alta puede generar frustración. Un buen diseño introduce retos y habilidades de manera progresiva.

La clave no es que el juego sea siempre sencillo, sino que el jugador pueda aprender e ir dominando nuevas mecánicas.

### 1.6. Psicología y condicionamiento operante

En el condicionamiento operante se clasifican las consecuencias de una conducta según dos criterios independientes:

| | Se introduce un estímulo | Se elimina un estímulo |
|---|---|---|
| **Aumenta la conducta** | Refuerzo positivo | Refuerzo negativo |
| **Disminuye la conducta** | Castigo positivo | Castigo negativo |

**Positivo/negativo** no significa bueno/malo: significa añadir/quitar un estímulo. **Refuerzo/castigo** describe el efecto sobre la frecuencia de la conducta. Por ejemplo, retirar un sonido molesto cuando el jugador realiza una acción y conseguir que la repita más es refuerzo negativo.

**Fuente orientativa:** *Introducción a los videojuegos. Ludología, diversión y juego*; *Juego, flujo y psicología*.

\newpage

## 2. Ciclo de vida, preproducción y documentos

### 2.1. Fases y propósito

La creación de videojuegos no empieza con el código. El material distingue investigación y preparación, diseño, evaluación, preprogramación, programación, testeo, pulido, documentación/tutoriales y actividades posteriores al lanzamiento (incluido el análisis *post-mortem*).

Las fases pueden solaparse y las decisiones de una afectan al resto. Una mala elección temprana puede incrementar el coste de cambios posteriores.

### 2.2. Hitos de preproducción

Los tres hitos trabajados en las lecciones son:

1. **Creación de concepto:** selección y generación de ideas.
2. **Prototipado:** probar ideas, viabilidad y aspectos nuevos de la tecnología o mecánica.
3. **GDD:** documentar de manera consistente qué juego debe desarrollarse.

Antes de comprometer recursos conviene evaluar si la idea es viable con el tiempo, las personas y el presupuesto disponibles.

### 2.3. Documentación: concepto, pitch, GDD y planificación

| Documento | Objetivo | Profundidad |
|---|---|---|
| Concepto abstracto | Expresar la idea diferenciadora en unas frases | Muy breve |
| Pitch Document | Comunicar y defender el proyecto ante responsables/financiación | Breve, orientado a presentación |
| Documento de Concepto | Describir la propuesta y sus características principales | Más detallado que el pitch |
| **GDD** | Especificar mecánicas, niveles, personajes, interfaz, reglas y experiencia | Documento detallado y evolutivo |
| Documento de Diseño Técnico | Transformar el diseño en arquitectura, tareas, herramientas y necesidades técnicas | Orientado al equipo de implementación |
| Plan de producción de arte | Definir flujo y necesidades para crear modelos, texturas, animaciones y otros recursos | Orientado a producción artística |
| Plan de proyecto | Organizar hitos, costes, recursos, fechas y responsabilidades | Orientado a gestión |

El GDD contiene una **descripción estática** de objetos, elementos y personajes (qué son y cómo son) y una **dinámica** (interacción, rol y comportamiento en el juego). Puede contener objetivos, recompensas, puntuaciones, narrativa, controles, HUD, IA y niveles. Su valor es evitar ambigüedades entre miembros del equipo; los apuntes recomiendan formatos editables y compartidos como una wiki interna para documentos extensos.

**Diferencia que salió repetidamente en los tests:** el *pitch* vende o comunica la idea; el **GDD especifica el juego**.

### 2.4. Tres estructuras de diseño

- **Entrada/salida (E/S):** controles, representación, comunicación y realimentación con el usuario.
- **Juego:** reglas, retos, relaciones causales, progresión y sistema de objetivos.
- **Programa:** módulos, datos, arquitectura y decisiones de software.

Deben diseñarse conjuntamente: cambiar una mecánica puede obligar a modificar los controles o la arquitectura.

### 2.5. Versiones y cierre de producción

| Etapa | Característica |
|---|---|
| Pre-Alfa | Construcción y primeras comprobaciones |
| Alfa | Versión para verificación; puede estar incompleta/inestable |
| **Beta** | **Congelación de características**; se priorizan errores y pequeños ajustes |
| Release Candidate | Versión muy estable, candidata a publicación |
| Gold | Versión final preparada para distribución |

No confundir **Beta** con «seguir añadiendo libremente nuevas características».

**Fuentes orientativas:** *Producción del juego*; *Ciclo de vida del juego. GDD*; materiales de *Concepto abstracto*, *Pitch y CD* y *Otros documentos* del ZIP.

\newpage

## 3. Equipo profesional y proceso de pruebas

El equipo combina distintas responsabilidades:

- **Productor interno:** coordina personas, calendario, recursos, riesgos y progreso dentro del estudio.
- **Productor externo/editora:** supervisa el proyecto desde la organización que lo financia/publica y gestiona la relación con el estudio.
- **Diseñador del juego:** define reglas, experiencia, mecánicas y documentación de diseño.
- **Diseñador de niveles:** construye experiencias y retos particulares en cada nivel.
- **Escritor:** prepara textos y narrativas modulares compatibles con recorridos no lineales y repeticiones.
- **Director técnico/programación:** establecen estrategia tecnológica, arquitectura, motores, herramientas y sistemas.
- **Director artístico y artistas:** definen el estilo visual y crean recursos a partir de la dirección artística.
- **Director de pruebas y probadores:** detectan defectos, reproducen errores y evalúan también jugabilidad, usabilidad y diversión.

Un buen informe de defecto debe incluir pasos de reproducción, contexto, resultados esperados/observados y evidencia útil. El equipo de pruebas no se limita a comprobar que el programa compile.

**Fuente orientativa:** *Equipo de desarrollo del juego* y sección de *Test* de la teoría.

\newpage

## 4. Diseño de interfaces y experiencia de usuario

### 4.1. Finalidad y principios

La interfaz permite al usuario percibir información, tomar decisiones e interactuar con el juego. Debe combinar claridad, consistencia, legibilidad, realimentación y una navegación apropiada a la plataforma (teclado, ratón, gamepad, etc.). La decoración no debe ocultar las funciones importantes.

El profesor insiste en **planificar** y reservar tiempo real para revisiones. El tiempo de pulido no debe utilizarse simplemente para terminar trabajo atrasado.

### 4.2. Front-end, HUD e interfaces diegéticas

- **Front-end:** pantallas exteriores al transcurso de la partida (título, acceso, configuración inicial, etc.). En la definición estudiada no engloba los menús que se utilizan durante la partida, como el de pausa.
- **HUD:** indicadores visibles durante el juego (vida, recursos, munición, puntuación, mapa...).
- **Interfaz diegética:** interfaz que existe dentro del universo del juego y puede ser percibida por el personaje, como la pantalla de una máquina en un escenario.

El diseño del front-end puede expresarse mediante **diagramas de flujo**. Para diagramas ampliables los apuntes recomiendan formato vectorial. La llamada **regla del Enter** propone facilitar el inicio de partida mediante opciones por defecto razonables. La referencia **7 ± 2** aparece en los criterios generales al hablar de carga informativa.

### 4.3. Elementos de interfaz

| Elemento | Propósito |
|---|---|
| Botón | Ejecutar una acción con estados visuales (normal, foco/seleccionado, pulsado, deshabilitado) |
| Slider | Elegir un valor en un intervalo |
| Toggle/conmutador | Activar/desactivar una opción |
| Grupo de opciones | Gestionar exclusividad o selección permitida |
| Selector/lista | Recorrer y escoger elementos |
| Menú de tarta | Presentar opciones en distribución circular |
| Pop-up | Mostrar un cuadro auxiliar sobre la pantalla de origen |
| Entrada de texto | Introducir caracteres con teclado o selector visual |

Los cambios de estado de botones deben ser perceptibles. La señal de «seleccionado» no equivale necesariamente a «pulsado». En el modelo trabajado, el clic se confirma al soltar dentro del mismo botón, no únicamente al presionar.

**Fuentes orientativas:** *Diseño del interfaz del juego*; *Game UI elements - Botones*; *Estado de los Botones*; *HUD*; *Menús y Entrada de texto*; *Deslizadores, Conmutadores, Selectores y Listas*.

\newpage

## 5. Unity: escena, GameObjects, componentes y prefabs

La unidad organizativa básica de Unity es el **GameObject**. Su comportamiento se define mediante **componentes**; el único componente obligatorio en todo GameObject es **Transform**.

### 5.1. Componentes frecuentes

| Componente | Función |
|---|---|
| Transform | Posición, rotación, escala y jerarquía |
| Mesh Renderer | Representación visual |
| Camera | Vista de la escena |
| Light | Fuente de iluminación |
| Collider | Geometría de interacción física |
| Rigidbody | Simulación dinámica |
| Animator | Animación y estados |
| MonoBehaviour | Comportamiento programado |

### 5.2. Ventanas del Editor

- **Hierarchy:** estructura de GameObjects de la escena.
- **Scene:** exploración y edición de la escena.
- **Game:** vista generada para el jugador.
- **Inspector:** propiedades del objeto o recurso seleccionado.
- **Project:** recursos del proyecto.
- **Console:** mensajes y errores.

En la vista Scene, `Alt + botón izquierdo` permite orbitar; `F` centra el objeto seleccionado; las flechas de Orientation alinean la vista con ejes. Pulsar su cubo central o texto inferior alterna entre perspectiva y paralela.

### 5.3. Prefabs

Un **Prefab** es una plantilla reutilizable que conserva componentes, propiedades e hijos. Permite crear muchas instancias consistentes y mantener una relación de configuración con el recurso base.

### 5.4. Transformaciones padre–hijo

La transformación local de un hijo se interpreta respecto al padre. Mover o rotar el padre puede afectar a sus descendientes. Un objeto vacío puede servir como pivote organizativo incluso sin malla visible.

**Fuentes orientativas:** *Intro a Unity 3D*; *Tipos fundamentales de Unity*; *03GrafoEscenaEnUnity*.

\newpage

## 6. Fundamentos gráficos, transformaciones y cámaras

### 6.1. Coordenadas, geometría y texturas

Las transformaciones principales son **traslación, rotación y escala**. Los materiales de infografía tratan sistemas de coordenadas dextrógiros y levógiros, vectores y normales. Una **normal** describe la orientación de una superficie y se utiliza en cálculos de iluminación.

Una textura enriquece visualmente la apariencia de una malla **sin obligar a añadir polígonos**. No es lo mismo que añadir un Collider: uno afecta a apariencia y el otro a interacciones físicas.

### 6.2. Perspectiva frente a ortográfica

| Perspectiva | Ortográfica/paralela |
|---|---|
| Objetos lejanos aparecen menores | Tamaño aparente independiente de distancia |
| Las paralelas pueden converger en la imagen | Conserva paralelismo en la proyección |
| Parámetro de encuadre característico: FOV | Parámetro característico: Orthographic Size |

**Orthographic Size** representa la mitad de la altura visible en unidades del mundo:

$$
\text{Altura visible}=2\cdot\text{Orthographic Size}
$$

### 6.3. Razón de aspecto y campo de visión

La **razón de aspecto** es anchura/altura (por ejemplo, 16:9). El **campo de visión** expresa la apertura angular de la cámara. Son propiedades diferentes.

### 6.4. Frustum, Near, Far y Viewport Rect

El volumen de visión o **frustum** está delimitado por planos laterales y planos cercano/lejos. Un objeto totalmente fuera puede descartarse; uno que intersecta un plano puede recortarse.

**Viewport Rect** indica *en qué región de pantalla* se dibuja la cámara mediante coordenadas normalizadas `X`, `Y`, `W`, `H`. No define cuánto mundo entra en el campo de visión.

Las propiedades de cámaras estudiadas también incluyen `Culling Mask`, `Clear Flags`, profundidad/orden de dibujo y posibles combinaciones de varias cámaras.

**Fuentes orientativas:** *Cámaras sintéticas*; *Transformaciones*; *Intro a Unity 3D*; material de iluminación de Unity.

\newpage

## 7. Grafos de escena, visibilidad y LOD

### 7.1. Organización

Un **grafo de escena** organiza elementos y sus relaciones espaciales; puede ser una jerarquía de nodos, con grupos y hojas. Los apuntes distinguen filosofías históricas **funcional** y **orientada a objetos**.

- **Nodos Grupo:** referencian otros nodos.
- **Nodos Hoja:** representan elementos como geometría, luces y cámaras.
- **Switch:** selecciona o deshabilita hijos.
- **Nodos de transformación:** aplican transformaciones a su rama.
- **Nodos LOD:** permiten escoger niveles de detalle según criterios.

En un recorrido del grafo se distinguen **Update → Cull → Draw**: actualizar el estado, determinar qué es visible y producir las órdenes de representación. **Esto no son las fases de detección de colisiones.**

### 7.2. Culling

| Técnica | Qué evita representar |
|---|---|
| Backface Culling | Caras orientadas de espaldas |
| Frustum Culling | Objetos fuera del volumen de visión |
| Occlusion Culling | Objetos ocultos detrás de otros |

En objetos cerrados y opacos, la explicación del profesor considera que aproximadamente la mitad de las caras pueden quedar orientadas de espaldas al observador, aunque la proporción depende de la escena concreta.

**EVS** es el conjunto exacto de visibles y resulta costoso. **PVS** es un conjunto potencialmente visible, más fácil/rápido de aproximar. El *Z-buffer* resuelve después la visibilidad a nivel de píxel.

### 7.3. LOD: generación, selección y cambio

**Level of Detail** adapta la complejidad del modelo según distancia y contribución a la imagen. En la convención de la práctica:

| Nombre | Nivel |
|---|---|
| LOD0 | Modelo más detallado |
| LOD1 | Menor detalle |
| LOD2 | Todavía menor detalle |

Un cambio brusco produce *popping*. La **histéresis** reduce cambios repetidos cerca de un umbral; otras técnicas mezclan modelos durante la transición o utilizan detalle continuo (**CLOD**).

**Fuentes orientativas:** *Grafos de escena. Intro*; *Grafos de escena. Nodos*; *03GrafoEscenaEnUnity*.

\newpage

## 8. Iluminación, sombras y materiales

### 8.1. Las cuatro fuentes de luz

| Fuente | Característica importante |
|---|---|
| Puntual (*Point*) | Emite en todas direcciones; su **rotación es irrelevante**; tiene `Range` |
| Foco (*Spot*) | Emite dentro de un cono orientado |
| Direccional | Define una dirección; su **posición es irrelevante** |
| Área | Emite desde una superficie; en el sistema expuesto se trabaja con iluminación precalculada |

**Ojo:** girar una luz puntual no convierte su emisión en un cono. El cono corresponde al foco.

### 8.2. Técnicas escénicas

- **Tres puntos:** luz clave (principal), relleno (reduce contraste) y trasera (destaca silueta).
- **Clave alta:** escena luminosa, más relleno, menor contraste.
- **Clave baja:** sombras y zonas oscuras predominantes, gran contraste y áreas intensas de luz.

La teoría también relaciona la iluminación con sensación de lugar/tiempo y expresión emocional. La iluminación **local** considera principalmente luz directa; la **global** también contempla rebotes e interacciones indirectas.

### 8.3. Iluminación dinámica y cocinada

- **Realtime:** calculada durante la ejecución.
- **Baked/cocinada:** precalculada y almacenada (por ejemplo, en *lightmaps*).
- **Mixed:** combina comportamientos para elementos estáticos y dinámicos según el pipeline y configuración estudiados.

Las **Light Probes** almacenan muestras de iluminación para objetos dinámicos. Las **Reflection Probes** capturan información para reflejos, almacenada en un **cubemap**; las modalidades enumeradas son **Baked, Custom y Realtime**.

### 8.4. Materiales

| Propiedad | Significado |
|---|---|
| Albedo | Color de base |
| Metallic | Carácter metálico |
| Smoothness | Pulido |
| Normal Map | Irregularidad aparente de las normales |
| Height Map | Altura/relieve aparente |
| Occlusion | Oclusión ambiental |
| Emission | Emisión de luz propia |
| Tiling/Offset | Repetición/desplazamiento de textura |

Los modos **Opaque, Cutout, Fade y Transparent** corresponden a materiales del Shader Estándar, no a modos de Reflection Probe. Los métodos de renderizado estudiados incluyen Forward y Deferred, además de sombreado por vértice o píxel y *Shadow Mapping*.

**Fuentes orientativas:** *P02 IluminacionEnUnity* y *04TecnicasDeIluminacion*.

\newpage

## 9. UI en Unity: Canvas, RectTransform y controles

### 9.1. Canvas

| Modo | Posición/representación |
|---|---|
| Screen Space - Overlay | Sobre la pantalla, sin cámara explícita asignada |
| Screen Space - Camera | Con una cámara explícita |
| World Space | Dentro de la escena 3D; útil para interfaces diegéticas |

### 9.2. RectTransform, anclas y pivote

El **pivote** es el punto local de referencia para transformaciones. Las **anclas** determinan la relación del rectángulo hijo con el padre mediante coordenadas relativas de 0 a 1.

| Anclaje | Comportamiento típico |
|---|---|
| Un punto | Tamaño fijo |
| Dos puntos separados horizontalmente | Ancho adaptable |
| Dos puntos separados verticalmente | Altura adaptable |
| Cuatro puntos | Anchura y altura adaptables |

`Width` y `Height` describen dimensiones; `Left`, `Right`, `Top`, `Bottom` describen distancias/huecos respecto a anclas en configuraciones de estiramiento.

### 9.3. Image

| Image Type | Acción |
|---|---|
| Simple | Escalar sprite completo |
| Sliced | Dividir en nueve regiones (3×3); preservar esquinas |
| Tiled | Repetir la región central |
| Filled | Revelar/rellenar imagen de forma progresiva |

### 9.4. Organización y componentes interactivos

Los grupos automáticos son **Horizontal Layout Group**, **Vertical Layout Group** y **Grid Layout Group**. No confundirlos con tipos de luces.

En los controles:

- **Toggle Group:** regula exclusividad; `Allow Switch Off` puede permitir que ninguna opción quede seleccionada.
- **Slider:** `Min Value`, `Max Value`; `Whole Numbers` restringe a enteros.
- **Input Field:** `Placeholder` muestra indicación inicial; `Content Type` define formato, como `Email Address`, `Password`, `Integer`, etc.; `On Value Changed` responde a modificaciones y `End Edit` al finalizar.
- **Scrollbar:** `Value` indica posición; `Size` el tamaño proporcional del mando deslizante.
- **Scroll Rect:** controla contenido desplazable dentro de una zona visible.

### 9.5. Scroll Rect: la distinción más repetida

| Propiedad | Efecto |
|---|---|
| Unrestricted | Desplazamiento sin límites de borde |
| Elastic | Permite rebasar límite y volver con efecto elástico |
| Clamped | Restringe al límite sin sobrepasarlo |
| Elasticity | Intensidad/comportamiento del rebote |
| Deceleration Rate | Pérdida de velocidad tras soltar |
| Horizontal / Vertical | Ejes permitidos |

Según el documento de clase: con `Deceleration Rate = 0`, el movimiento se detiene al soltar; con `1`, no se desacelera.

**Fuentes orientativas:** *Canvas o lienzos*; *Transf. Rect-Anclas-Pivotes*; *Texto e imagen*; *Componentes Interactivos* del ZIP; prácticas de splash, menú principal y animación del menú.

\newpage

## 10. Programación C# y scripting de Unity

### 10.1. Tipos y referencias

Los tipos **por valor** contienen una copia independiente del dato cuando se asignan normalmente a otra variable (`int`, `float`, estructuras...). Los tipos **por referencia** permiten que dos variables apunten al mismo objeto; modificar un atributo del objeto compartido puede verse desde ambas.

```csharp
int a = 10;
int b = a;
b = 20;           // a sigue siendo 10
```

```csharp
class Personaje { public int vida = 100; }
var a = new Personaje();
var b = a;
b.vida = 50;      // a.vida también es 50
```

Otros conceptos del material:

- `string` es **inmutable** (concatenar genera un resultado nuevo).
- `enum` proporciona nombres a estados discretos.
- `static` pertenece a la clase, no a una instancia concreta.
- `const` exige un valor de compilación; `readonly` puede inicializarse en declaración o constructor.
- `int?` admite un entero o `null`.
- `struct` es un tipo por valor y puede incluir métodos.

### 10.2. MonoBehaviour y ciclo de vida

| Método | Uso habitual |
|---|---|
| Awake | Inicialización temprana y referencias |
| OnEnable | Responder a activación |
| Start | Inicialización antes de actualizaciones |
| Update | Lógica por fotograma |
| FixedUpdate | Paso fijo, vinculado a física |
| LateUpdate | Ejecutar tras Update, útil para seguimiento de cámara |
| OnDisable / OnDestroy | Responder a desactivación o destrucción |
| OnGUI | GUI inmediata tradicional, según material de clase |

No es correcto asociar una fuerza constante únicamente a `Start`: en los apuntes se recomienda **FixedUpdate** para aplicaciones periódicas de fuerza sobre Rigidbody.

### 10.3. Inspector, serialización y recursos

`public` hace visible/accesible el campo bajo las condiciones de serialización; `[SerializeField]` permite exponer en Inspector un campo privado serializable, preservando el encapsulamiento.

`GetComponent<T>()` obtiene un componente del GameObject. `Instantiate()` crea instancias. `Destroy()` programa la destrucción de un objeto. `SetActive()` activa o desactiva un GameObject.

`ScriptableObject` sirve para almacenar configuraciones o datos en recursos independientes de los GameObjects. La clase se define normalmente en `.cs`; una instancia de recurso puede guardarse como `.asset`. `MonoBehaviour`, en cambio, suele proporcionar comportamiento como componente de escena.

**Fuentes orientativas:** *TiposFundamentalesUnity*; *Scripting en Unity3D — tipos básicos, enumerados, clases y varios*; *Unity3D - Scripting métodos básicos*.

\newpage

## 11. Animación, Animator y humanoides

### 11.1. Clips, keyframes y transiciones

Un **Animation Clip** almacena variaciones de propiedades a lo largo del tiempo. Los **keyframes** fijan valores en instantes concretos; los valores intermedios pueden interpolarse.

Un **Animator Controller** describe estados y transiciones. Parámetros como `Float`, `Int`, `Bool` y `Trigger` permiten controlar cambios entre estados. Un Trigger puede activarse mediante `SetTrigger()` y reiniciarse con `ResetTrigger()`.

`Has Exit Time` y `Exit Time` controlan condiciones temporales para dejar un estado. Los **Blend Trees** mezclan animaciones en función de parámetros; `Threshold` indica valores de referencia para las animaciones dentro del árbol.

### 11.2. Rigging, skinning, Avatar e IK

| Concepto | Qué realiza |
|---|---|
| **Rigging** | Crea la jerarquía de huesos/articulaciones |
| **Skinning** | Vincula malla y huesos para deformarla |
| Avatar | Mapea el esqueleto a una estructura humanoide |
| Retargeting | Reutiliza animaciones entre esqueletos compatibles |
| FK (cinemática directa) | De articulaciones a posición del efector |
| IK (cinemática inversa) | De objetivo del efector a articulaciones necesarias |

La postura **T-pose** aparece como referencia para configurar el Rig humanoide.

### 11.3. Capas, máscaras y movimiento raíz

La capa base del Animator tiene **índice 0**. Las capas superiores pueden aplicarse con un `Weight` y máscaras:

- **Humanoid Mask:** selección de zonas del cuerpo.
- **Transform Mask:** selección específica de huesos.
- **Override:** contribución que reemplaza el resultado previo según peso/máscara.
- **Additive:** combina la nueva capa con las inferiores.

`Root Motion` utiliza movimiento contenido en la animación para desplazar el personaje. `Loop Time` permite repetir un clip cíclico; `Loop Pose` ayuda a encajar principio y final del ciclo.

Los **Animation Events** invocan un método de script en un instante determinado del clip.

**Fuentes orientativas:** *T04 Animación en Unity*; *AnimacionHumanoide*; *AnimacionHumanoide2*; *StarterAssets_Documentation*.

\newpage

## 12. Gestión del tiempo y sincronización

`Update()` se vincula a la actualización por fotograma. Como la frecuencia gráfica puede variar, se utiliza `Time.deltaTime` para expresar desplazamientos dependientes del tiempo y no directamente de los FPS:

$$
\Delta x = v\cdot \Delta t
$$

`FixedUpdate()` trabaja con pasos fijos apropiados para simulación física, relacionados con `Time.fixedDeltaTime`. Un mismo fotograma puede corresponder a cero, una o varias actualizaciones físicas según el estado temporal.

`Time.timeScale` modifica la escala a la que avanza el tiempo del juego en muchos sistemas vinculados al tiempo escalado. Ejemplos del material:

| Time Scale | Interpretación |
|---|---|
| 1 | Normal |
| 0,5 | Mitad de velocidad del tiempo escalado |
| 2 | Doble velocidad del tiempo escalado |
| 0 | Pausa de los sistemas dependientes de ese tiempo |

No significa que absolutamente toda ejecución de C# se detenga. La interfaz y ciertos eventos pueden seguir respondiendo.

`Maximum Allowed Timestep` limita el tiempo acumulado dedicado a física bajo sobrecarga. También aparecen los estados de sueño de cuerpos rígidos y el método `WakeUp()` para despertarlos.

**Fuente orientativa:** *Gestión del tiempo en Unity3D*.

\newpage

## 13. Simulación física y métodos numéricos

### 13.1. Motores y componentes

La teoría de Unity distingue **PhysX para simulación 3D** y **Box2D para simulación 2D**. Los cuerpos rígidos reciben fuerzas y pueden desplazarse y rotar. Los Colliders determinan geometría de contacto.

### 13.2. Rigidbody

| Propiedad | Significado |
|---|---|
| Mass | Masa |
| Drag | Resistencia al movimiento lineal |
| Angular Drag | Resistencia al giro |
| Use Gravity | Influencia de la gravedad |
| Is Kinematic | Control externo/animado, sin impulso dinámico habitual del motor |
| Interpolate | Suavizado utilizando estados anteriores |
| Extrapolate | Predicción hacia delante para suavizado |

**Drag $\neq$ Angular Drag:** el primero está relacionado con desplazamiento; el segundo con rotación.

### 13.3. Fuerza e impulso

$$
F=m\cdot a
$$

`ForceMode.Force` expresa aplicación de fuerza durante el proceso de simulación. `ForceMode.Impulse` corresponde a un impulso instantáneo. El impulso modifica el estado físico calculado por el motor; no equivale a asignar directamente `transform.position`.

### 13.4. Integración numérica

El motor debe aproximar cómo cambian las variables de estado en cada paso temporal. El material de simulación presenta:

| Orden en la clasificación de apuntes | Ejemplos |
|---|---|
| Primero | Euler, Euler posterior, Euler semiimplícito |
| Segundo | Verlet, Crank–Nicolson, Beeman, Midpoint, Heun, Newmark |
| Superior | Familia Runge–Kutta y otros métodos |

La reducción del paso temporal puede mejorar precisión, con más cálculos. Un integrador de orden superior puede reducir errores, también a cierto coste.

### 13.5. Materiales físicos y articulaciones

Los **Physic Materials** permiten configurar fricción y rebote (`Bounciness`). La fricción estática y la dinámica no son exactamente iguales: una se relaciona con resistir el inicio del deslizamiento y otra con el deslizamiento en marcha.

Las **Joints** conectan Rigidbody entre sí o a puntos fijos, según el tipo: `Hinge`, `Spring`, `Fixed`, etc. La ley de Hooke se expresa en el material como una fuerza restauradora proporcional a deformación:

$$
F=-k\cdot\Delta x
$$

**Fuentes orientativas:** *Simulación Física - Introducción*, *Funcionalidad*, *Simulación numérica* y *Simulación física en Unity3D*.

\newpage

## 14. Detección y resolución de colisiones

### 14.1. Geometría visual frente a física

Una malla visual compleja puede acompañarse de un Collider sencillo (caja, esfera, cápsula, etc.) para abaratar comprobaciones físicas. La geometría de renderizado no tiene por qué coincidir con la de colisiones.

### 14.2. Tres fases de detección

| Fase | Objetivo | Propiedad que importa |
|---|---|---|
| **Gruesa** (*broad phase*) | Buscar parejas candidatas | Se admiten **falsos positivos**, se evitan falsos negativos |
| **Media** | Refinar candidatas | Reducir falsos positivos |
| **Fina** (*narrow phase*) | Precisar colisión real, punto/instante/geometría | Comprobación exacta o de mayor precisión |

**No confundir** «Update, Cull, Draw» (recorridos gráficos) con «Gruesa, Media, Fina» (detección física).

### 14.3. Resolución

Una vez detectada la colisión, el material distingue:

- **Prólogo:** comprobar si el contacto debe ignorarse y lanzar notificaciones.
- **Colisión:** situar cuerpos y determinar velocidades/efectos físicos inmediatos.
- **Epílogo:** propagar efectos posteriores, como daños, sonidos o destrucciones.

El **coeficiente de restitución** describe el rebote normal. Como idea general: un valor cercano a 0 representa poca restitución y uno cercano a 1 mayor conservación de la magnitud de velocidad relativa normal en el caso ideal.

### 14.4. Trigger volumes

En Unity, un Collider con `Is Trigger` permite detectar **entrada, permanencia y salida** sin comportarse, por sí solo, como barrera sólida:

```csharp
void OnTriggerEnter(Collider other) { }
void OnTriggerStay(Collider other) { }
void OnTriggerExit(Collider other) { }
```

En la práctica estudiada, al menos uno de los Colliders tiene `Is Trigger` y al menos uno de los objetos participantes tiene Rigidbody. Puede quitarse `Mesh Renderer` para que el volumen de detección sea invisible.

**Fuentes orientativas:** *Fases en la detección de colisiones*, *Simulación Física - Detección*, *Resolución de colisiones*, *TriggerVolumes*.

\newpage

## 15. Relaciones con las prácticas

Estas prácticas sirven para conectar términos teóricos con acciones reales en Unity:

| Práctica o recurso | Conceptos que ilustra |
|---|---|
| TiposFundamentalesUnity | GameObjects, componentes, Prefabs, MonoBehaviour y ScriptableObject |
| Sistema Solar 3D | Jerarquías, transformaciones, rotación propia y `RotateAround` |
| Grafo de escena / tablero / LOD | Prefabs, culling y niveles de detalle |
| Iluminación en Unity | Luces, materiales, iluminación estática/dinámica y reflejos |
| Splash y menú principal | Canvas, imágenes, botones, anclas, layouts y animaciones de UI |
| Animación humanoide I/II | Clips, Avatar, retargeting, capas, eventos y Root Motion |
| Starter Assets | Controlador de personaje y dependencias `Input System` + `Cinemachine` |
| Física en Unity / esfera / laberinto | Rigidbody, fuerzas, fricción, rebote y paso temporal |
| TriggerVolumes | Eventos de entrada, permanencia y salida de Colliders trigger |

No todas estas tareas implican que el examen exija programarlas; sí muestran cómo se aplican los conceptos que aparecen en el temario.

\newpage

## 16. Errores frecuentes y diferencias fundamentales

> Tabla de revisión rápida construida a partir de los conceptos más confundidos durante la serie de tests 15–30. No sustituye la lectura de los temas anteriores.

| A | B | Diferencia para recordarlo |
|---|---|---|
| Diversión física/social/mental | Géneros de juego | Categorías de diversión $\neq$ géneros |
| Refuerzo | Castigo | Aumenta conducta / disminuye conducta |
| Positivo | Negativo | Se añade estímulo / se retira |
| Pitch | GDD | Presentación persuasiva / especificación del juego |
| Beta | Release Candidate | Congelación y correcciones / casi publicado |
| GameObject | Componente | Contenedor de escena / funcionalidad |
| Transform | Rigidbody | Transformación / movimiento físico |
| Perspectiva | Ortográfica | Distancia cambia tamaño aparente / no |
| Razón de aspecto | FOV | Ancho:alto / ángulo de visión |
| Orthographic Size | Viewport Rect | Altura de mundo visible / región de pantalla |
| Backface | Frustum | Caras traseras / objetos fuera del volumen |
| Occlusion | LOD | Objetos tapados / modelo menos detallado |
| Update → Cull → Draw | Gruesa → Media → Fina | Recorrido gráfico / detección física |
| EVS | PVS | Conjunto exacto / potencial |
| LOD0 | LOD2 | Más detalle / menos detalle en convención de práctica |
| Point Light | Spot Light | Emisión omnidireccional / cono orientado |
| Point Light | Directional Light | Rotación irrelevante / posición irrelevante |
| Light Probes | Reflection Probes | Iluminación / reflejos-cubemaps |
| Opaque, Cutout, Fade | Baked, Custom, Realtime | Modos de material / modos de reflection probe |
| Canvas Overlay | Canvas World Space | Superposición / dentro de escena 3D |
| Anclas horizontales | Anclas verticales | Ancho variable / altura variable |
| Anclas | Pivote | Referencia al padre / punto de transformación |
| Sliced | Tiled | Nueve regiones / patrón repetido |
| Elastic | Clamped | Rebote de borde / límite rígido |
| Elasticity | Deceleration Rate | Rebote / inercia tras arrastrar |
| On Value Changed | End Edit | Cambio de contenido / fin de edición |
| `string` | `Rigidbody` | Texto inmutable / cuerpo físico |
| Tipos por valor | Por referencia | Copia de datos / objeto compartido |
| Awake/Start | FixedUpdate | Inicialización / actualización física |
| Update | LateUpdate | Actualización / después de los Update |
| MonoBehaviour | ScriptableObject | Componente de comportamiento / recurso de datos |
| Rigging | Skinning | Crear esqueleto / asociar malla |
| FK | IK | De articulaciones a efector / de efector a articulaciones |
| Drag | Angular Drag | Desplazamiento / giro |
| Force | Impulse | Continuidad / acción instantánea |
| Collider | Trigger | Geometría física / detección de eventos sin barrera sólida |

\newpage

## 17. Guía de fuentes por bloque

Esta lista reúne **nombres de documentos usados o identificados durante la preparación**. Los títulos y algunas rutas pueden variar por acentos, espacios o versiones duplicadas. La guía permite localizar el PDF original, pero no equivale a un índice exhaustivo del ZIP.

| Tema | Archivos o secciones de referencia |
|---|---|
| Ludología y psicología | *Introducción a los videojuegos. Ludología, diversión y juego*; *Juego, flujo y psicología* |
| Producción y documentos | *Producción del juego*; *Ciclo de vida del juego. GDD*; *Concepto Abstracto*; *Pitch y CD*; *Otros documentos* |
| Equipo | *Equipo de desarrollo del juego* (introducción, programación, diseño, test) |
| Diseño de interfaz | *Diseño del interfaz del juego*; *Game UI elements* (Botones, Estado de Botones, HUD, Menús, Deslizadores y Listas) |
| Unity fundamentos | *Intro a Unity 3D*; *TiposFundamentalesUnity* |
| Infografía | *Transformaciones*; *Cámaras sintéticas* |
| Grafos | *Grafos de escena. Intro*; *Grafos de escena. Nodos*; *03GrafoEscenaEnUnity* |
| Iluminación | *P02 IluminacionEnUnity*; *04TecnicasDeIluminacion* |
| UI Unity | *Canvas o lienzos*; *Transf. Rect-Anclas-Pivotes*; *Texto e imagen*; *Componentes Interactivos* |
| Scripting | *Scripting en Unity3D (tipos básicos, enumerados, clases, varios)*; *Unity3D - Scripting métodos básicos* |
| Animación | *T04 Animación en Unity*; *AnimacionHumanoide*; *AnimacionHumanoide2*; *StarterAssets_Documentation* |
| Tiempo | *Gestión del tiempo en Unity3D* |
| Física | *Simulación Física - Introducción*; *Funcionalidad*; *Simulación numérica*; *Simulación física en Unity3D* |
| Colisiones | *Fases en la detección de colisiones*; *Detección de colisiones*; *Resolución de colisiones*; *TriggerVolumes* |

### Orden recomendado de lectura

Para una lectura continua: **1–4** (qué es un juego y cómo se produce), **5–8** (representación gráfica), **9–11** (interfaz, código y animación), **12–14** (tiempo, física y colisiones). Después, revisar las prácticas del **15** y utilizar la tabla del **16** para detectar confusiones.

### Alcance y verificación pendiente

La planificación de EVI 2026–2027 sitúa el **Test 1 el martes 17/11/2026**, después de la clase del **13/11** sobre detección de colisiones, y los temas de audio/multijugador aparecen desde el **24/11**. Esta delimitación procede del calendario. Las explicaciones temáticas recogen el estudio desarrollado en la conversación, pero para asegurar **cobertura literal de cada apartado y página** hay que contrastarlas con todos los PDF originales de Lessons y `Seminarios.zip` cuando vuelvan a estar accesibles.
