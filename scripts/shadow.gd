extends ColorRect

@onready var gpu_particles_2d: GPUParticles2D = $"../GPUParticles2D"
@onready var gpu_particles_2d_2: GPUParticles2D = $"../GPUParticles2D2"
@export var active_particles := true

func _ready():
	if !active_particles:
		disable_particles()


func disable_particles():
	gpu_particles_2d.disabled = true
	gpu_particles_2d_2.disabled = true
