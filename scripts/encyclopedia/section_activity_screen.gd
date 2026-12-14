extends Control

signal closed

const UI = preload("res://scripts/math/math_ui.gd")
const Backdrop = preload("res://scripts/ui/encyclopedia_backdrop.gd")
const QUESTIONS_BACKGROUND = preload("res://assets/ui/encyclopedia/anatomy_questions_screen.png")
const HISTORY_QUESTIONS_BACKGROUND = preload("res://assets/ui/encyclopedia/history_questions_screen.png")
const ZOOLOGY_QUESTIONS_BACKGROUND = preload("res://assets/ui/encyclopedia/zoology_questions_screen.png")
const ASTRONOMY_QUESTIONS_BACKGROUND = preload("res://assets/ui/encyclopedia/astronomy_questions_screen.png")
const ZOOLOGY_CONTENT_PATH := "res://data/zoology/Enciclopedia_zoologia.json"
const ANATOMY_CONTENT_PATH := "res://data/anatomy/enciclopedia.json"
const ASTRONOMY_CONTENT_PATH := "res://data/astronomy/enciclopedia.json"
const HISTORY_CONTENT_PATH := "res://data/history/enciclopedia.json"
const BIOLOGY_CONTENT_PATH := "res://data/biology/enciclopedia.json"
const BIOLOGY_QUESTIONS_BACKGROUND = preload("res://assets/ui/encyclopedia/biology_questions_screen.png")
const ASTRONOMY_GAME_COVER := "res://assets/ui/encyclopedia/astronomy_game_cover.jpg"
const ASTRONOMY_GAME_MENU := "res://assets/ui/encyclopedia/astronomy_game_menu.jpg"
const GAME_BACKGROUNDS := {
	"Anatomía": "res://assets/ui/encyclopedia/anatomy_games_screen.jpg",
	"Astronomía": "res://assets/ui/encyclopedia/astronomy_games_screen.jpg",
	"Historia Universal": "res://assets/ui/encyclopedia/history_games_screen.jpg",
	"Zoología": "res://assets/ui/encyclopedia/zoology_games_screen.jpg",
	"Biología": "res://assets/ui/encyclopedia/biology_games_screen.jpg",
}
const ANATOMY_TERMS := [
	{"term": "corazón", "category": "Órgano", "definition": "El corazón impulsa la sangre por todo el cuerpo. Sus latidos ayudan a llevar oxígeno y nutrientes."},
	{"term": "cerebro", "category": "Órgano", "definition": "El cerebro coordina pensamientos, memoria, sentidos y muchos movimientos del cuerpo."},
	{"term": "fémur", "category": "Hueso", "definition": "El fémur está en el muslo y es el hueso más largo y resistente del cuerpo humano."},
	{"term": "estribo", "category": "Hueso del oído", "definition": "¡El hueso más pequeño del cuerpo humano es el estribo! Está en el oído medio y mide apenas unos milímetros."},
	{"term": "pulmones", "category": "Órganos", "definition": "Los pulmones permiten tomar oxígeno del aire y expulsar dióxido de carbono al respirar."},
	{"term": "estómago", "category": "Órgano", "definition": "El estómago mezcla y descompone los alimentos para que el cuerpo pueda continuar la digestión."},
	{"term": "hígado", "category": "Órgano", "definition": "El hígado procesa nutrientes, almacena energía y ayuda a limpiar la sangre."},
	{"term": "riñones", "category": "Órganos", "definition": "Los riñones filtran la sangre y ayudan a eliminar desechos y exceso de agua."},
	{"term": "esqueleto", "category": "Sistema óseo", "definition": "El esqueleto sostiene el cuerpo, permite el movimiento y protege órganos importantes."},
	{"term": "cráneo", "category": "Hueso", "definition": "El cráneo rodea y protege el cerebro."},
	{"term": "costillas", "category": "Huesos", "definition": "Las costillas forman una caja que protege el corazón y los pulmones."},
	{"term": "piel", "category": "Órgano", "definition": "La piel recubre el cuerpo y ayuda a protegerlo del entorno."},
	{"term": "ojos", "category": "Órganos de los sentidos", "definition": "Los ojos captan la luz y envían información al cerebro para que podamos ver."},
	{"term": "oídos", "category": "Órganos de los sentidos", "definition": "Los oídos nos permiten escuchar y también ayudan a mantener el equilibrio."},
]
const HISTORY_TERMS := [
	{"term": "prehistoria", "category": "Etapa histórica", "definition": "La prehistoria es el tiempo anterior a la invención de la escritura. Conocemos esa época gracias a restos, herramientas y pinturas."},
	{"term": "Mesopotamia", "category": "Civilización", "definition": "En Mesopotamia, entre los ríos Tigris y Éufrates, surgieron algunas de las primeras ciudades y formas de escritura."},
	{"term": "escritura cuneiforme", "category": "Invento", "definition": "La escritura cuneiforme se hacía presionando marcas en forma de cuña sobre tablillas de arcilla."},
	{"term": "Egipto antiguo", "category": "Civilización", "definition": "El antiguo Egipto se desarrolló junto al río Nilo. Sus habitantes construyeron templos y grandes pirámides."},
	{"term": "Grecia antigua", "category": "Civilización", "definition": "En la antigua Grecia surgieron ideas de filosofía, teatro y formas tempranas de democracia."},
	{"term": "Roma", "category": "Civilización", "definition": "Roma construyó caminos, puentes y acueductos que conectaron un extenso imperio."},
	{"term": "Edad Media", "category": "Periodo histórico", "definition": "La Edad Media fue un periodo de la historia europea entre la Antigüedad y la Edad Moderna."},
	{"term": "imprenta", "category": "Invento", "definition": "La imprenta de tipos móviles facilitó producir libros en mayor cantidad y compartir conocimientos."},
	{"term": "Renacimiento", "category": "Movimiento cultural", "definition": "El Renacimiento impulsó nuevas expresiones artísticas y científicas; comenzó en ciudades italianas."},
	{"term": "Revolución Industrial", "category": "Proceso histórico", "definition": "La Revolución Industrial transformó la producción con máquinas, fábricas y nuevas fuentes de energía."},
	{"term": "línea de tiempo", "category": "Herramienta histórica", "definition": "Una línea de tiempo ordena hechos y periodos para mostrar cuándo ocurrieron."},
	{"term": "Imperio mongol", "category": "Imperio", "definition": "En su mayor extensión, bajo Gengis Kan y sus sucesores, el Imperio mongol llegó a abarcar cerca del 22 % de las tierras del planeta y fue el mayor imperio contiguo conocido."},
]
const ASTRONOMY_TERMS := [
	{"term": "Sol", "category": "Estrella", "definition": "El Sol es la estrella del centro de nuestro sistema solar. Su luz y su calor hacen posible la vida en la Tierra."},
	{"term": "Luna", "category": "Satélite natural", "definition": "La Luna es el satélite natural de la Tierra. La vemos brillar porque refleja la luz del Sol."},
	{"term": "Tierra", "category": "Planeta", "definition": "La Tierra es el planeta donde vivimos y, hasta ahora, el único lugar conocido con vida."},
	{"term": "Marte", "category": "Planeta", "definition": "Marte es conocido como el planeta rojo por el polvo con óxido de hierro que cubre gran parte de su superficie."},
	{"term": "Júpiter", "category": "Planeta", "definition": "Júpiter es el planeta más grande del sistema solar. Tiene una enorme tormenta llamada Gran Mancha Roja."},
	{"term": "Saturno", "category": "Planeta", "definition": "Saturno tiene anillos muy visibles, formados por muchísimos fragmentos de hielo y roca."},
	{"term": "Vía Láctea", "category": "Galaxia", "definition": "La Vía Láctea es la galaxia donde se encuentran el Sol y nuestro sistema solar."},
	{"term": "estrella", "category": "Objeto celeste", "definition": "Una estrella es una gran esfera de gas muy caliente que produce luz y energía."},
	{"term": "planeta", "category": "Objeto celeste", "definition": "Un planeta gira alrededor de una estrella y no produce luz propia como ella."},
	{"term": "cometa", "category": "Objeto celeste", "definition": "Un cometa está hecho de hielo, polvo y roca. Al acercarse al Sol puede formar una brillante cola."},
	{"term": "eclipse solar", "category": "Fenómeno astronómico", "definition": "Un eclipse solar ocurre cuando la Luna pasa entre la Tierra y el Sol y tapa una parte de su luz."},
	{"term": "asteroide", "category": "Objeto celeste", "definition": "Un asteroide es un cuerpo rocoso que gira alrededor del Sol. Muchos se encuentran entre Marte y Júpiter."},
]
const ZOOLOGY_TERMS := [
	{"term": "mamífero", "category": "Grupo de animales", "definition": "Los mamíferos son animales vertebrados. La mayoría tiene pelo y las madres alimentan a sus crías con leche."},
	{"term": "ave", "category": "Grupo de animales", "definition": "Las aves tienen plumas, pico y alas. Nacen de huevos, aunque no todas vuelan."},
	{"term": "reptil", "category": "Grupo de animales", "definition": "Los reptiles respiran por pulmones y tienen la piel cubierta de escamas. Las serpientes y tortugas son reptiles."},
	{"term": "anfibio", "category": "Grupo de animales", "definition": "Muchos anfibios comienzan su vida en el agua y luego pueden vivir también en tierra. Las ranas son anfibios."},
	{"term": "insecto", "category": "Grupo de animales", "definition": "Los insectos tienen seis patas y el cuerpo dividido en cabeza, tórax y abdomen."},
	{"term": "vertebrado", "category": "Clasificación animal", "definition": "Un animal vertebrado tiene columna vertebral. Los peces, anfibios, reptiles, aves y mamíferos lo son."},
	{"term": "invertebrado", "category": "Clasificación animal", "definition": "Los invertebrados no tienen columna vertebral. Las mariposas, los pulpos y las estrellas de mar son ejemplos."},
	{"term": "hábitat", "category": "Ecología", "definition": "El hábitat es el lugar donde vive un animal y encuentra alimento, agua y refugio."},
	{"term": "migración", "category": "Comportamiento animal", "definition": "La migración es el viaje que hacen algunos animales en ciertas épocas para encontrar alimento o un clima adecuado."},
	{"term": "camuflaje", "category": "Adaptación", "definition": "El camuflaje ayuda a un animal a confundirse con el entorno para esconderse o acercarse a su alimento."},
	{"term": "jirafa", "category": "Mamífero", "definition": "La jirafa es el animal terrestre más alto. Su larga lengua, que puede medir cerca de 50 centímetros, le ayuda a alcanzar hojas altas."},
	{"term": "murciélago", "category": "Mamífero", "definition": "El murciélago es el único mamífero capaz de volar de forma sostenida. Muchos usan ecolocalización para orientarse."},
	{"term": "pulpo", "category": "Molusco", "definition": "El pulpo tiene ocho brazos y tres corazones. Puede cambiar de color para comunicarse o camuflarse."},
]
const BIOLOGY_TERMS := [
	{"term": "célula", "category": "Unidad de vida", "definition": "La célula es la unidad más pequeña de los seres vivos. Si se estirara por completo, el ADN de una célula humana mediría cerca de 2 metros, aunque cabe en su núcleo."},
	{"term": "ADN", "category": "Molécula", "definition": "El ADN guarda instrucciones que ayudan a formar y mantener a los seres vivos."},
	{"term": "fotosíntesis", "category": "Proceso biológico", "definition": "Durante la fotosíntesis, las plantas usan luz, agua y dióxido de carbono para fabricar alimento y liberar oxígeno."},
	{"term": "ecosistema", "category": "Ecología", "definition": "Un ecosistema incluye a los seres vivos de un lugar y las relaciones entre ellos y su ambiente."},
	{"term": "biodiversidad", "category": "Ecología", "definition": "La biodiversidad es la variedad de seres vivos que habitan un lugar o todo el planeta."},
	{"term": "productor", "category": "Cadena alimentaria", "definition": "Un productor, como una planta, fabrica su propio alimento y puede servir de alimento a otros seres vivos."},
	{"term": "consumidor", "category": "Cadena alimentaria", "definition": "Un consumidor obtiene energía al alimentarse de plantas u otros animales."},
	{"term": "descomponedor", "category": "Cadena alimentaria", "definition": "Hongos y algunas bacterias descomponen restos de seres vivos y devuelven nutrientes al ambiente."},
	{"term": "polinización", "category": "Proceso biológico", "definition": "La polinización traslada polen entre flores y permite que muchas plantas formen semillas."},
	{"term": "microorganismo", "category": "Ser vivo", "definition": "Un microorganismo es un ser vivo tan pequeño que normalmente se necesita un microscopio para observarlo."},
	{"term": "raíz", "category": "Parte de la planta", "definition": "La raíz fija la planta al suelo y absorbe agua y minerales."},
	{"term": "clorofila", "category": "Pigmento", "definition": "La clorofila es el pigmento verde que capta la luz necesaria para la fotosíntesis."},
]
const QUESTIONS := [
	{"q": "¿Qué órgano impulsa la sangre por el cuerpo?", "a": ["El corazón", "El estómago", "La piel"], "right": "El corazón", "fact": "El corazón bombea sangre para llevar oxígeno y nutrientes."},
	{"q": "¿Qué órganos usamos principalmente para respirar?", "a": ["Los pulmones", "Los riñones", "Los huesos"], "right": "Los pulmones", "fact": "Los pulmones ayudan a tomar oxígeno del aire."},
	{"q": "¿Qué parte protege el cerebro?", "a": ["El cráneo", "Las costillas", "La rodilla"], "right": "El cráneo", "fact": "Los huesos del cráneo rodean y protegen el cerebro."},
	{"q": "¿Qué órgano ayuda a descomponer los alimentos?", "a": ["El estómago", "El corazón", "El oído"], "right": "El estómago", "fact": "El estómago mezcla los alimentos durante la digestión."},
	{"q": "¿Qué estructura sostiene el cuerpo?", "a": ["El esqueleto", "Los pulmones", "La lengua"], "right": "El esqueleto", "fact": "El esqueleto sostiene el cuerpo y protege algunos órganos."},
	{"q": "¿Con qué parte del cuerpo escuchamos?", "a": ["Los oídos", "Los codos", "Los tobillos"], "right": "Los oídos", "fact": "Los oídos reciben sonidos y nos ayudan a escucharlos."},
	{"q": "¿Qué órgano nos ayuda a pensar y recordar?", "a": ["El cerebro", "El estómago", "El hígado"], "right": "El cerebro", "fact": "El cerebro coordina muchas actividades del cuerpo."},
	{"q": "¿Qué protege el corazón y los pulmones?", "a": ["Las costillas", "Los dedos", "La mandíbula"], "right": "Las costillas", "fact": "Las costillas forman una caja que protege esos órganos."},
	{"q": "¿Qué parte del cuerpo nos permite ver?", "a": ["Los ojos", "Los hombros", "Las rodillas"], "right": "Los ojos", "fact": "Los ojos captan la luz y nos permiten ver el entorno."},
	{"q": "¿Cuál es el órgano más grande del cuerpo?", "a": ["La piel", "El corazón", "El cerebro"], "right": "La piel", "fact": "La piel cubre y ayuda a proteger todo el cuerpo."},
]
const HISTORY_QUIZ := [
	{"q": "¿Junto a qué río se desarrolló el antiguo Egipto?", "a": ["Nilo", "Amazonas", "Danubio"], "right": "Nilo", "fact": "Las crecidas del Nilo ayudaban a cultivar las tierras egipcias."},
	{"q": "¿Qué civilización usó la escritura cuneiforme?", "a": ["Mesopotamia", "Imperio inca", "Antigua Roma"], "right": "Mesopotamia", "fact": "Se escribía con marcas en forma de cuña sobre arcilla."},
	{"q": "¿En qué civilización surgieron los Juegos Olímpicos antiguos?", "a": ["Grecia", "Egipto", "China"], "right": "Grecia", "fact": "Los juegos se celebraban en la antigua Grecia."},
	{"q": "¿Qué invento permitió producir muchos libros?", "a": ["La imprenta", "La brújula", "El telescopio"], "right": "La imprenta", "fact": "La imprenta ayudó a difundir libros e ideas."},
	{"q": "¿Qué ciudad fue el centro del Imperio romano?", "a": ["Roma", "Atenas", "Alejandría"], "right": "Roma", "fact": "Desde Roma se gobernó un gran imperio alrededor del Mediterráneo."},
	{"q": "¿Qué periodo impulsó el arte y la ciencia en Europa?", "a": ["Renacimiento", "Prehistoria", "Edad de Piedra"], "right": "Renacimiento", "fact": "El Renacimiento destacó por nuevas ideas artísticas y científicas."},
	{"q": "¿Qué transformó la producción durante la Revolución Industrial?", "a": ["Las máquinas y fábricas", "La escritura en piedra", "Los barcos de vela"], "right": "Las máquinas y fábricas", "fact": "Las máquinas cambiaron cómo se fabricaban muchos productos."},
	{"q": "¿Qué usamos para ordenar acontecimientos históricos?", "a": ["Una línea de tiempo", "Una receta", "Un mapa del clima"], "right": "Una línea de tiempo", "fact": "La línea de tiempo muestra el orden en que ocurrieron los hechos."},
]
const ASTRONOMY_QUIZ := [
	{"q": "¿En qué planeta vivimos?", "a": ["La Tierra", "Marte", "Saturno"], "right": "La Tierra", "fact": "La Tierra es nuestro hogar y tiene agua líquida en su superficie."},
	{"q": "¿Qué es el Sol?", "a": ["Una estrella", "Un planeta", "Un cometa"], "right": "Una estrella", "fact": "El Sol produce luz y calor para todo el sistema solar."},
	{"q": "¿Cuál es el satélite natural de la Tierra?", "a": ["La Luna", "Venus", "Júpiter"], "right": "La Luna", "fact": "La Luna gira alrededor de nuestro planeta."},
	{"q": "¿Cuál es el planeta más grande del sistema solar?", "a": ["Júpiter", "Mercurio", "Marte"], "right": "Júpiter", "fact": "Júpiter es el planeta más grande de nuestro sistema solar."},
	{"q": "¿Qué planeta es famoso por sus anillos?", "a": ["Saturno", "La Tierra", "Venus"], "right": "Saturno", "fact": "Sus anillos están formados principalmente por hielo y roca."},
	{"q": "¿Por qué Marte parece rojo?", "a": ["Por el óxido de hierro", "Por sus océanos", "Por sus nubes"], "right": "Por el óxido de hierro", "fact": "El polvo de su superficie contiene óxido de hierro."},
	{"q": "¿Cómo se llama nuestra galaxia?", "a": ["Vía Láctea", "Andrómeda", "Orión"], "right": "Vía Láctea", "fact": "El sistema solar forma parte de la Vía Láctea."},
	{"q": "¿Qué puede formar la cola de un cometa al acercarse al Sol?", "a": ["Hielo y polvo liberados", "Luz de una estrella", "Rocas de Saturno"], "right": "Hielo y polvo liberados", "fact": "El calor solar libera gas y polvo que forman la cola del cometa."},
]
const ZOOLOGY_QUIZ := [
	{"q": "¿Qué característica tienen los insectos?", "a": ["Seis patas", "Plumas", "Ocho brazos"], "right": "Seis patas", "fact": "El cuerpo de los insectos se divide en cabeza, tórax y abdomen."},
	{"q": "¿Qué grupo de animales alimenta a sus crías con leche?", "a": ["Mamíferos", "Reptiles", "Peces"], "right": "Mamíferos", "fact": "Las madres mamíferas producen leche para alimentar a sus crías."},
	{"q": "¿Qué cubre el cuerpo de las aves?", "a": ["Plumas", "Escamas duras", "Pelo"], "right": "Plumas", "fact": "Las plumas ayudan a las aves a volar, conservar calor y protegerse."},
	{"q": "¿Qué es un hábitat?", "a": ["El lugar donde vive un animal", "El sonido de un animal", "Una clase de alimento"], "right": "El lugar donde vive un animal", "fact": "En su hábitat, un animal encuentra recursos necesarios para vivir."},
	{"q": "¿Cuál de estos animales es un anfibio?", "a": ["La rana", "La jirafa", "El águila"], "right": "La rana", "fact": "Las ranas son anfibios y muchas viven parte de su vida en el agua."},
	{"q": "¿Cuál es el único mamífero que puede volar de forma sostenida?", "a": ["El murciélago", "La ardilla", "El pingüino"], "right": "El murciélago", "fact": "Los murciélagos vuelan y muchos se orientan mediante ecolocalización."},
	{"q": "¿Cuántos brazos tiene un pulpo?", "a": ["Ocho", "Seis", "Diez"], "right": "Ocho", "fact": "Los pulpos también tienen tres corazones."},
	{"q": "¿Para qué sirve el camuflaje?", "a": ["Para confundirse con el entorno", "Para respirar bajo el agua", "Para producir alimento"], "right": "Para confundirse con el entorno", "fact": "El camuflaje puede ayudar a ocultarse de depredadores o acercarse a una presa."},
]
const BIOLOGY_QUIZ := [
	{"q": "¿Cuál es la unidad más pequeña de los seres vivos?", "a": ["La célula", "El ecosistema", "El órgano"], "right": "La célula", "fact": "Todos los seres vivos están formados por una o más células."},
	{"q": "¿Qué molécula guarda instrucciones de los seres vivos?", "a": ["ADN", "Agua", "Oxígeno"], "right": "ADN", "fact": "El ADN contiene información hereditaria."},
	{"q": "¿Qué necesitan las plantas para realizar la fotosíntesis?", "a": ["Luz, agua y dióxido de carbono", "Arena y sal", "Solo oscuridad"], "right": "Luz, agua y dióxido de carbono", "fact": "Con esos elementos, las plantas producen azúcares y liberan oxígeno."},
	{"q": "¿Qué incluye un ecosistema?", "a": ["Seres vivos y su ambiente", "Solo animales", "Solo el clima"], "right": "Seres vivos y su ambiente", "fact": "Los organismos interactúan entre sí y con el ambiente donde viven."},
	{"q": "¿Qué organismo suele ser productor en una cadena alimentaria?", "a": ["Una planta", "Un león", "Un hongo descomponedor"], "right": "Una planta", "fact": "Las plantas fabrican su propio alimento usando energía de la luz."},
	{"q": "¿Qué hacen los descomponedores?", "a": ["Descomponen restos y devuelven nutrientes", "Producen luz solar", "Detienen el crecimiento de todas las plantas"], "right": "Descomponen restos y devuelven nutrientes", "fact": "Hongos y bacterias ayudan a reciclar nutrientes en los ecosistemas."},
	{"q": "¿Qué parte de la planta absorbe agua del suelo?", "a": ["La raíz", "La flor", "El fruto"], "right": "La raíz", "fact": "Las raíces también ayudan a sujetar la planta al suelo."},
	{"q": "¿Qué aporta la polinización a muchas plantas?", "a": ["Ayuda a formar semillas", "Cambia sus raíces por hojas", "Evita que reciban luz"], "right": "Ayuda a formar semillas", "fact": "El polen puede ser transportado por insectos, viento y otros agentes."},
]
const PAIRS := [
	{"term": "Cerebro", "meaning": "Coordina pensamientos, sentidos y movimientos."},
	{"term": "Corazón", "meaning": "Impulsa la sangre por el cuerpo."},
	{"term": "Pulmones", "meaning": "Ayudan a tomar oxígeno al respirar."},
	{"term": "Estómago", "meaning": "Ayuda a descomponer los alimentos."},
	{"term": "Huesos", "meaning": "Sostienen el cuerpo y protegen órganos."},
]
const COLORS := [Color("#078577"), Color("#2878b8"), Color("#8547b5"), Color("#cf6415")]

