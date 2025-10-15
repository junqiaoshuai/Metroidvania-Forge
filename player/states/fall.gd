class_name PlayerStateFall extends PlayerState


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
func handle_input(_event: InputEvent) -> PlayerState:
	return next_state


## 逻辑帧状态
func process(_delta: float) -> PlayerState:
	return next_state


## 物理帧状态
func physics_process(_delta: float) -> PlayerState:
	# 在地面上
	if player.is_on_floor():
		player.add_debug_indicator(Color.RED)
		return idle
	
	# 空中控制
	player.velocity.x = player.direction.x * player.move_speed

	return next_state
