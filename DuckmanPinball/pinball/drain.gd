extends Area2D


func _on_drain_body_entered(body: Node2D) -> void:
	print("Something entered the drain: ", body.name)
	# If this prints, we know the physics are working, 
	# and we just need to make sure the name matches "ball"



#func _on_body_entered(body):
#	print("hit the drain")
#	# Check if the object entering is the ball
#	if body.has_method("ball_lost") or body is RigidBody2D:
#		# You can add extra checks here to ensure it's the ball
#		if body.name == "Ball": 
#			body.ball_lost.emit() # Send the signal to the manager