var activity_type := "questions"
var title_label: Label
var content: VBoxContainer
var question_index := 0
var question_score := 0
var question_locked := false
var selected_term := ""
var matched: Dictionary = {}
var term_buttons: Dictionary = {}
var meaning_buttons: Dictionary = {}
var status_label: Label
var continue_button: Button
var choices: HFlowContainer
var topic_choices: VBoxContainer
var astronomy_menu_button: Button
var astronomy_dialog_layer: Control
var astronomy_active_quiz: Array = []
var astronomy_quiz_mode := "clásico"
var astronomy_voice_enabled := true
var search_input: LineEdit
var curiosity_title: Label
var curiosity_text: Label
var activity_subject := "Anatomía"
var topic_question_index := 0
var topic_question_score := 0
var topic_question_locked := false
var zoology_cards: Array[Dictionary] = []
var anatomy_cards: Array[Dictionary] = []
var astronomy_cards: Array[Dictionary] = []
var history_cards: Array[Dictionary] = []
var biology_cards: Array[Dictionary] = []
var speak_search_result := false

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	if activity_subject == "Zoología":
		_load_zoology_content()
	elif activity_subject == "Anatomía":
		_load_anatomy_content()
	elif activity_subject == "Astronomía":
		_load_astronomy_content()
	elif activity_subject == "Historia Universal":
		_load_history_content()
	elif activity_subject == "Biología":
		_load_biology_content()
	if activity_type == "questions":
		if activity_subject != "Anatomía":
			_build_topic_questions_screen()
		else:
			_build_questions_screen()
		return
	if activity_subject == "Astronomía":
		_show_astronomy_game_lobby()
		return
	_build_games_screen()
	if activity_subject != "Anatomía":
		_show_topic_game()
	else:
		_show_game()

