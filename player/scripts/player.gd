class_name Player extends CharacterBody2D


## 调试跳跃指示器
const DEBUG_JUMP_INDICATOR = preload("uid://1n5lkptfbcul")


#region 导出变量

## 移动速度
@export var move_speed: float = 150.0

#endregion


#region 状态机变量

# 状态栈
var states: Array[PlayerState]
# 当前状态
var current_state: PlayerState:
	get: return states.front()
# 上一个状态
var previous_state: PlayerState:
	get: return states[1] if states.size() > 1 else null

#endregion


#region 标准变量


## 方向
var direction: Vector2 = Vector2.ZERO
## 重力
var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

#endregion


func _ready() -> void:
	# 初始化状态机
	initialize_states()
	$Label.text = current_state.name


func _unhandled_input(event: InputEvent) -> void:
	change_state(current_state.handle_input(event))


func _process(delta: float) -> void:
	# 更新方向
	update_direction()
	change_state(current_state.process(delta))


func _physics_process(delta: float) -> void:
	change_state(current_state.physics_process(delta))
	# 应用重力
	velocity.y += gravity * delta

	# 移动
	move_and_slide()

## 初始化状态机
func initialize_states() -> void:
	states = []
	# 遍历所有子节点，找到状态节点并初始化
	for c in $States.get_children():
		if c is PlayerState:
			var state: PlayerState = c
			state.player = self
			state.init()
			states.append(state)

	# 确保有一个初始状态
	if states.size() == 0:
		return
	
	# 进入初始状态
	change_state(current_state)


## 切换到新状态
func change_state(new_state: PlayerState) -> void:
	# 如果新状态为空或与当前状态相同，则不切换
	if new_state == null or new_state == current_state:
		return
	
	if current_state:
		# 退出当前状态
		current_state.exit()
	
	# 将新状态推入栈顶
	states.push_front(new_state)
	
	# 进入新状态
	current_state.enter()

	# 限制栈大小为3
	if states.size() > 3:
		# 弹出栈底状态
		states.pop_back()
	
	$Label.text = current_state.name

## 更新方向
func update_direction() -> void:
	# var prev_direction: Vector2 = direction
	# 获取输入方向
	# direction = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	var x_axis: float = Input.get_axis(&"move_left", &"move_right")
	var y_axis: float = Input.get_axis(&"move_up", &"move_down")
	direction = Vector2(x_axis, y_axis).normalized()
	# 如果方向有变化，可以在这里处理


## 添加调试指示器
func add_debug_indicator(color: Color = Color.RED) -> void:
	var d: Node2D = DEBUG_JUMP_INDICATOR.instantiate()
	get_tree().root.add_child(d)
	d.global_position = global_position
	d.modulate = color
	await get_tree().create_timer(3).timeout
	d.queue_free()
