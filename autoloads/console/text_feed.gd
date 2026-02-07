extends RichTextLabel
class_name TextFeed

@export var text_speed: float = 40

@onready var letters_displayed: float = get_total_character_count()
var pause_display: bool = false
var awaiting_text: bool = true

func _process(delta):
	#Trickle in the text
	if !pause_display and letters_displayed < get_total_character_count():
		letters_displayed += delta * text_speed
		visible_characters = letters_displayed as int
	#Lets us know we are not trickling anything in
	else:
		awaiting_text = true

func _print_text(new_text: String, intstant: bool = false):
	#If we are still trickleing in text just finnish it so we can start trickling in new text
	if !awaiting_text:
		letters_displayed = get_total_character_count()
	
	awaiting_text = false
	append_text("\n\n%s" % new_text)
	
	#stops trickle
	if intstant:
		letters_displayed = get_total_character_count()