func _build_games_screen() -> void:
	var background := TextureRect.new()
	var background_path: String = GAME_BACKGROUNDS.get(activity_subject, "")
	if not background_path.is_empty() and ResourceLoader.exists(background_path):
		background.texture = load(background_path)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	# The supplied artwork already contains a library button. This transparent
	# hotspot makes that illustrated control work without covering the design.
	var back_hotspot := Button.new()
	back_hotspot.tooltip_text = "Volver a la biblioteca"
	back_hotspot.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	back_hotspot.focus_mode = Control.FOCUS_ALL
	back_hotspot.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	back_hotspot.add_theme_stylebox_override("pressed", StyleBoxEmpty.new())
	var hover_style := StyleBoxFlat.new()
	hover_style.bg_color = Color(1, 1, 1, 0.08)
	hover_style.set_corner_radius_all(18)
	back_hotspot.add_theme_stylebox_override("hover", hover_style)
	back_hotspot.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	back_hotspot.pressed.connect(back_requested)
	_place(back_hotspot, 0.025, 0.035, 0.265, 0.145)
	add_child(back_hotspot)

	var game_panel := PanelContainer.new()
	_place(game_panel, 0.025, 0.17, 0.465, 0.97)
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.025, 0.055, 0.075, 0.91)
	panel_style.border_color = Color("#d9b66f")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(20)
	panel_style.set_content_margin_all(16)
	panel_style.shadow_color = Color(0, 0, 0, 0.45)
	panel_style.shadow_size = 10
	panel_style.shadow_offset = Vector2(0, 4)
	game_panel.add_theme_stylebox_override("panel", panel_style)
	add_child(game_panel)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 8)
	game_panel.add_child(layout)
	title_label = UI.text("RETO DE " + activity_subject.to_upper(), 21, Color("#ffe5a1"))
	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	layout.add_child(title_label)
	content = VBoxContainer.new()
	content.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 10)
	layout.add_child(content)
	if activity_subject == "Astronomía":
		astronomy_menu_button = UI.button("← Menú del test", Color("#56647b"), 17)
		astronomy_menu_button.pressed.connect(_show_astronomy_game_lobby)
		layout.add_child(astronomy_menu_button)

func _clear_game_screen() -> void:
	_clear_astronomy_dialog()
	for child in get_children():
		remove_child(child)
		child.queue_free()
	content = null
	title_label = null
	astronomy_menu_button = null

func _show_astronomy_game_lobby() -> void:
	_clear_game_screen()
	_build_games_screen()
	title_label.text = "JUEGOS DE ASTRONOMÍA"
	astronomy_menu_button.hide()
	var page := _clear_content()
	var cover := TextureButton.new()
	cover.texture_normal = load(ASTRONOMY_GAME_COVER)
	cover.ignore_texture_size = true
	cover.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	cover.custom_minimum_size = Vector2(0, 445)
	cover.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cover.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cover.tooltip_text = "Abrir el Test de inteligencia de Astronomía"
	cover.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	cover.focus_mode = Control.FOCUS_ALL
	cover.mouse_entered.connect(func(): cover.modulate = Color(1.12, 1.12, 1.12))
	cover.mouse_exited.connect(func(): cover.modulate = Color.WHITE)
	cover.pressed.connect(_show_astronomy_title_screen)
	page.add_child(cover)
	var hint := UI.text("Pulsa la portada para abrir el test", 17, Color("#fff0c5"))
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	page.add_child(hint)
	cover.grab_focus()

func _show_astronomy_title_screen() -> void:
	_clear_game_screen()
	var background := TextureRect.new()
	background.texture = load(ASTRONOMY_GAME_MENU)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)
	_add_art_button("Jugar", 0.405, 0.685, 0.595, 0.762, _start_classic_astronomy_quiz)
	_add_art_button("Modos de juego", 0.405, 0.761, 0.595, 0.825, _show_astronomy_modes)
	_add_art_button("Opciones", 0.335, 0.835, 0.505, 0.905, _show_astronomy_options)
	_add_art_button("Salir", 0.505, 0.835, 0.665, 0.905, _show_astronomy_game_lobby)

func _add_art_button(_label: String, left: float, top: float, right: float, bottom: float, action: Callable) -> Button:
	var button := Button.new()
	button.text = ""
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.focus_mode = Control.FOCUS_ALL
	button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	button.add_theme_stylebox_override("hover", _rounded_style(Color(0.35, 0.72, 0.95, 0.12), 14, Color(0.78, 0.88, 1.0, 0.32), 2))
	button.add_theme_stylebox_override("pressed", _rounded_style(Color(0.35, 0.72, 0.95, 0.22), 14, Color("#ffe5a1"), 2))
	_place(button, left, top, right, bottom)
	button.pressed.connect(action)
	add_child(button)
	return button

func _show_astronomy_modes() -> void:
	var panel := _open_astronomy_dialog("MODOS DE JUEGO", "Elige cómo quieres explorar el universo.")
	var stack := _dialog_stack(panel)
	var classic := UI.button("Reto clásico · 8 preguntas", Color("#078577"), 19)
	classic.pressed.connect(_start_astronomy_classic_mode)
	stack.add_child(classic)
	var quick := UI.button("Reto relámpago · 5 preguntas", Color("#2878b8"), 19)
	quick.pressed.connect(_start_astronomy_quick_mode)
	stack.add_child(quick)
	var back := UI.button("Volver al menú", Color("#56647b"), 17)
	back.pressed.connect(_clear_astronomy_dialog)
	stack.add_child(back)

func _show_astronomy_options() -> void:
	var panel := _open_astronomy_dialog("OPCIONES", "Personaliza la ayuda durante el test.")
	var stack := _dialog_stack(panel)
	var voice := UI.button("Voz de apoyo: " + ("activada" if astronomy_voice_enabled else "desactivada"), Color("#2878b8"), 19)
	voice.pressed.connect(func():
		astronomy_voice_enabled = not astronomy_voice_enabled
		_show_astronomy_options()
	)
	stack.add_child(voice)
	var repeat := UI.button("Escuchar una indicación", Color("#8547b5"), 18)
	repeat.pressed.connect(_speak_astronomy_instruction)
	stack.add_child(repeat)
	var back := UI.button("Volver al menú", Color("#56647b"), 17)
	back.pressed.connect(_clear_astronomy_dialog)
	stack.add_child(back)

