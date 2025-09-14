extends Area2D
#varibles in godot strat with the word var and do not types for simple variables-int,flaot,string
#there is an optional property you can add to the cariable called @export
#@export allows the variable to show on the insector window and can be modified outside of the script

@export var speed = 350
#vector - a 2d location or xy coordinate that allows us to maipulate poistion and movement
#we can default a vector to 0,0 by using Vector2.ZERO property
var velocity = Vector2.ZERO
var screensize = Vector2(480,720)

signal pickup
signal hurt

#video games work on a constasnt loop .... tyhey check fpr things like button presses and collisions every frame
#thus, we have a couple of built in funcation that alows us to check for certain things during a process
#there is func_process() - checks every frame for event,button press, or collision
#this  will be talked later func phyicas_process() that cheacks things at constant interavls to provide phsics forc

#funcations are cation that are like the verb of the programming world
#funcations take in arguments-things in between the parenthesis in a funcation ...ie print(hello-heloo is there
#later on,we will make our own funcations that can take in data and that funcation will run when an event happens


func  start():
	set_process(true)
	position = screensize / 2
	$AnimatedSprite2D.animation ="idle"

#procces funcation to check for button presses
#godot runs funcation by saying the work func functionname
#built in funcation in godot have a_ before the funcation name
func _process(delta):
	#check for our button presses for left,right,up,down
	velocity = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	position += velocity * speed * delta
	#to keep our charater on sceen we can use clap() to clamp out character to the screeensize
	#since psotion is a vector we can grab it x axis and y axis

	position.x = clamp(position.x,0, screensize.x)
	position.y = clamp(position.y,0, screensize.y)
	
	
#lets animate out character
#we can choose our animation by checking our velocity
#rember in game engines we do 0,0 is the upper left hand part of the screen. thena means if we move down the y axis, we are using a positive number
	if velocity.length() > 0:
		#we can call a node to perform a action
		#to grab a node use the $nodesname
		#actions or propserties we want to access in a node is separated by a .
		$AnimatedSprite2D.animation = "run"
	else:
		$AnimatedSprite2D.animation = "idle"
	if velocity.x !=0:
		$AnimatedSprite2D.flip_h = velocity.x < 0
		
		#this is our custom funcation.to make one just say func functionname() and code it
func die():
	$AnimatedSprite2D.animation = "hurt"
	set_physics_process(false)
		
		


func _on_area_entered(area:):
	#we can give the play specific directions on what we want to do when we enter a specific area of a area
	if area.is_in_group("coins"):
		area.pickup()
		pickup.emit("coins")
	if area.is_in_group("obstacles"):
		hurt.emit()
		die()
	if area.is_in_group("powerups"):
		area.pickup()
		pickup.emit("powerup")
		
	
