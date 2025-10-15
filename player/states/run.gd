class_name PlayerStateRun extends PlayerState


## 状态初始化
func init() -> void:
	pass


## 状态进入
func enter() -> void:
	pass


## 状态退出
func exit() -> void:
	pass


## 处理输入事件
func handle_input(event: InputEvent) -> PlayerState:
	if event.is_action_pressed(&"jump"):
		return jump
	return next_state


## 逻辑帧状态
func process(_delta: float) -> PlayerState:
	if player.direction.x == 0:
		return idle
	return next_state


## 物理帧状态
func physics_process(_delta: float) -> PlayerState:
	player.velocity.x = player.direction.x * player.move_speed

	# 不在地板上
	if not player.is_on_floor():
		return fall

	return next_state