func _open_astronomy_dialog(heading: String, description: String) -> PanelContainer:
	_clear_astronomy_dialog()
	var layer := Control.new()
	layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(layer)
	astronomy_dialog_layer = layer
	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.005, 0.015, 0.04, 0.72)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	layer.add_child(shade)
	var panel := PanelContainer.new()
	_place(panel, 0.25, 0.24, 0.75, 0.76)
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.025, 0.07, 0.12, 0.98)
	style.border_color = Color("#d9b66f")
	style.set_border_width_all(3)
	style.set_corner_radius_all(24)
	style.set_content_margin_all(22)
	style.shadow_color = Color(0, 0, 0, 0.55)
	style.shadow_size = 12
	style.shadow_offset = Vector2(0, 5)
	panel.add_theme_stylebox_override("panel", style)
	layer.add_child(panel)
	var stack := VBoxContainer.new()
	stack.add_theme_constant_override("separation", 12)
	panel.add_child(stack)
	var title := UI.text(heading, 26, Color("#ffe5a1"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stack.add_child(title)
	var detail := UI.text(description, 18, Color.WHITE)
	detail.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stack.add_child(detail)
	return panel

func _dialog_stack(panel: PanelContainer) -> VBoxContainer:
	return panel.get_child(0) as VBoxContainer

func _clear_astronomy_dialog() -> void:
	if is_instance_valid(astronomy_dialog_layer):
		astronomy_dialog_layer.queue_free()
	astronomy_dialog_layer = null

func _start_classic_astronomy_quiz() -> void:
	_start_astronomy_quiz("clásico")

func _start_astronomy_classic_mode() -> void:
	_start_astronomy_quiz("clásico")

func _start_astronomy_quick_mode() -> void:
	_start_astronomy_quiz("relámpago")

func _start_astronomy_quiz(mode: String) -> void:
	astronomy_quiz_mode = mode
	astronomy_active_quiz = ASTRONOMY_QUIZ.duplicate(true)
	if mode == "relámpago":
		astronomy_active_quiz.shuffle()
		astronomy_active_quiz.resize(5)
	_clear_game_screen()
	_build_games_screen()
	title_label.text = "RETO " + mode.to_upper() + " · ASTRONOMÍA"
	topic_question_index = 0
	topic_question_score = 0
	_show_topic_game()
	if is_instance_valid(astronomy_menu_button):
		astronomy_menu_button.show()

func _speak_astronomy_instruction() -> void:
	if astronomy_voice_enabled:
		Narration.speak("astronomy_test_instruction", "Lee cada pregunta, elige una respuesta y aprende un dato nuevo del universo.")

func _build_topic_questions_screen() -> void:
	if activity_subject == "Historia Universal":
		_build_history_questions_screen()
		return
	if activity_subject == "Zoología":
		_build_visual_curiosity_screen(ZOOLOGY_QUESTIONS_BACKGROUND)
		return
	if activity_subject == "Biología":
		_build_visual_curiosity_screen(BIOLOGY_QUESTIONS_BACKGROUND)
		return
	if activity_subject == "Astronomía":
		_build_visual_curiosity_screen(ASTRONOMY_QUESTIONS_BACKGROUND)
		return
	_build_explorer_questions_screen()

func _build_history_questions_screen() -> void:
	var background := TextureRect.new()
	background.texture = HISTORY_QUESTIONS_BACKGROUND
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)
	var back := Button.new()
	# El texto de regreso ya está dibujado en la imagen; el botón transparente
	# conserva un área pulsable sin duplicarlo.
	back.text = ""
	back.tooltip_text = "Volver a biblioteca"
	back.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	back.add_theme_stylebox_override("hover", _rounded_style(Color(0.50, 0.36, 0.18, 0.10), 18))
	back.add_theme_stylebox_override("pressed", _rounded_style(Color(0.50, 0.36, 0.18, 0.18), 18))
	back.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	back.pressed.connect(back_requested)
	_place(back, 0.026, 0.045, 0.163, 0.18)
	add_child(back)
	search_input = LineEdit.new()
	search_input.placeholder_text = "Escribe una curiosidad de " + activity_subject.to_lower() + "…"
	search_input.add_theme_font_size_override("font_size", 21)
	search_input.add_theme_color_override("font_color", Color("#fff0d4"))
	search_input.add_theme_color_override("font_placeholder_color", Color("#d2c3a9"))
	search_input.add_theme_stylebox_override("normal", _rounded_style(Color("#211e1b", 0.96), 23, Color("#8d806d"), 1))
	search_input.add_theme_stylebox_override("focus", _rounded_style(Color("#211e1b", 0.98), 23, Color("#edcf8e"), 2))
	search_input.text_submitted.connect(_search_subject)
	_place(search_input, 0.488, 0.077, 0.779, 0.177)
	add_child(search_input)
	var search_button := Button.new()
	search_button.tooltip_text = "Buscar curiosidad de " + activity_subject.to_lower()
	search_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	search_button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	var hover_style := _rounded_style(Color(0.84, 0.75, 0.56, 0.18), 30, Color("#e9d8b1"), 1)
	search_button.add_theme_stylebox_override("hover", hover_style)
	search_button.add_theme_stylebox_override("pressed", _rounded_style(Color(0.84, 0.75, 0.56, 0.28), 30, Color("#e9d8b1"), 1))
	search_button.pressed.connect(func(): _search_subject(search_input.text))
	_place(search_button, 0.222, 0.072, 0.282, 0.19)
	add_child(search_button)
	var fact_panel := PanelContainer.new()
	fact_panel.add_theme_stylebox_override("panel", _rounded_style(Color("#ead5a9"), 12, Color("#765331"), 2))
	_place(fact_panel, 0.285, 0.205, 0.735, 0.49)
	add_child(fact_panel)
	var fact_margin := MarginContainer.new()
	for side in ["top", "bottom", "left", "right"]:
		fact_margin.add_theme_constant_override("margin_" + side, 14)
	fact_panel.add_child(fact_margin)
	var fact_layout := VBoxContainer.new()
	fact_layout.add_theme_constant_override("separation", 5)
	fact_margin.add_child(fact_layout)
	curiosity_title = UI.text("¿SABÍAS QUE...?", 19, Color("#402b18"))
	fact_layout.add_child(curiosity_title)
	var fact_scroll := ScrollContainer.new()
	fact_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	fact_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	fact_layout.add_child(fact_scroll)
	curiosity_text = UI.text("", 15, Color("#3b2b1d"))
	curiosity_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fact_scroll.add_child(curiosity_text)
	var terms: Array = _terms_for_topic()
	if activity_subject == "Historia Universal" and not history_cards.is_empty():
		_show_term(history_cards[0])
	else:
		_show_term(terms.back())
	search_input.grab_focus()

func _build_visual_curiosity_screen(background_texture: Texture2D) -> void:
	var background := TextureRect.new()
	background.texture = background_texture
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var back := Button.new()
	# El botón del libro ya viene dibujado en el fondo. Este área transparente
	# solo le agrega interacción para evitar que el texto se vea duplicado.
	back.text = ""
	back.tooltip_text = "Volver a biblioteca"
	back.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	back.add_theme_stylebox_override("hover", _rounded_style(Color(0.18, 0.35, 0.50, 0.12), 18))
	back.add_theme_stylebox_override("pressed", _rounded_style(Color(0.18, 0.35, 0.50, 0.2), 18))
	back.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	back.pressed.connect(back_requested)
	_place(back, 0.035, 0.06, 0.228, 0.145)
	add_child(back)

	search_input = LineEdit.new()
	if activity_subject == "Zoología":
		search_input.placeholder_text = "Escribe aquí tu duda o palabra (ej. león, jirafa, insecto)…"
	elif activity_subject == "Astronomía":
		search_input.placeholder_text = "Escribe aquí tu duda o palabra (ej. planeta, estrella, galaxia)…"
	elif activity_subject == "Biología":
		search_input.placeholder_text = "Escribe aquí tu duda o palabra (ej. célula, ADN, ecosistema)…"
	else:
		search_input.placeholder_text = "Escribe aquí tu duda o palabra (ej. célula, ADN, ecosistema)…"
	search_input.add_theme_font_size_override("font_size", 18)
	search_input.add_theme_color_override("font_color", Color("#292929"))
	search_input.add_theme_color_override("font_placeholder_color", Color("#6a6863"))
	search_input.add_theme_stylebox_override("normal", _rounded_style(Color("#fffefa"), 18))
	search_input.add_theme_stylebox_override("focus", _rounded_style(Color("#ffffff"), 18, Color("#d1a33c"), 2))
	search_input.text_submitted.connect(_search_subject)
	_place(search_input, 0.27, 0.073, 0.704, 0.141)
	add_child(search_input)

	var search_button := Button.new()
	search_button.tooltip_text = "Buscar curiosidad de " + activity_subject.to_lower()
	search_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	search_button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	search_button.add_theme_stylebox_override("hover", _rounded_style(Color(0.55, 0.55, 0.55, 0.14), 20))
	search_button.add_theme_stylebox_override("pressed", _rounded_style(Color(0.55, 0.55, 0.55, 0.24), 20))
	search_button.pressed.connect(func(): _search_subject(search_input.text))
	_place(search_button, 0.704, 0.065, 0.751, 0.148)
	add_child(search_button)

	var fact_panel := PanelContainer.new()
	fact_panel.add_theme_stylebox_override("panel", _rounded_style(Color("#fffdf7"), 15, Color("#e3ddd1", 0.85), 1))
	var fact_bottom := 0.43 if activity_subject in ["Zoología", "Biología"] else (0.40 if activity_subject == "Astronomía" else 0.345)
	var fact_right := 0.70 if activity_subject in ["Zoología", "Biología"] else (0.687 if activity_subject == "Astronomía" else 0.611)
	_place(fact_panel, 0.313, 0.16, fact_right, fact_bottom)
	add_child(fact_panel)
	var fact_margin := MarginContainer.new()
	for side in ["top", "bottom", "left", "right"]:
		fact_margin.add_theme_constant_override("margin_" + side, 10)
	fact_panel.add_child(fact_margin)
	var fact_layout := VBoxContainer.new()
	fact_layout.add_theme_constant_override("separation", 3)
	fact_margin.add_child(fact_layout)
	curiosity_title = UI.text("¿SABÍAS QUE...?", 18 if activity_subject in ["Zoología", "Astronomía", "Biología"] else 19, Color("#171717"))
	fact_layout.add_child(curiosity_title)
	curiosity_text = UI.text("", 13 if activity_subject == "Astronomía" else (14 if activity_subject in ["Zoología", "Biología"] else 15), Color("#292929"))
	var fact_scroll := ScrollContainer.new()
	fact_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	fact_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	fact_layout.add_child(fact_scroll)
	curiosity_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fact_scroll.add_child(curiosity_text)
	var terms := _terms_for_topic()
	if activity_subject == "Zoología" and not zoology_cards.is_empty():
		_show_term(zoology_cards[0])
	elif activity_subject == "Zoología":
		curiosity_title.text = "No pude cargar la enciclopedia"
		curiosity_text.text = "Revisa el archivo de contenidos de zoología y vuelve a abrir esta sección."
	else:
		_show_term(terms[0])
	search_input.grab_focus()

func _build_explorer_questions_screen() -> void:
	add_child(Backdrop.new())
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side in ["top", "bottom", "left", "right"]:
		margin.add_theme_constant_override("margin_" + side, 28)
	add_child(margin)
	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 18)
	margin.add_child(layout)
	var header := HBoxContainer.new()
	layout.add_child(header)
	var back := UI.button("← Biblioteca", Color("#087d80"), 19)
	back.pressed.connect(back_requested)
	header.add_child(back)
	var heading := UI.text("Curiosidades de " + activity_subject, 28, Color.WHITE)
	heading.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	header.add_child(heading)
	var search_panel := PanelContainer.new()
	search_panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	search_panel.custom_minimum_size = Vector2(700, 62)
	search_panel.add_theme_stylebox_override("panel", _rounded_style(Color("#fffaf0"), 28, Color("#d5cbbb"), 1))
	layout.add_child(search_panel)
	var search_row := HBoxContainer.new()
	search_panel.add_child(search_row)
	search_input = LineEdit.new()
	search_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if activity_subject == "Zoología":
		search_input.placeholder_text = "Busca animales, hábitats, grupos o adaptaciones…"
	elif activity_subject == "Biología":
		search_input.placeholder_text = "Busca células, plantas, ADN o ecosistemas…"
	else:
		search_input.placeholder_text = "Busca el Sol, la Luna, Marte o las estrellas…"
	search_input.add_theme_font_size_override("font_size", 20)
	search_input.add_theme_color_override("font_color", Color("#292929"))
	search_input.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	search_input.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	search_input.text_submitted.connect(_search_subject)
	search_row.add_child(search_input)
	var search_button := UI.button("⌕ Buscar", Color("#2878b8"), 19)
	search_button.pressed.connect(func(): _search_subject(search_input.text))
	search_row.add_child(search_button)
	var fact_panel := PanelContainer.new()
	fact_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fact_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	fact_panel.add_theme_stylebox_override("panel", UI.style(Color("#fff9e9"), Color("#d7ad52"), 24, 24))
	layout.add_child(fact_panel)
	var fact_layout := VBoxContainer.new()
	fact_layout.add_theme_constant_override("separation", 12)
	fact_panel.add_child(fact_layout)
	curiosity_title = UI.text("¿Sabías que...?", 27, Color("#6e411d"))
	fact_layout.add_child(curiosity_title)
	curiosity_text = UI.text("", 23, Color("#292929"))
	fact_layout.add_child(curiosity_text)
	var initial_terms: Array = _terms_for_topic()
	if activity_subject == "Astronomía" and not astronomy_cards.is_empty():
		_show_term(astronomy_cards[0])
	elif activity_subject in ["Zoología", "Biología"]:
		_show_term(initial_terms[0])
	else:
		_show_term(initial_terms[5])
	search_input.grab_focus()

