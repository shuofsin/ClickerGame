extends Node2D

var amount := 0 
var mult := 1

@onready var counter: Label = $VBoxContainer/counter
@onready var button: Button = $VBoxContainer/Button
@onready var multiplier: Button = $VBoxContainer/multiplier
@onready var mult_counter: Label = $VBoxContainer/multCounter

func _ready() -> void:
	button.pressed.connect(increment_counter.bind(1))
	multiplier.pressed.connect(increment_mult.bind(1))

func _process(delta: float) -> void:
	if (amount < 100):
		multiplier.disabled = true
	else:
		multiplier.disabled = false

func increment_counter(count: int) -> void: 
	amount += count * mult
	counter.text = str(amount)

func increment_mult(count: int) -> void:
	if (amount > 100):
		mult += 1
		amount -= 100
	mult_counter.text = "Current Multiplier: x" + str(mult)
	counter.text = str(amount)
