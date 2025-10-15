class_name PlayerStateJump extends PlayerState


## 跳跃速度
@export var jump_velocity: float = 450.0


## 状态初始化
func init() -> void:
	pass


## 状态进入
func enter() -> void:
	player.add_debug_indicator(Color.LIME_GREEN)
	player.velocity.y = - jump_velocity


## 状态退出
func exit() -> void:
	player.add_debug_indicator(Color.YELLOW)


## 处理输入事件
func handle_input(event: InputEvent) -> PlayerState:
	if event.is_action_released(&"jump"):
		player.velocity.y *= 0.5
		return fall
	return next_state


## 逻辑帧状态
func process(_delta: float) -> PlayerState:
	return next_state


## 物理帧状态
func physics_process(_delta: float) -> PlayerState:
	# 在地面上
	#if player.is_on_floor():
		#player.add_debug_indicator(Color.BLUE)
		#return idle
	# 开始下落
	if player.velocity.y >= 0:
		return fall

	# 空中控制
	player.velocity.x = player.direction.x * player.move_speed

	return next_state