func _build_questions_screen() -> void:
	var background := TextureRect.new()
	background.texture = QUESTIONS_BACKGROUND
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var back := Button.new()
	back.text = "📚  ← VOLVER A\n       BIBLIOTECA"
	back.add_theme_font_size_override("font_size", 17)
	back.add_theme_color_override("font_color", Color.WHITE)
	back.add_theme_stylebox_override("normal", _rounded_style(Color("#7095b5"), 24, Color("#d7e3ee"), 2))
	back.add_theme_stylebox_override("hover", _rounded_style(Color("#547d9e"), 24, Color.WHITE, 2))
	back.add_theme_stylebox_override("pressed", _rounded_style(Color("#3e6587"), 24, Color.WHITE, 2))
	back.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	back.pressed.connect(back_requested)
	_place(back, 0.035, 0.06, 0.228, 0.145)
	add_child(back)

	var search_panel := PanelContainer.new()
	search_panel.add_theme_stylebox_override("panel", _rounded_style(Color("#fffaf0"), 28, Color("#ddd5c8"), 1))
	_place(search_panel, 0.253, 0.06, 0.747, 0.145)
	add_child(search_panel)
	var search_row := HBoxContainer.new()
	search_row.add_theme_constant_override("separation", 8)
	search_panel.add_child(search_row)
	search_input = LineEdit.new()
	search_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	search_input.placeholder_text = "Escribe aquí tu duda o palabra (ej. corazón, fémur, cerebro)…"
	search_input.add_theme_font_size_override("font_size", 19)
	search_input.add_theme_color_override("font_color", Color("#292929"))
	search_input.add_theme_color_override("font_placeholder_color", Color("#77736d"))
	search_input.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	search_input.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	search_input.text_submitted.connect(_search_subject)
	search_row.add_child(search_input)
	var search_button := Button.new()
	search_button.text = "⌕"
	search_button.custom_minimum_size.x = 48
	search_button.add_theme_font_size_override("font_size", 34)
	search_button.add_theme_color_override("font_color", Color("#67645e"))
	search_button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	search_button.add_theme_stylebox_override("hover", _rounded_style(Color("#eee7da"), 18))
	search_button.add_theme_stylebox_override("pressed", _rounded_style(Color("#ddd5c8"), 18))
	search_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	search_button.pressed.connect(func(): _search_subject(search_input.text))
	search_row.add_child(search_button)

	var fact_panel := PanelContainer.new()
	fact_panel.add_theme_stylebox_override("panel", _rounded_style(Color("#fffefa"), 22, Color("#ded8ce", 0.8), 1))
	_place(fact_panel, 0.314, 0.155, 0.70, 0.455)
	add_child(fact_panel)
	var fact_margin := MarginContainer.new()
	for side in ["top", "bottom", "left", "right"]:
		fact_margin.add_theme_constant_override("margin_" + side, 16)
	fact_panel.add_child(fact_margin)
	var fact_layout := VBoxContainer.new()
	fact_layout.add_theme_constant_override("separation", 4)
	fact_margin.add_child(fact_layout)
	curiosity_title = UI.text("¿Sabías que...?", 20, Color("#171717"))
	fact_layout.add_child(curiosity_title)
	var fact_scroll := ScrollContainer.new()
	fact_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	fact_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	fact_layout.add_child(fact_scroll)
	curiosity_text = UI.text("", 16, Color("#292929"))
	curiosity_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	curiosity_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fact_scroll.add_child(curiosity_text)
	if not anatomy_cards.is_empty():
		var initial_card: Dictionary = anatomy_cards[0]
		for card in anatomy_cards:
			if _normalize(String(card.get("term", ""))) == "estribo":
				initial_card = card
				break
		_show_term(initial_card)
	else:
		_show_term(ANATOMY_TERMS[3])
	search_input.grab_focus()

func _place(control: Control, left: float, top: float, right: float, bottom: float) -> void:
	control.anchor_left = left
	control.anchor_top = top
	control.anchor_right = right
	control.anchor_bottom = bottom
	control.offset_left = 0
	control.offset_top = 0
	control.offset_right = 0
	control.offset_bottom = 0

func _rounded_style(color: Color, radius: int, border: Color = Color.TRANSPARENT, border_width: int = 0) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.border_color = border
	style.set_border_width_all(border_width)
	style.set_corner_radius_all(radius)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 5
	style.content_margin_bottom = 5
	return style

func _search_subject(query: String) -> void:
	speak_search_result = true
	if activity_subject == "Historia Universal" and not history_cards.is_empty():
		_search_history(query)
		return
	if activity_subject == "Zoología":
		_search_zoology(query)
		return
	if activity_subject == "Anatomía" and not anatomy_cards.is_empty():
		_search_anatomy(query)
		return
	if activity_subject == "Astronomía" and not astronomy_cards.is_empty():
		_search_astronomy(query)
		return
	if activity_subject == "Biología" and not biology_cards.is_empty():
		_search_biology(query)
		return
	var cleaned := _normalize(query)
	for phrase in ["que significa la palabra ", "que significa ", "que es ", "que son ", "donde se encuentra ", "donde esta "]:
		cleaned = cleaned.replace(phrase, "")
	for article in ["la palabra ", "el ", "la ", "los ", "las ", "un ", "una "]:
		cleaned = cleaned.replace(article, "")
	cleaned = cleaned.strip_edges()
	if cleaned.is_empty():
		curiosity_title.text = "Escribe una palabra o pregunta"
		curiosity_text.text = "Prueba con una palabra o pregunta sobre " + activity_subject.to_lower() + "."
		return
	var terms: Array = _terms_for_topic()
	for item in terms:
		var term := _normalize(String(item["term"]))
		if cleaned == term or term.contains(cleaned) or cleaned.contains(term):
			_show_term(item)
			return
	curiosity_title.text = "No encontré esa palabra"
	if activity_subject == "Historia Universal":
		curiosity_text.text = "Intenta buscar prehistoria, Mesopotamia, Egipto, Roma, Grecia, imprenta o Imperio mongol."
	elif activity_subject == "Zoología":
		curiosity_text.text = "Intenta buscar mamífero, ave, insecto, hábitat, jirafa, murciélago o pulpo."
	elif activity_subject == "Biología":
		curiosity_text.text = "Intenta buscar célula, ADN, fotosíntesis, ecosistema, biodiversidad o polinización."
	elif activity_subject == "Astronomía":
		curiosity_text.text = "Intenta buscar Sol, Luna, Tierra, Marte, Júpiter, Saturno o Vía Láctea."
	else:
		curiosity_text.text = "Intenta buscar corazón, cerebro, fémur, pulmones o esqueleto."

func _load_zoology_content() -> void:
	zoology_cards.clear()
	if not FileAccess.file_exists(ZOOLOGY_CONTENT_PATH):
		push_warning("No se encontró la enciclopedia de zoología: " + ZOOLOGY_CONTENT_PATH)
		return
	var file := FileAccess.open(ZOOLOGY_CONTENT_PATH, FileAccess.READ)
	if file == null:
		push_warning("No se pudo abrir la enciclopedia de zoología.")
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not (parsed is Dictionary) or not (parsed.get("fichas", []) is Array):
		push_warning("El archivo de zoología no contiene una lista válida de fichas.")
		return
	for raw_card in parsed["fichas"]:
		if not (raw_card is Dictionary):
			continue
		var card: Dictionary = raw_card
		if not card.has("titulo") or not card.has("respuesta"):
			continue
		var questions: Array = card.get("preguntas", []) if card.get("preguntas", []) is Array else []
		zoology_cards.append({
			"term": String(card.get("titulo", "Tema de zoología")),
			"category": String(card.get("tema", "Zoología")),
			"definition": String(card.get("respuesta", "")),
			"answer": String(card.get("respuesta", "")),
			"detail": String(card.get("detalle", "")),
			"aliases": card.get("alias", []) if card.get("alias", []) is Array else [],
			"questions": questions,
			"question": String(questions[0]) if not questions.is_empty() else "",
			"pdf_page": int(card.get("pagina_pdf", 0)),
			"book_page": int(card.get("pagina_libro", 0))
		})
	if zoology_cards.is_empty():
		push_warning("La enciclopedia de zoología no tiene fichas utilizables.")

func _load_anatomy_content() -> void:
	anatomy_cards.clear()
	if not FileAccess.file_exists(ANATOMY_CONTENT_PATH):
		push_warning("No se encontró la enciclopedia de anatomía: " + ANATOMY_CONTENT_PATH)
		return
	var file := FileAccess.open(ANATOMY_CONTENT_PATH, FileAccess.READ)
	if file == null:
		push_warning("No se pudo abrir la enciclopedia de anatomía.")
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not (parsed is Dictionary) or not (parsed.get("fichas", []) is Array):
		push_warning("El archivo de anatomía no contiene una lista válida de fichas.")
		return
	for raw_card in parsed["fichas"]:
		if not (raw_card is Dictionary):
			continue
		var card: Dictionary = raw_card
		if not card.has("titulo") or not card.has("respuesta"):
			continue
		var questions: Array = card.get("preguntas", []) if card.get("preguntas", []) is Array else []
		anatomy_cards.append({
			"term": String(card.get("titulo", "Tema de anatomía")),
			"category": String(card.get("tema", "Anatomía")),
			"definition": String(card.get("respuesta", "")),
			"answer": String(card.get("respuesta", "")),
			"detail": String(card.get("detalle", "")),
			"aliases": card.get("alias", []) if card.get("alias", []) is Array else [],
			"questions": questions,
			"question": String(questions[0]) if not questions.is_empty() else "",
			"pdf_page": int(card.get("pagina_pdf", 0)),
			"book_page": int(card.get("pagina_libro", 0))
		})
	if anatomy_cards.is_empty():
		push_warning("La enciclopedia de anatomía no tiene fichas utilizables.")

