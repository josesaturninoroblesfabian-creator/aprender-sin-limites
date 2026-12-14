extends RefCounted

## Ilustraciones compartidas por la lección del abecedario y Escucha y repite.
const IMAGE_PATHS := {
	"familia": "res://assets/ui/language/word_images/familia.png",
	"urraca": "res://assets/ui/language/word_images/urraca.png",
	"jaula": "res://assets/ui/language/word_images/jaula.png",
	"karate": "res://assets/ui/language/word_images/karate.png",
	"mesa": "res://assets/ui/language/word_images/mesa.png",
	"quince": "res://assets/ui/language/word_images/quince.png",
	"quiosco": "res://assets/ui/language/word_images/quiosco.png",
	"quetzal": "res://assets/ui/language/word_images/quetzal.png",
	"quebrada": "res://assets/ui/language/word_images/quebrada.png",
	"remolacha": "res://assets/ui/language/word_images/remolacha.png",
	"ñandú": "res://assets/ui/language/word_images/nandu.png",
	"ñame": "res://assets/ui/language/word_images/name.png",
	"ñu": "res://assets/ui/language/word_images/nu.png",
	"ñandutí": "res://assets/ui/language/word_images/nanduti.png",
	"ñoño": "res://assets/ui/language/word_images/nono.png",
	"ñaque": "res://assets/ui/language/word_images/naque.png",
	"ñengo": "res://assets/ui/language/word_images/nengo.png",
	"ñisca": "res://assets/ui/language/word_images/nisca.png",
	"ñuño": "res://assets/ui/language/word_images/nuno.png",
	"xilófono": "res://assets/ui/language/word_images/xilofono.png",
	"xoloitzcuintli": "res://assets/ui/language/word_images/xoloitzcuintli.png",
	"xenón": "res://assets/ui/language/word_images/xenon.png",
	"xilografía": "res://assets/ui/language/word_images/xilografia.png",
	"xerófila": "res://assets/ui/language/word_images/xerofila.png",
	"xilópalos": "res://assets/ui/language/word_images/xilopalos.png",
	"xifoides": "res://assets/ui/language/word_images/xifoides.png",
	"xerografía": "res://assets/ui/language/word_images/xerografia.png",
	"xantofila": "res://assets/ui/language/word_images/xantofila.png",
	"xilófago": "res://assets/ui/language/word_images/xilofago.png",
	"hamaca": "res://assets/ui/language/word_images/hamaca.png",
	"yuca": "res://assets/ui/language/word_images/yuca.png",
	"yacaré": "res://assets/ui/language/word_images/yacare.png",
	"yeso": "res://assets/ui/language/word_images/yeso.png",
	"zíper": "res://assets/ui/language/word_images/ziper.png",
	"zorzal": "res://assets/ui/language/word_images/zorzal.png",
	"zorrillo": "res://assets/ui/language/word_images/zorrillo.png"
}


static func path_for(word: String) -> String:
	return String(IMAGE_PATHS.get(word.strip_edges().to_lower(), ""))
