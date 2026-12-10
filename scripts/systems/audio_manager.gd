extends Node
var sfx_enabled := true
var music_enabled := true
var _players: Array[AudioStreamPlayer] = []
var _music: AudioStreamPlayer

const SFX := {
    "plant": preload("res://assets/audio/plant.wav"),
    "hit": preload("res://assets/audio/hit.wav"),
    "ghost": preload("res://assets/audio/ghost.wav"),
    "win": preload("res://assets/audio/win.wav"),
    "lose": preload("res://assets/audio/lose.wav")
}
const MUSIC := preload("res://assets/audio/garden_theme.wav")

func _ready() -> void:
    _music = AudioStreamPlayer.new()
    _music.stream = MUSIC
    _music.volume_db = -17.0
    add_child(_music)
    _music.finished.connect(_loop_music)
    _sync_music()

func play_sfx(key: String) -> void:
    if not sfx_enabled or not SFX.has(key):
        return
    var player := AudioStreamPlayer.new()
    player.stream = SFX[key]
    player.volume_db = -7.0
    add_child(player)
    player.finished.connect(player.queue_free)
    player.play()

func set_music_enabled(value: bool) -> void:
    music_enabled = value
    _sync_music()

func set_sfx_enabled(value: bool) -> void:
    sfx_enabled = value

func _sync_music() -> void:
    if _music == null:
        return
    if music_enabled:
        if not _music.playing:
            _music.play()
    else:
        _music.stop()

func _loop_music() -> void:
    if music_enabled:
        _music.play()