func _load_astronomy_content() -> void:
	astronomy_cards.clear()
	if not FileAccess.file_exists(ASTRONOMY_CONTENT_PATH):
		push_warning("No se encontró la enciclopedia de astronomía: " + ASTRONOMY_CONTENT_PATH)
		return
	var file := FileAccess.open(ASTRONOMY_CONTENT_PATH, FileAccess.READ)
	if file == null:
		push_warning("No se pudo abrir la enciclopedia de astronomía.")
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not (parsed is Dictionary) or not (parsed.get("fichas", []) is Array):
		push_warning("El archivo de astronomía no contiene una lista válida de fichas.")
		return
	for raw_card in parsed["fichas"]:
		if not (raw_card is Dictionary):
			continue
		var card: Dictionary = raw_card
		if not card.has("titulo") or not card.has("respuesta"):
			continue
		var questions: Array = card.get("preguntas", []) if card.get("preguntas", []) is Array else []
		astronomy_cards.append({
			"term": String(card.get("titulo", "Tema de astronomía")),
			"category": String(card.get("tema", "Astronomía")),
			"definition": String(card.get("respuesta", "")),
			"answer": String(card.get("respuesta", "")),
			"detail": String(card.get("detalle", "")),
			"aliases": card.get("alias", []) if card.get("alias", []) is Array else [],
			"questions": questions,
			"question": String(questions[0]) if not questions.is_empty() else "",
			"pdf_page": int(card.get("pagina_pdf", 0)),
			"book_page": int(card.get("pagina_libro", 0))
		})
	if astronomy_cards.is_empty():
		push_warning("La enciclopedia de astronomía no tiene fichas utilizables.")

func _load_history_content() -> void:
	history_cards.clear()
	if not FileAccess.file_exists(HISTORY_CONTENT_PATH):
		push_warning("No se encontró la enciclopedia de historia: " + HISTORY_CONTENT_PATH)
		return
	var file := FileAccess.open(HISTORY_CONTENT_PATH, FileAccess.READ)
	if file == null:
		push_warning("No se pudo abrir la enciclopedia de historia.")
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not (parsed is Dictionary) or not (parsed.get("fichas", []) is Array):
		push_warning("El archivo de historia no contiene una lista válida de fichas.")
		return
	for raw_card in parsed["fichas"]:
		if not (raw_card is Dictionary):
			continue
		var card: Dictionary = raw_card
		if not card.has("titulo") or not card.has("respuesta"):
			continue
		var questions: Array = card.get("preguntas", []) if card.get("preguntas", []) is Array else []
		history_cards.append({
			"term": String(card.get("titulo", "Tema de historia")),
			"category": String(card.get("tema", "Historia Universal")),
			"date": String(card.get("fecha", "")),
			"region": String(card.get("region", "")),
			"definition": String(card.get("respuesta", "")),
			"answer": String(card.get("respuesta", "")),
			"detail": String(card.get("detalle", "")),
			"aliases": card.get("alias", []) if card.get("alias", []) is Array else [],
			"questions": questions,
			"question": String(questions[0]) if not questions.is_empty() else "",
			"pdf_page": int(card.get("pagina_pdf", 0)),
			"book_page": int(card.get("pagina_libro", 0))
		})
	if history_cards.is_empty():
		push_warning("La enciclopedia de historia no tiene fichas utilizables.")

func _load_biology_content() -> void:
	biology_cards.clear()
	if not FileAccess.file_exists(BIOLOGY_CONTENT_PATH):
		push_warning("No se encontró la enciclopedia de biología: " + BIOLOGY_CONTENT_PATH)
		return
	var file := FileAccess.open(BIOLOGY_CONTENT_PATH, FileAccess.READ)
	if file == null:
		push_warning("No se pudo abrir la enciclopedia de biología.")
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not (parsed is Dictionary) or not (parsed.get("fichas", []) is Array):
		push_warning("El archivo de biología no contiene una lista válida de fichas.")
		return
	for raw_card in parsed["fichas"]:
		if not (raw_card is Dictionary):
			continue
		var card: Dictionary = raw_card
		if not card.has("titulo") or not card.has("respuesta"):
			continue
		var questions: Array = card.get("preguntas", []) if card.get("preguntas", []) is Array else []
		biology_cards.append({
			"term": String(card.get("titulo", "Tema de biología")),
			"category": String(card.get("tema", "Biología")),
			"definition": String(card.get("respuesta", "")),
			"answer": String(card.get("respuesta", "")),
			"detail": String(card.get("detalle", "")),
			"aliases": card.get("alias", []) if card.get("alias", []) is Array else [],
			"questions": questions,
			"question": String(questions[0]) if not questions.is_empty() else "",
			"pdf_page": int(card.get("pagina_pdf", 0)),
			"book_page": int(card.get("pagina_libro", 0))
		})
	if biology_cards.is_empty():
		push_warning("La enciclopedia de biología no tiene fichas utilizables.")

func _search_anatomy(query: String) -> void:
	var cleaned := _normalize(query)
	if cleaned.is_empty():
		curiosity_title.text = "Escribe una pregunta o tema"
		curiosity_text.text = "Prueba con corazón, cerebro, huesos, respiración, digestión o pregunta algo como «¿por qué late mi corazón?»"
		return
	var stop_words := ["que", "es", "son", "un", "una", "el", "la", "los", "las", "de", "del", "al", "y", "o", "a", "en", "por", "para", "con", "se", "como", "cual", "cuales", "donde", "cuando", "porque", "quien", "mi", "mis", "me", "yo", "tengo", "tiene", "tienen", "hace", "hacen", "puede", "pueden", "sirve", "funciona", "funcionan", "quiero", "saber", "aprender", "explica", "cuentame", "sobre", "del", "cuerpo"]
	var query_tokens: Array[String] = []
	for token in cleaned.split(" ", false):
		if token.length() > 1 and token not in stop_words and token not in query_tokens:
			query_tokens.append(token)
	if query_tokens.is_empty():
		query_tokens.append(cleaned)
	var best_card: Dictionary = {}
	var best_score := 0.0
	for card in anatomy_cards:
		var title := _normalize(String(card.get("term", "")))
		var fields: Array[String] = [title]
		for alias in card.get("aliases", []):
			fields.append(_normalize(String(alias)))
		for question in card.get("questions", []):
			fields.append(_normalize(String(question)))
		fields.append(_normalize(String(card.get("category", ""))))
		fields.append(_normalize(String(card.get("answer", ""))))
		fields.append(_normalize(String(card.get("detail", ""))))
		var score := 0.0
		if cleaned == title:
			score += 100.0
		elif title.contains(cleaned) or cleaned.contains(title):
			score += 45.0
		for field_index in range(fields.size()):
			var field := fields[field_index]
			var field_weight := 8.0 if field_index == 0 else (6.0 if field_index <= 1 + card.get("aliases", []).size() else (5.0 if field_index <= 1 + card.get("aliases", []).size() + card.get("questions", []).size() else 1.0))
			if field == cleaned:
				score += 60.0 if field_index <= 1 + card.get("aliases", []).size() + card.get("questions", []).size() else 30.0
			for token in query_tokens:
				if field.split(" ", false).has(token):
					score += field_weight
				elif token.length() >= 5 and _has_near_match(token, field):
					score += 1.5
		if score > best_score:
			best_score = score
			best_card = card
	if best_score >= 2.0 and not best_card.is_empty():
		_show_term(best_card)
		return
	curiosity_title.text = "Vamos a explorar el cuerpo"
	curiosity_text.text = "No encontré ese tema exacto. Prueba con corazón, sangre, cerebro, sentidos, huesos, músculos, respiración, digestión, defensas o células."

func _search_astronomy(query: String) -> void:
	var cleaned := _normalize(query)
	if cleaned.is_empty():
		curiosity_title.text = "Escribe una pregunta o tema"
		curiosity_text.text = "Pregunta, por ejemplo: «¿por qué brilla el Sol?», «¿qué es una galaxia?» o «¿podría existir vida fuera de la Tierra?»"
		return
	var stop_words := ["que", "es", "son", "un", "una", "el", "la", "los", "las", "de", "del", "al", "y", "o", "a", "en", "por", "para", "con", "se", "como", "cual", "cuales", "donde", "cuando", "porque", "quien", "mi", "mis", "me", "tengo", "tiene", "tienen", "hace", "hacen", "puede", "pueden", "sirve", "funciona", "funcionan", "quiero", "saber", "aprender", "explica", "cuentame", "sobre", "del", "hay", "podria", "existe", "existen"]
	var query_tokens: Array[String] = []
	for token in cleaned.split(" ", false):
		if token.length() > 1 and token not in stop_words and token not in query_tokens:
			query_tokens.append(token)
	if query_tokens.is_empty():
		query_tokens.append(cleaned)
	var best_card: Dictionary = {}
	var best_score := 0.0
	for card in astronomy_cards:
		var title := _normalize(String(card.get("term", "")))
		var fields: Array[String] = [title]
		for alias in card.get("aliases", []):
			fields.append(_normalize(String(alias)))
		for question in card.get("questions", []):
			fields.append(_normalize(String(question)))
		fields.append(_normalize(String(card.get("category", ""))))
		fields.append(_normalize(String(card.get("answer", ""))))
		fields.append(_normalize(String(card.get("detail", ""))))
		var score := 0.0
		if cleaned == title:
			score += 100.0
		elif title.contains(cleaned) or cleaned.contains(title):
			score += 45.0
		for field_index in range(fields.size()):
			var field := fields[field_index]
			var field_weight := 8.0 if field_index == 0 else (6.0 if field_index <= 1 + card.get("aliases", []).size() else (5.0 if field_index <= 1 + card.get("aliases", []).size() + card.get("questions", []).size() else 1.0))
			if field == cleaned:
				score += 60.0 if field_index <= 1 + card.get("aliases", []).size() + card.get("questions", []).size() else 30.0
			for token in query_tokens:
				if field.split(" ", false).has(token):
					score += field_weight
				elif token.length() >= 5 and _has_near_match(token, field):
					score += 1.5
		if score > best_score:
			best_score = score
			best_card = card
	if best_score >= 2.0 and not best_card.is_empty():
		_show_term(best_card)
		return
	curiosity_title.text = "Vamos a explorar el universo"
	curiosity_text.text = "No encontré ese tema exacto. Prueba con planetas, estrellas, galaxias, agujeros negros, telescopios, vida en el universo o sistema solar."

func _search_biology(query: String) -> void:
	var cleaned := _normalize(query)
	if cleaned.is_empty():
		curiosity_title.text = "Escribe una pregunta o tema"
		curiosity_text.text = "Prueba con célula, ADN, genética, plantas, fotosíntesis, ecosistemas o pregunta algo que quieras aprender sobre la vida."
		return
	var stop_words := ["que", "es", "son", "un", "una", "el", "la", "los", "las", "de", "del", "al", "y", "o", "a", "en", "por", "para", "con", "se", "como", "cual", "cuales", "donde", "cuando", "porque", "quien", "mi", "mis", "me", "tengo", "tiene", "tienen", "hace", "hacen", "puede", "pueden", "sirve", "funciona", "funcionan", "quiero", "saber", "aprender", "explica", "cuentame", "sobre", "biologia"]
	var query_tokens: Array[String] = []
	for token in cleaned.split(" ", false):
		if token.length() > 1 and token not in stop_words and token not in query_tokens:
			query_tokens.append(token)
	if query_tokens.is_empty():
		query_tokens.append(cleaned)
	var best_card: Dictionary = {}
	var best_score := 0.0
	for card in biology_cards:
		var title := _normalize(String(card.get("term", "")))
		var fields: Array[String] = [title]
		for alias in card.get("aliases", []):
			fields.append(_normalize(String(alias)))
		for question in card.get("questions", []):
			fields.append(_normalize(String(question)))
		fields.append(_normalize(String(card.get("category", ""))))
		fields.append(_normalize(String(card.get("answer", ""))))
		fields.append(_normalize(String(card.get("detail", ""))))
		var score := 0.0
		if cleaned == title:
			score += 100.0
		elif title.contains(cleaned) or cleaned.contains(title):
			score += 45.0
		for field_index in range(fields.size()):
			var field := fields[field_index]
			var field_weight := 8.0 if field_index == 0 else (6.0 if field_index <= 1 + card.get("aliases", []).size() else (5.0 if field_index <= 1 + card.get("aliases", []).size() + card.get("questions", []).size() else 1.0))
			if field == cleaned:
				score += 60.0 if field_index <= 1 + card.get("aliases", []).size() + card.get("questions", []).size() else 30.0
			for token in query_tokens:
				if field.split(" ", false).has(token):
					score += field_weight
				elif token.length() >= 5 and _has_near_match(token, field):
					score += 1.5
		if score > best_score:
			best_score = score
			best_card = card
	if best_score >= 2.0 and not best_card.is_empty():
		_show_term(best_card)
		return
	curiosity_title.text = "Vamos a explorar la biología"
	curiosity_text.text = "No encontré ese tema exacto. Prueba con célula, ADN, herencia, plantas, fotosíntesis, microorganismos, ecosistemas o biodiversidad."

