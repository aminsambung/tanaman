extends RefCounted
class_name WaveManager

var level_index: int = 1
var wave_index: int = 1
var remaining_spawns: int = 0

func start_level(level_value: int) -> void:
    level_index = clampi(level_value, 1, 5)
    wave_index = 1
    begin_wave(1)

func begin_wave(wave_value: int) -> void:
    wave_index = clampi(wave_value, 1, 3)
    remaining_spawns = 4 + level_index * 2 + (wave_index - 1) * 2

func has_pending_spawns() -> bool:
    return remaining_spawns > 0

func consume_spawn() -> void:
    remaining_spawns = maxi(0, remaining_spawns - 1)

func is_last_wave() -> bool:
    return wave_index >= 3
