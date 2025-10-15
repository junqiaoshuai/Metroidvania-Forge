@icon("res://player/states/state.svg")
class_name PlayerState extends Node


# 玩家实例
var player: Player

# 下一个状态
var next_state: PlayerState


#region 状态引用

## 空闲状态引用
@onready var idle: PlayerStateIdle = %Idle
## 运行状态引用
@onready var run: PlayerStateRun = %Run
## 跳跃状态引用
@onready var jump: PlayerStateJump = %Jump
## 下落状态引用
@onready var fall: PlayerStateFall = %Fall

#endregion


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
	return next_state