func _search_history(query: String) -> void:
	var cleaned := _normalize(query)
	if cleaned.is_empty():
		curiosity_title.text = "Escribe una pregunta o tema"
		curiosity_text.text = "Prueba con Prehistoria, Egipto, Roma, Edad Media, Renacimiento o pregunta «¿cómo sabemos qué ocurrió?»"
		return
	var stop_words := ["que", "es", "son", "un", "una", "el", "la", "los", "las", "de", "del", "al", "y", "o", "a", "en", "por", "para", "con", "se", "como", "cual", "cuales", "donde", "cuando", "porque", "quien", "quienes", "fue", "eran", "era", "hace", "hacen", "puede", "pueden", "quiero", "saber", "aprender", "explica", "cuentame", "sobre", "historia"]
	var query_tokens: Array[String] = []
	for token in cleaned.split(" ", false):
		if token.length() > 1 and token not in stop_words and token not in query_tokens:
			query_tokens.append(token)
	if query_tokens.is_empty():
		query_tokens.append(cleaned)
	var best_card: Dictionary = {}
	var best_score := 0.0
	for card in history_cards:
		var title := _normalize(String(card.get("term", "")))
		var fields: Array[String] = [title]
		for alias in card.get("aliases", []):
			fields.append(_normalize(String(alias)))
		for question in card.get("questions", []):
			fields.append(_normalize(String(question)))
		fields.append(_normalize(String(card.get("category", ""))))
		fields.append(_normalize(String(card.get("date", ""))))
		fields.append(_normalize(String(card.get("region", ""))))
		fields.append(_normalize(String(card.get("answer", ""))))
		fields.append(_normalize(String(card.get("detail", ""))))
		var score := 0.0
		if cleaned == title:
			score += 100.0
		elif title.contains(cleaned) or cleaned.contains(title):
			score += 45.0
		for field_index in range(fields.size()):
			var field := fields[field_index]
			var field_weight := 8.0 if field_index == 0 else (6.0 if field_index <= 1 + card.get("aliases", []).size() else (5.0 if field_index <= 1 + card.get("aliases", []).size() + card.get("questions", []).size() else (3.0 if field_index <= 3 + card.get("aliases", []).size() + card.get("questions", []).size() else 1.0)))
			if field == cleaned:
				score += 60.0 if field_index <= 1 + card.get("aliases", []).size() + card.get("questions", []).size() else 30.0
			for token in query_tokens:
				if field.split(" ", false).has(token):
					score += field_weight
				elif token.length() >= 5 and _has_near_match(token, field):
					score += 1.5
		if score > best_score:
			best_score = score
			best_card = card
	if best_score >= 2.0 and not best_card.is_empty():
		_show_term(best_card)
		return
	curiosity_title.text = "Vamos a explorar la historia"
	curiosity_text.text = "No encontré ese tema exacto. Prueba con Prehistoria, Egipto, Grecia, Roma, Edad Media, Renacimiento, revoluciones o fuentes históricas."

func _search_zoology(query: String) -> void:
	var cleaned := _normalize(query)
	if cleaned.is_empty():
		curiosity_title.text = "Escribe una pregunta o tema"
		curiosity_text.text = "Puedes preguntar, por ejemplo: ¿cómo se alimentan las esponjas?, ¿qué es un vertebrado? o ¿dónde viven los animales del Perú?"
		return
	var stop_words := ["que", "es", "son", "un", "una", "el", "la", "los", "las", "de", "del", "al", "y", "o", "a", "en", "por", "para", "con", "se", "como", "cual", "cuales", "donde", "cuando", "porque", "quien", "vive", "viven", "hace", "hacen", "puede", "pueden", "tiene", "tienen", "como", "saber", "quiero", "aprender", "explica", "cuentame", "sobre"]
	var query_tokens: Array[String] = []
	for token in cleaned.split(" ", false):
		if token.length() > 1 and token not in stop_words and token not in query_tokens:
			query_tokens.append(token)
	if query_tokens.is_empty():
		query_tokens.append(cleaned)
	var best_card: Dictionary = {}
	var best_score := 0.0
	for card in zoology_cards:
		var title := _normalize(String(card.get("term", "")))
		var fields: Array[String] = [title, _normalize(String(card.get("category", ""))), _normalize(String(card.get("answer", ""))), _normalize(String(card.get("detail", "")))]
		for alias in card.get("aliases", []):
			fields.append(_normalize(String(alias)))
		for question in card.get("questions", []):
			fields.append(_normalize(String(question)))
		var score := 0.0
		if cleaned == title:
			score += 100.0
		elif title.contains(cleaned) or cleaned.contains(title):
			score += 45.0
		for field_index in range(fields.size()):
			var field := fields[field_index]
			var field_weight := 7.0 if field_index == 0 else (4.0 if field_index >= 4 else 1.0)
			if field == cleaned:
				score += 70.0 if field == title else 50.0
			for token in query_tokens:
				if field.split(" ", false).has(token):
					score += field_weight
				elif token.length() >= 5 and _has_near_match(token, field):
					score += 1.5
		if score > best_score:
			best_score = score
			best_card = card
	if best_score >= 2.0 and not best_card.is_empty():
		_show_term(best_card)
		return
	curiosity_title.text = "Todavía no encuentro ese tema"
	curiosity_text.text = "Prueba con una palabra cercana como animales, vertebrados, insectos, hábitat, alimentación, comportamiento o fauna del Perú. También puedes escribir tu pregunta completa."

func _has_near_match(word: String, field: String) -> bool:
	for field_word in field.split(" ", false):
		if abs(field_word.length() - word.length()) > 1 or field_word.length() < 5:
			continue
		var differences := 0
		var a := 0
		var b := 0
		while a < word.length() and b < field_word.length():
			if word[a] == field_word[b]:
				a += 1
				b += 1
			else:
				differences += 1
				if differences > 1:
					break
				if word.length() > field_word.length():
					a += 1
				elif field_word.length() > word.length():
					b += 1
				else:
					a += 1
					b += 1
		differences += (word.length() - a) + (field_word.length() - b)
		if differences <= 1:
			return true
	return false

func _terms_for_topic() -> Array:
	if activity_subject == "Historia Universal":
		return history_cards if not history_cards.is_empty() else HISTORY_TERMS
	if activity_subject == "Zoología":
		return zoology_cards if not zoology_cards.is_empty() else ZOOLOGY_TERMS
	if activity_subject == "Anatomía" and not anatomy_cards.is_empty():
		return anatomy_cards
	if activity_subject == "Biología":
		return biology_cards if not biology_cards.is_empty() else BIOLOGY_TERMS
	if activity_subject == "Astronomía":
		return astronomy_cards if not astronomy_cards.is_empty() else ASTRONOMY_TERMS
	return ANATOMY_TERMS

func _normalize(value: String) -> String:
	var result := value.to_lower().strip_edges()
	for pair in [["á", "a"], ["é", "e"], ["í", "i"], ["ó", "o"], ["ú", "u"], ["ü", "u"], ["ñ", "n"]]:
		result = result.replace(pair[0], pair[1])
	for punctuation in ["¿", "?", "¡", "!", ".", ",", ":", ";"]:
		result = result.replace(punctuation, "")
	return result

func _show_term(item: Dictionary) -> void:
	if activity_subject == "Historia Universal" and item.has("answer"):
		curiosity_title.text = "¿SABÍAS QUE...?  ·  " + String(item.get("term", "")).capitalize()
		curiosity_text.text = "Tema: " + String(item.get("category", "Historia Universal"))
		var date := String(item.get("date", ""))
		var region := String(item.get("region", ""))
		if not date.is_empty():
			curiosity_text.text += "\nÉpoca: " + date
		if not region.is_empty():
			curiosity_text.text += "\nLugar: " + region
		var question := String(item.get("question", ""))
		if question.is_empty():
			question = "¿Quieres descubrir más sobre " + String(item.get("term", "este tema")).to_lower() + "?"
		curiosity_text.text += "\n" + question
		curiosity_text.text += "\nRespuesta: " + String(item.get("answer", ""))
		var detail := String(item.get("detail", ""))
		if not detail.is_empty():
			curiosity_text.text += "\n\nAmplía tu curiosidad: " + detail
		_append_page_reference(item)
		_maybe_speak_term(item)
		return
	if activity_subject in ["Anatomía", "Astronomía", "Biología"] and item.has("answer"):
		curiosity_title.text = "¿SABÍAS QUE...?  ·  " + String(item.get("term", "")).capitalize()
		var question := String(item.get("question", ""))
		if question.is_empty():
			question = "¿Quieres aprender sobre " + String(item.get("term", "este tema")).to_lower() + "?"
		curiosity_text.text = "Tema: " + String(item.get("category", activity_subject))
		curiosity_text.text += "\n" + question
		curiosity_text.text += "\nRespuesta: " + String(item.get("answer", ""))
		var detail := String(item.get("detail", ""))
		if not detail.is_empty():
			curiosity_text.text += "\n\nAmplía tu curiosidad: " + detail
		_append_page_reference(item)
		_maybe_speak_term(item)
		return
	if activity_subject == "Zoología" and item.has("answer"):
		curiosity_title.text = "¿SABÍAS QUE...?  ·  " + String(item.get("term", "")).capitalize()
		var question := String(item.get("question", ""))
		var answer := String(item.get("answer", item.get("definition", "")))
		var detail := String(item.get("detail", ""))
		curiosity_text.text = "Tema: " + String(item.get("category", "Zoología"))
		if not question.is_empty():
			curiosity_text.text += "\nPregunta: " + question
		curiosity_text.text += "\nRespuesta: " + answer
		if not detail.is_empty():
			curiosity_text.text += "\n\nAmplía tu curiosidad: " + detail
		_append_page_reference(item)
		_maybe_speak_term(item)
		return
	if activity_subject != "Anatomía":
		curiosity_title.text = "¿SABÍAS QUE...?"
		curiosity_text.text = String(item["term"]).capitalize() + " — " + String(item["definition"])
	else:
		curiosity_title.text = "¿Sabías que...?  ·  " + String(item["term"]).capitalize() + "  ·  " + String(item["category"])
		curiosity_text.text = String(item["definition"])
	_maybe_speak_term(item)

