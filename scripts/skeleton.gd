# ==============================================================================
# SKELETON - Versão Inicial do Projeto
# ==============================================================================
# Responsável: [PAULO HENRIQUE]
# Descrição: Inimigo básico que caminha em patrulha
# ==============================================================================

extends CharacterBody2D

enum SkeletonState {
	walk,
	hurt
}

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox: Area2D = $Hitbox
@onready var wall_detector: RayCast2D = $WallDetector
@onready var ground_detector: RayCast2D = $GroundDetector

const SPEED = 7.0

var status: SkeletonState
var direction = 1

func _ready() -> void:
	go_to_walk_state()

func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta
		
	match status:
		SkeletonState.walk:
			walk_state(delta)
		SkeletonState.hurt:
			hurt_state(delta)

	move_and_slide()

func go_to_walk_state():
	status = SkeletonState.walk
	anim.play("walk")
	
func go_to_hurt_state():
	status = SkeletonState.hurt
	anim.play("hurt")
	hitbox.process_mode = Node.PROCESS_MODE_DISABLED
	velocity = Vector2.ZERO
	await anim.animation_finished
	queue_free()
	
func walk_state(_delta):
	# Movimento simplificado: caminha constantemente
	if anim.frame == 3 or anim.frame == 4:
		velocity.x = SPEED * direction
	else:
		velocity.x = 0
	
	# Vira ao encontrar parede
	if wall_detector.is_colliding():
		scale.x *= -1
		direction *= -1
	
	# Vira ao chegar na borda
	if not ground_detector.is_colliding():
		scale.x *= -1
		direction *= -1

func hurt_state(_delta):
	pass
	
func take_damage():
	go_to_hurt_state()
