extends GPUParticles2D 

var time_created

func _ready():
	time_created = Time.get_ticks_msec() 

func _process(_delta: float) -> void:
	if Time.get_ticks_msec() - time_created > 10000:
		queue_free()