func _maybe_speak_term(item: Dictionary) -> void:
	if speak_search_result:
		speak_search_result = false
		_speak_term(item)

func _speak_term(item: Dictionary) -> void:
	var spoken_text := String(item.get("term", "")) + ". "
	var category := String(item.get("category", ""))
	if not category.is_empty():
		spoken_text += "Tema: " + category + ". "
	var date := String(item.get("date", ""))
	var region := String(item.get("region", ""))
	if not date.is_empty():
		spoken_text += "Época: " + date + ". "
	if not region.is_empty():
		spoken_text += "Lugar: " + region + ". "
	var question := String(item.get("question", ""))
	if not question.is_empty():
		spoken_text += question + " "
	var answer := String(item.get("answer", item.get("definition", "")))
	if not answer.is_empty():
		spoken_text += "Respuesta: " + answer + " "
	var detail := String(item.get("detail", ""))
	if not detail.is_empty():
		spoken_text += "Para aprender un poco más: " + detail
	if not spoken_text.strip_edges().is_empty():
		Narration.speak("encyclopedia_dynamic_result", spoken_text.strip_edges())

func _append_page_reference(item: Dictionary) -> void:
	var page := int(item.get("book_page", 0))
	if page <= 0:
		page = int(item.get("pdf_page", 0))
	if page > 0:
		curiosity_text.text += "\n\nReferencia: página %d" % page

func _clear_content() -> VBoxContainer:
	for child in content.get_children():
		child.hide()
		child.queue_free()
	var page := VBoxContainer.new()
	page.size_flags_vertical = Control.SIZE_EXPAND_FILL
	page.add_theme_constant_override("separation", 14)
	content.add_child(page)
	return page

func _show_question() -> void:
	var page := _clear_content()
	if question_index >= QUESTIONS.size():
		title_label.text = "¡Terminaste las preguntas!"
		var score := UI.text("Obtuviste %d de %d respuestas correctas." % [question_score, QUESTIONS.size()], 30, Color.WHITE)
		score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		score.size_flags_vertical = Control.SIZE_EXPAND_FILL
		page.add_child(score)
		var repeat := UI.button("Repetir preguntas", Color("#2878b8"), 20)
		repeat.pressed.connect(_restart_questions)
		page.add_child(repeat)
		return
	question_locked = false
	var item: Dictionary = QUESTIONS[question_index]
	var progress := UI.text("Pregunta %d de %d" % [question_index + 1, QUESTIONS.size()], 20, Color("#ffe18e"))
	progress.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	page.add_child(progress)
	var question := UI.text(item["q"], 30, Color.WHITE)
	question.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	question.size_flags_vertical = Control.SIZE_EXPAND_FILL
	page.add_child(question)
	choices = HFlowContainer.new()
	choices.alignment = FlowContainer.ALIGNMENT_CENTER
	choices.add_theme_constant_override("h_separation", 16)
	choices.add_theme_constant_override("v_separation", 14)
	page.add_child(choices)
	for index in item["a"].size():
		var answer: String = item["a"][index]
		var button := UI.button(answer, COLORS[index % COLORS.size()], 22)
		button.custom_minimum_size = Vector2(285, 72)
		button.pressed.connect(_answer.bind(answer))
		choices.add_child(button)
	status_label = UI.text("Elige una respuesta.", 20, Color.WHITE)
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	page.add_child(status_label)
	continue_button = UI.button("Siguiente pregunta", Color("#cf6415"), 20)
	continue_button.hide()
	continue_button.pressed.connect(func():
		question_index += 1
		_show_question()
	)
	page.add_child(continue_button)

func _answer(answer: String) -> void:
	if question_locked:
		return
	question_locked = true
	var item: Dictionary = QUESTIONS[question_index]
	var is_right := answer == String(item["right"])
	if is_right:
		question_score += 1
	for child in choices.get_children():
		(child as Button).disabled = true
	status_label.text = ("¡Muy bien! " if is_right else "Casi. La respuesta es %s. " % item["right"]) + String(item["fact"])
	status_label.add_theme_color_override("font_color", Color("#baf5ce") if is_right else Color("#ffe18e"))
	continue_button.show()
	if question_index == QUESTIONS.size() - 1:
		continue_button.text = "Ver resultado"

func _restart_questions() -> void:
	question_index = 0
	question_score = 0
	title_label.text = "Preguntas y respuestas"
	_show_question()

func _show_topic_game() -> void:
	var page := _clear_content()
	var quiz: Array = _quiz_for_topic()
	if topic_question_index >= quiz.size():
		title_label.text = "¡Terminaste el reto!"
		var score := UI.text("Respuestas correctas: %d de %d" % [topic_question_score, quiz.size()], 30, Color.WHITE)
		score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		score.size_flags_vertical = Control.SIZE_EXPAND_FILL
		page.add_child(score)
		var repeat := UI.button("Jugar otra vez", Color("#cf6415"), 20)
		repeat.pressed.connect(_restart_topic_game)
		page.add_child(repeat)
		return
	topic_question_locked = false
	var item: Dictionary = quiz[topic_question_index]
	var progress := UI.text("Reto %d de %d" % [topic_question_index + 1, quiz.size()], 20, Color("#ffe18e"))
	progress.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	page.add_child(progress)
	var question := UI.text(item["q"], 28, Color.WHITE)
	question.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	question.size_flags_vertical = Control.SIZE_EXPAND_FILL
	page.add_child(question)
	topic_choices = VBoxContainer.new()
	topic_choices.add_theme_constant_override("separation", 8)
	topic_choices.size_flags_vertical = Control.SIZE_EXPAND_FILL
	page.add_child(topic_choices)
	for index in item["a"].size():
		var answer: String = item["a"][index]
		var button := UI.button(answer, COLORS[index % COLORS.size()], 18)
		button.custom_minimum_size = Vector2(0, 52)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.pressed.connect(_answer_topic.bind(answer))
		topic_choices.add_child(button)
	status_label = UI.text("Elige la respuesta correcta.", 20, Color.WHITE)
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	page.add_child(status_label)
	continue_button = UI.button("Siguiente pregunta", Color("#cf6415"), 20)
	continue_button.hide()
	continue_button.pressed.connect(func():
		topic_question_index += 1
		_show_topic_game()
	)
	page.add_child(continue_button)

func _answer_topic(answer: String) -> void:
	if topic_question_locked:
		return
	topic_question_locked = true
	var quiz: Array = _quiz_for_topic()
	var item: Dictionary = quiz[topic_question_index]
	var is_right := answer == String(item["right"])
	if is_right:
		topic_question_score += 1
	for child in topic_choices.get_children():
		(child as Button).disabled = true
	status_label.text = ("¡Muy bien! " if is_right else "La respuesta correcta es %s. " % item["right"]) + String(item["fact"])
	status_label.add_theme_color_override("font_color", Color("#baf5ce") if is_right else Color("#ffe18e"))
	if activity_subject == "Astronomía" and astronomy_voice_enabled:
		var spoken_feedback := ("¡Muy bien! " if is_right else "Inténtalo de nuevo. La respuesta correcta es %s. " % item["right"]) + String(item["fact"])
		Narration.speak("astronomy_test_feedback", spoken_feedback)
	continue_button.text = "Ver resultado" if topic_question_index == quiz.size() - 1 else "Siguiente pregunta"
	continue_button.show()

func _restart_topic_game() -> void:
	topic_question_index = 0
	topic_question_score = 0
	title_label.text = "RETO %s · ASTRONOMÍA" % astronomy_quiz_mode.to_upper() if activity_subject == "Astronomía" else "Juego de " + activity_subject
	_show_topic_game()

func _quiz_for_topic() -> Array:
	if activity_subject == "Historia Universal":
		return HISTORY_QUIZ
	if activity_subject == "Zoología":
		return ZOOLOGY_QUIZ
	if activity_subject == "Biología":
		return BIOLOGY_QUIZ
	if activity_subject == "Astronomía" and not astronomy_active_quiz.is_empty():
		return astronomy_active_quiz
	return ASTRONOMY_QUIZ

func _show_game() -> void:
	var page := _clear_content()
	var prompt := UI.text("Une cada parte del cuerpo con la función que cumple.", 22, Color.WHITE)
	prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	page.add_child(prompt)
	var columns := HBoxContainer.new()
	columns.size_flags_vertical = Control.SIZE_EXPAND_FILL
	columns.add_theme_constant_override("separation", 24)
	page.add_child(columns)
	var term_column := VBoxContainer.new()
	term_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	term_column.add_theme_constant_override("separation", 8)
	columns.add_child(term_column)
	var meaning_column := VBoxContainer.new()
	meaning_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	meaning_column.add_theme_constant_override("separation", 8)
	columns.add_child(meaning_column)
	term_buttons.clear()
	meaning_buttons.clear()
	matched.clear()
	selected_term = ""
	var shuffled: Array = PAIRS.duplicate(true)
	shuffled.shuffle()
	for pair in PAIRS:
		var term: String = pair["term"]
		var button := UI.button(term, Color("#078577"), 20)
		button.custom_minimum_size.y = 58
		button.pressed.connect(_select_term.bind(term))
		term_column.add_child(button)
		term_buttons[term] = button
	for pair in shuffled:
		var term: String = pair["term"]
		var button := UI.button(pair["meaning"], Color("#2878b8"), 18)
		button.custom_minimum_size = Vector2(0, 58)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.pressed.connect(_select_meaning.bind(term))
		meaning_column.add_child(button)
		meaning_buttons[term] = button
	status_label = UI.text("Selecciona una parte del cuerpo para empezar.", 19, Color("#ffe18e"))
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	page.add_child(status_label)
	var restart := UI.button("Mezclar y empezar de nuevo", Color("#8547b5"), 19)
	restart.pressed.connect(_show_game)
	page.add_child(restart)

func _select_term(term: String) -> void:
	if matched.has(term):
		return
	if not selected_term.is_empty():
		(term_buttons[selected_term] as Button).modulate = Color.WHITE
	selected_term = term
	(term_buttons[term] as Button).modulate = Color("#ffe18e")
	status_label.text = "Ahora elige qué función cumple %s." % term.to_lower()

func _select_meaning(term: String) -> void:
	if selected_term.is_empty():
		status_label.text = "Primero selecciona una parte del cuerpo."
		return
	if selected_term == term:
		matched[term] = true
		(term_buttons[term] as Button).disabled = true
		(term_buttons[term] as Button).text = "✓ " + term
		(meaning_buttons[term] as Button).disabled = true
		(meaning_buttons[term] as Button).text = "✓ " + _meaning_for(term)
		status_label.text = "¡Correcto! %d de %d parejas." % [matched.size(), PAIRS.size()]
		if matched.size() == PAIRS.size():
			status_label.text = "¡Terminaste el juego! Todas las parejas son correctas."
	else:
		status_label.text = "Esa función no corresponde. Intenta otra vez."
		(term_buttons[selected_term] as Button).modulate = Color.WHITE
	selected_term = ""

func _meaning_for(term: String) -> String:
	for pair in PAIRS:
		if String(pair["term"]) == term:
			return String(pair["meaning"])
	return ""

func back_requested() -> void:
	closed.emit()
