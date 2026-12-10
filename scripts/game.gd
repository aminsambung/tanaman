extends Node2D
# Tumbuhan Lawan Hantu — v0.3
# Prototype offline Godot 4.2+. Semua visual digambar secara procedural.
const COLS := 9
const ROWS := 5
const CELL_W := 112.0
const CELL_H := 94.0
const GRID_X := 170.0
const GRID_Y := 150.0
const SAVE_PATH := "user://tlh_save.json"

var mode := "menu"
var level := 1
var selected := -1
var energy := 180
var lives := 5
var score := 0
var wave := 1
var wave_timer := 0.0
var spawn_timer := 1.0
var enemies: Array = []
var plants: Array = []
var shots: Array = []
var particles: Array = []
var floaters: Array = []
var unlocked_level := 1
var best_score := 0
var sound_on := true
var music_on := true
var tutorial_seen := false
var elapsed := 0.0
var boss_spawned := false
var message := ""
var message_timer := 0.0

const GameData = preload("res://scripts/data/game_data.gd")
const SaveManagerScript = preload("res://scripts/systems/save_manager.gd")
const WaveManagerScript = preload("res://scripts/systems/wave_manager.gd")
const TutorialManagerScript = preload("res://scripts/systems/tutorial_manager.gd")
const UpgradeManagerScript = preload("res://scripts/systems/upgrade_manager.gd")
const PLANT_SPRITES := [
    preload("res://assets/sprites/plants/matahari_idle.png"),
    preload("res://assets/sprites/plants/cabai_idle.png"),
    preload("res://assets/sprites/plants/bambu_idle.png"),
    preload("res://assets/sprites/plants/durian_idle.png"),
    preload("res://assets/sprites/plants/kantong_idle.png"),
    preload("res://assets/sprites/plants/kelapa_idle.png")
]
const GHOST_SPRITES := [
    preload("res://assets/sprites/ghosts/pocong_walk.png"),
    preload("res://assets/sprites/ghosts/kuntilanak_walk.png"),
    preload("res://assets/sprites/ghosts/tuyul_walk.png"),
    preload("res://assets/sprites/ghosts/genderuwo_walk.png"),
    preload("res://assets/sprites/ghosts/raja_genderuwo_walk.png")
]

var wave_manager = WaveManagerScript.new()
var tutorial_manager = TutorialManagerScript.new()
var upgrade_manager = UpgradeManagerScript.new()
var tutorial_active := false
var upgrade_currency := 0

func _ready() -> void:
    randomize()
    _load_save()
    upgrade_manager.load_data()
    AudioManager.set_music_enabled(music_on)
    AudioManager.set_sfx_enabled(sound_on)
    set_process(true)

func _process(delta: float) -> void:
    elapsed += delta
    if message_timer > 0:
        message_timer -= delta
    if mode == "playing":
        _update_game(delta)
    queue_redraw()

func _draw() -> void:
    _draw_background()
    if mode == "menu":
        _draw_menu()
    elif mode == "map":
        _draw_map()
    elif mode == "upgrades":
        _draw_upgrades()
    elif mode == "settings":
        _draw_settings()
    elif mode == "playing" or mode == "paused" or mode == "result" or mode == "tutorial":
        _draw_game()
        if mode == "tutorial":
            _draw_tutorial()
        elif mode == "paused":
            _draw_overlay("JEDA", "Ketuk LANJUT untuk kembali bermain")
        elif mode == "result":
            _draw_overlay("MENANG!" if lives > 0 else "PERMAINAN SELESAI", "Skor: %d   •   Level %d" % [score, level])
    if message_timer > 0:
        _panel(Rect2(400, 92, 480, 42), Color("#182a2c"))
        _txt(message, Vector2(640, 120), 18, Color("#ffe6a3"), HORIZONTAL_ALIGNMENT_CENTER)

func _draw_background() -> void:
    draw_rect(Rect2(0,0,1280,720), Color("#142c2b"))
    # layered Indonesian night garden
    for i in range(9):
        var x := float(i) * 165.0
        draw_circle(Vector2(x + 45, 90 + sin(elapsed*0.35+i)*8), 44, Color("#1d4039"))
        draw_circle(Vector2(x + 78, 116), 30, Color("#244b3e"))
    draw_rect(Rect2(0, 520, 1280, 200), Color("#102522"))
    for i in range(26):
        var x := float(i) * 52.0
        draw_line(Vector2(x, 540), Vector2(x+8, 510 - sin(elapsed+i)*7), Color("#376348"), 3)

func _draw_menu() -> void:
    _panel(Rect2(250, 85, 780, 570), Color("#203b36"))
    _txt("TUMBUHAN", Vector2(640, 205), 56, Color("#f6d77a"), HORIZONTAL_ALIGNMENT_CENTER)
    _txt("LAWAN HANTU", Vector2(640, 270), 46, Color("#f5f0df"), HORIZONTAL_ALIGNMENT_CENTER)
    _txt("Pertahanan kebun Nusantara dimulai malam ini", Vector2(640, 316), 18, Color("#b8d2bf"), HORIZONTAL_ALIGNMENT_CENTER)
    _button(Rect2(470, 370, 340, 62), "MULAI BERMAIN", Color("#d89a45"))
    _button(Rect2(470, 448, 340, 54), "PILIH LEVEL", Color("#3d7660"))
    _button(Rect2(470, 516, 160, 48), "PENINGKATAN", Color("#6a7550"))
    _button(Rect2(650, 516, 160, 48), "PENGATURAN", Color("#496b78"))
    _txt("Koin: %d   •   Level terbuka: %d   •   Skor terbaik: %d" % [upgrade_currency, unlocked_level, best_score], Vector2(640, 590), 14, Color("#f6d77a"), HORIZONTAL_ALIGNMENT_CENTER)
    _txt("OFFLINE  •  LANDSCAPE  •  GODOT 4", Vector2(640, 620), 12, Color("#89a89a"), HORIZONTAL_ALIGNMENT_CENTER)

func _draw_map() -> void:
    _panel(Rect2(160, 90, 960, 540), Color("#203b36"))
    _txt("PETA PETUALANGAN", Vector2(640, 155), 34, Color("#f6d77a"), HORIZONTAL_ALIGNMENT_CENTER)
    _txt("Pilih wilayah untuk mempertahankan kebun", Vector2(640, 190), 16, Color("#c1d8c9"), HORIZONTAL_ALIGNMENT_CENTER)
    var names: Array = GameData.LEVEL_NAMES
    for i in range(5):
        var x := 235.0 + float(i%3)*275.0
        var y := 250.0 + float(i/3)*145.0
        var unlocked := i+1 <= unlocked_level
        var c := Color("#c18a43") if unlocked else Color("#46514b")
        _panel(Rect2(x,y,220,100), c)
        _txt("LEVEL %d" % (i+1), Vector2(x+110,y+35), 20, Color("#fff1cb"), HORIZONTAL_ALIGNMENT_CENTER)
        _txt(names[i] if unlocked else "TERKUNCI", Vector2(x+110,y+66), 14, Color("#fff1cb"), HORIZONTAL_ALIGNMENT_CENTER)
    _button(Rect2(500, 535, 280, 54), "KEMBALI", Color("#3d7660"))

func _draw_upgrades() -> void:
    _panel(Rect2(220,130,840,500),Color("#203b36"))
    _txt("BALAI PENINGKATAN",Vector2(640,195),34,Color("#f6d77a"),HORIZONTAL_ALIGNMENT_CENTER)
    _txt("Koin tersedia: %d" % upgrade_currency,Vector2(640,235),18,Color("#f0e4c5"),HORIZONTAL_ALIGNMENT_CENTER)
    var items=[["damage","Daya serang"],["income","Bonus energi"],["durability","Ketahanan"]]
    var rects=[Rect2(360,300,260,70),Rect2(660,300,260,70),Rect2(510,390,260,70)]
    for i in range(items.size()):
        var key:String=items[i][0]
        var lv:int=upgrade_manager.levels[key]
        var price:int=upgrade_manager.cost(key)
        _panel(rects[i],Color("#42664e"))
        _txt(items[i][1],rects[i].get_center()+Vector2(0,-5),18,Color("#fff0ce"),HORIZONTAL_ALIGNMENT_CENTER)
        _txt("Level %d/3  •  %s" % [lv,"MAX" if price<0 else "%d koin" % price],rects[i].get_center()+Vector2(0,22),13,Color("#f6d77a"),HORIZONTAL_ALIGNMENT_CENTER)
    _button(Rect2(500,535,280,54),"KEMBALI",Color("#3d7660"))

func _draw_settings() -> void:
    _panel(Rect2(300,150,680,430),Color("#203b36"))
    _txt("PENGATURAN",Vector2(640,220),36,Color("#f6d77a"),HORIZONTAL_ALIGNMENT_CENTER)
    _txt("Musik latar",Vector2(430,315),22,Color("#f0eadb"))
    _button(Rect2(650,280,190,55),"AKTIF" if music_on else "NONAKTIF",Color("#3d7660") if music_on else Color("#66504b"))
    _txt("Efek suara",Vector2(430,400),22,Color("#f0eadb"))
    _button(Rect2(650,365,190,55),"AKTIF" if sound_on else "NONAKTIF",Color("#3d7660") if sound_on else Color("#66504b"))
    _button(Rect2(500,490,280,55),"KEMBALI",Color("#c18a43"))

func _draw_game() -> void:
    _panel(Rect2(20, 18, 1240, 88), Color("#203b36"))
    _txt("LEVEL %d  •  GELOMBANG %d/3" % [level,wave], Vector2(45, 52), 20, Color("#f4d77a"))
    _txt("☀ %d" % energy, Vector2(420, 52), 21, Color("#ffdc65"))
    _txt("NYAWA %d" % lives, Vector2(545, 52), 18, Color("#ffd2c6"))
    _txt("SKOR %d" % score, Vector2(700, 52), 18, Color("#d6e6d8"))
    _button(Rect2(1080, 30, 150, 48), "JEDA" if mode=="playing" else "LANJUT", Color("#3d7660"))
    for r in range(ROWS):
        for c in range(COLS):
            var rect := Rect2(GRID_X+c*CELL_W, GRID_Y+r*CELL_H, CELL_W-3, CELL_H-3)
            draw_rect(rect, Color("#315b43") if (r+c)%2==0 else Color("#294e3d"))
            draw_rect(rect, Color("#55754d"), false, 1.5)
    for p in plants:
        _draw_plant(p)
    for e in enemies:
        _draw_ghost(e)
    for s in shots:
        draw_circle(s.pos, 7, s.color)
        draw_circle(s.pos, 3, Color("#fff2c4"))
    for p in particles:
        draw_circle(p.pos, max(1.0,p.size), p.color)
    for f in floaters:
        _txt(f.text, f.pos, 15, f.color, HORIZONTAL_ALIGNMENT_CENTER)
    for i in range(GameData.PLANT_DATA.size()):
        var x := 26.0 + i*145.0
        var data: Dictionary = GameData.PLANT_DATA[i]
        var enabled := energy >= int(data.cost)
        _panel(Rect2(x, 635, 132, 70), Color("#315b43") if enabled else Color("#263a34"))
        draw_circle(Vector2(x+25,670), 16, data.color)
        _txt(data.name, Vector2(x+50,662), 14, Color("#fff0ce"))
        _txt("%d ☀" % data.cost, Vector2(x+50,684), 13, Color("#f6d77a"))
        if selected == i:
            draw_rect(Rect2(x,635,132,70), Color("#f6d77a"), false, 3)

func _draw_plant(p: Dictionary) -> void:
    var kind: int = int(p.kind)
    var frame: int = int(floor(elapsed * 7.0 + float(p.anim))) % 6
    var texture: Texture2D = PLANT_SPRITES[kind]
    var source := Rect2(frame * 96, 0, 96, 96)
    var dest := Rect2(p.pos.x - 42, p.pos.y - 43, 84, 84)
    draw_texture_rect_region(texture, dest, source)
    draw_rect(Rect2(p.pos.x-24,p.pos.y+37,48,5),Color("#152a22"))
    draw_rect(Rect2(p.pos.x-24,p.pos.y+37,48*clampf(float(p.hp)/float(p.max_hp),0,1),5),Color("#91d27d"))

func _draw_ghost(e: Dictionary) -> void:
    var ghost_name: String = str(e.get("name","Pocong"))
    var sprite_index := 0
    match ghost_name:
        "Kuntilanak": sprite_index = 1
        "Tuyul": sprite_index = 2
        "Genderuwo": sprite_index = 3
        "Raja Genderuwo": sprite_index = 4
        _: sprite_index = 0
    var frame: int = int(floor(elapsed * 8.0 + float(e.anim))) % 6
    var texture: Texture2D = GHOST_SPRITES[sprite_index]
    var source := Rect2(frame * 96, 0, 96, 96)
    var size: float = 112.0 if sprite_index == 4 else 82.0
    var dest := Rect2(e.pos.x-size/2.0,e.pos.y-size/2.0,size,size)
    draw_texture_rect_region(texture,dest,source)
    draw_rect(Rect2(e.pos.x-24,e.pos.y+size/2.0+2,48,4),Color("#241f27"))
    draw_rect(Rect2(e.pos.x-24,e.pos.y+size/2.0+2,48*clampf(float(e.hp)/float(e.max_hp),0,1),4),Color("#d66a62"))

func _draw_tutorial() -> void:
    draw_rect(Rect2(0,0,1280,720), Color(0,0,0,0.72))
    _panel(Rect2(300,205,680,310), Color("#203b36"))
    var step: Dictionary = tutorial_manager.current()
    _txt("PANDUAN BERMAIN  %d/4" % (tutorial_manager.step+1), Vector2(640,255), 16, Color("#a9d5b4"), HORIZONTAL_ALIGNMENT_CENTER)
    _txt(step.title, Vector2(640,315), 30, Color("#f6d77a"), HORIZONTAL_ALIGNMENT_CENTER)
    _txt(step.body, Vector2(640,365), 18, Color("#f0eadb"), HORIZONTAL_ALIGNMENT_CENTER)
    _button(Rect2(470,420,340,58), "LANJUT" if tutorial_manager.step < 3 else "MULAI BERMAIN", Color("#c18a43"))

func _draw_overlay(title: String, subtitle: String) -> void:
    draw_rect(Rect2(0,0,1280,720), Color(0,0,0,0.62))
    _panel(Rect2(340,220,600,280), Color("#203b36"))
    _txt(title, Vector2(640,305), 42, Color("#f6d77a"), HORIZONTAL_ALIGNMENT_CENTER)
    _txt(subtitle, Vector2(640,355), 18, Color("#e1eadc"), HORIZONTAL_ALIGNMENT_CENTER)
    _button(Rect2(470,405,340,58), "LANJUT" if mode=="paused" else "KEMBALI KE MENU", Color("#c18a43"))

func _panel(rect: Rect2, color: Color) -> void:
    draw_rect(rect, Color("#101d1b"), true, 12)
    draw_rect(rect, color, true, 10)
    draw_rect(rect, Color(1,1,1,0.08), false, 2)

func _button(rect: Rect2, label: String, color: Color) -> void:
    draw_rect(rect, Color("#101d1b"), true, 10)
    draw_rect(rect.grow(-3), color, true, 8)
    _txt(label, rect.get_center()+Vector2(0,7), 18, Color("#fff4dc"), HORIZONTAL_ALIGNMENT_CENTER)

func _txt(value: String, pos: Vector2, size: int, color: Color, align := HORIZONTAL_ALIGNMENT_LEFT) -> void:
    var font := ThemeDB.fallback_font
    draw_string(font, pos, value, align, -1, size, color)

func _update_game(delta: float) -> void:
    wave_timer += delta

    # Spawn hanya sejumlah musuh yang ditetapkan untuk gelombang aktif.
    if wave_manager.has_pending_spawns():
        spawn_timer -= delta
        if spawn_timer <= 0.0:
            _spawn_ghost()
            wave_manager.consume_spawn()
            spawn_timer = maxf(0.8, 3.6 - level * 0.25 - wave * 0.25)

    # Tanaman: iterasi mundur agar aman ketika tanaman dihancurkan.
    for i in range(plants.size() - 1, -1, -1):
        var p: Dictionary = plants[i]
        p.cooldown -= delta
        if p.kind == 0 and p.cooldown <= 0.0:
            energy += 25 + upgrade_manager.income_bonus()
            _float_text("+25", p.pos + Vector2(0, -28), Color("#ffe16c"))
            p.cooldown = GameData.PLANT_DATA[0].rate
        elif p.kind != 0 and p.cooldown <= 0.0:
            var target = _find_target(p)
            if target != null:
                shots.append({
                    "pos": p.pos + Vector2(25, 0),
                    "target": target,
                    "damage": int(float(GameData.PLANT_DATA[p.kind].damage) * upgrade_manager.damage_multiplier()),
                    "speed": 430.0,
                    "color": GameData.PLANT_DATA[p.kind].color,
                    "kind": p.kind
                })
                p.cooldown = GameData.PLANT_DATA[p.kind].rate

    # Proyektil menyimpan Dictionary target, bukan Object Godot.
    for i in range(shots.size() - 1, -1, -1):
        var shot: Dictionary = shots[i]
        var target = shot.get("target")
        if target != null and enemies.has(target):
            var direction: Vector2 = (target.pos - shot.pos).normalized()
            shot.pos += direction * float(shot.speed) * delta
            if shot.pos.distance_to(target.pos) < 16.0:
                _hit_enemy(target, int(shot.damage), int(shot.kind))
                shots.remove_at(i)
        else:
            shots.remove_at(i)

    # Hantu: iterasi mundur supaya penghapusan tidak melewatkan musuh.
    for i in range(enemies.size() - 1, -1, -1):
        var enemy: Dictionary = enemies[i]
        var target_plant = _plant_at(enemy.pos)
        if target_plant != null and enemy.pos.x <= target_plant.pos.x + 30.0:
            target_plant.hp -= float(enemy.damage) * delta * 16.0
            if target_plant.hp <= 0.0:
                var plant_index := plants.find(target_plant)
                if plant_index >= 0:
                    plants.remove_at(plant_index)
                _burst(target_plant.pos, Color("#8bc47b"), 12)
        else:
            var move_speed: float = float(enemy.speed) * (0.45 if enemy.slow > 0.0 else 1.0)
            enemy.pos.x -= move_speed * delta
        enemy.slow = maxf(0.0, float(enemy.slow) - delta)
        if enemy.pos.x < 115.0:
            lives -= int(enemy.damage)
            enemies.remove_at(i)
            if lives <= 0:
                lives = 0
                mode = "result"
                AudioManager.play_sfx("lose")
                _save_progress()
                return

    # Gelombang berikutnya dimulai setelah semua spawn dan musuh gelombang selesai.
    if not wave_manager.has_pending_spawns() and enemies.is_empty():
        if wave < 3:
            wave += 1
            wave_manager.begin_wave(wave)
            spawn_timer = 2.0
            wave_timer = 0.0
            message = "Gelombang %d datang!" % wave
            message_timer = 2.0
        elif not boss_spawned:
            _spawn_boss()
            wave_timer = 0.0
        elif boss_spawned:
            mode = "result"
            AudioManager.play_sfx("win")
            _save_progress()
            return

    # Efek visual.
    for i in range(particles.size() - 1, -1, -1):
        var particle: Dictionary = particles[i]
        particle.pos += particle.vel * delta
        particle.life -= delta
        particle.vel *= 0.97
        if particle.life <= 0.0:
            particles.remove_at(i)

    for i in range(floaters.size() - 1, -1, -1):
        var floater: Dictionary = floaters[i]
        floater.pos.y -= 26.0 * delta
        floater.life -= delta
        if floater.life <= 0.0:
            floaters.remove_at(i)

func _find_target(p: Dictionary):
    var best = null
    var best_x := -INF
    for e in enemies:
        if int(e.row) == int(p.row) and e.pos.x > best_x:
            best = e
            best_x = e.pos.x
    return best

func _plant_at(pos: Vector2):
    for p in plants:
        if int(p.row) == clampi(int((pos.y-GRID_Y)/CELL_H),0,ROWS-1) and abs(pos.x-p.pos.x)<42:
            return p
    return null

func _spawn_ghost() -> void:
    var idx := randi_range(0, min(3, GameData.GHOST_DATA.size()-2))
    if wave == 3 and randf() < 0.35:
        idx = 3
    var d: Dictionary = GameData.GHOST_DATA[idx]
    var row := randi_range(0,ROWS-1)
    var hp := int(d.hp) + level*12 + wave*10
    AudioManager.play_sfx("ghost")
    enemies.append({"pos":Vector2(1200,GRID_Y+row*CELL_H+40),"row":row,"hp":hp,"max_hp":hp,"speed":float(d.speed),"reward":int(d.reward),"color":d.color,"damage":int(d.damage),"radius":18.0 if idx<3 else 27.0,"slow":0.0,"anim":randf()*6.0,"name":d.name})

func _spawn_boss() -> void:
    boss_spawned = true
    var d: Dictionary = GameData.GHOST_DATA[4]
    var row := 2
    var hp := int(d.hp)+level*150
    AudioManager.play_sfx("ghost")
    enemies.append({"pos":Vector2(1200,GRID_Y+row*CELL_H+40),"row":row,"hp":hp,"max_hp":hp,"speed":float(d.speed),"reward":int(d.reward),"color":d.color,"damage":int(d.damage),"radius":42.0,"slow":0.0,"anim":0.0,"name":d.name})
    message = "RAJA GENDERUWO MUNCUL!"
    message_timer = 3.0

func _hit_enemy(e: Dictionary, damage: int, kind: int) -> void:
    if not enemies.has(e):
        return
    e.hp -= damage
    AudioManager.play_sfx("hit")
    if kind == 4:
        e.slow = 2.2
    if kind == 5:
        for i in range(enemies.size() - 1, -1, -1):
            var other: Dictionary = enemies[i]
            if other.row == e.row and absf(other.pos.x - e.pos.x) < 95.0:
                other.hp -= int(float(damage) * 0.65)
                if other.hp <= 0:
                    _defeat_enemy(other)
        _burst(e.pos, Color("#e4a76a"), 18)
    if enemies.has(e) and e.hp <= 0:
        _defeat_enemy(e)

func _defeat_enemy(e: Dictionary) -> void:
    var enemy_index := enemies.find(e)
    if enemy_index < 0:
        return
    energy += 10
    upgrade_currency += 5
    score += int(e.reward)
    _float_text("+%d" % int(e.reward), e.pos, Color("#ffe5a2"))
    _burst(e.pos, e.color, 14)
    enemies.remove_at(enemy_index)

func _burst(pos: Vector2, color: Color, count: int) -> void:
    for i in range(count):
        var angle := randf()*TAU
        var speed := randf_range(35,150)
        particles.append({"pos":pos,"vel":Vector2.RIGHT.rotated(angle)*speed,"life":randf_range(0.25,0.65),"size":randf_range(2,5),"color":color})

func _float_text(value: String, pos: Vector2, color: Color) -> void:
    floaters.append({"text":value,"pos":pos,"life":0.8,"color":color})

func _start_level(n: int) -> void:
    level = n
    tutorial_manager.reset()
    mode = "tutorial" if not tutorial_seen else "playing"
    energy = 180
    lives = 5
    score = 0
    wave = 1
    wave_timer = 0.0
    spawn_timer = 1.0
    wave_manager.start_level(level)
    boss_spawned = false
    selected = -1
    enemies.clear()
    plants.clear()
    shots.clear()
    particles.clear()
    floaters.clear()
    message = "Lindungi kebun dari para hantu!"
    message_timer = 2.5

func _input(event: InputEvent) -> void:
    if event is InputEventScreenTouch and event.pressed:
        _handle_click(event.position)
    elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
        _handle_click(event.position)
    elif event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
        if mode == "playing": mode = "paused"
        elif mode == "paused": mode = "playing"

func _handle_click(pos: Vector2) -> void:
    if mode == "menu":
        if Rect2(470,370,340,62).has_point(pos): _start_level(min(unlocked_level,5))
        elif Rect2(470,448,340,54).has_point(pos): mode = "map"
        elif Rect2(470,516,160,48).has_point(pos): mode = "upgrades"
        elif Rect2(650,516,160,48).has_point(pos): mode = "settings"
    elif mode == "settings":
        if Rect2(650,280,190,55).has_point(pos):
            music_on = not music_on
            AudioManager.set_music_enabled(music_on)
            _save_settings()
        elif Rect2(650,365,190,55).has_point(pos):
            sound_on = not sound_on
            AudioManager.set_sfx_enabled(sound_on)
            _save_settings()
        elif Rect2(500,490,280,55).has_point(pos):
            mode = "menu"
    elif mode == "upgrades":
        if Rect2(470,535,340,54).has_point(pos):
            mode = "menu"
        elif Rect2(360,300,260,70).has_point(pos):
            var remaining := upgrade_manager.buy("damage",upgrade_currency)
            if remaining >= 0:
                upgrade_currency = remaining
                _save_progress()
        elif Rect2(660,300,260,70).has_point(pos):
            var remaining := upgrade_manager.buy("income",upgrade_currency)
            if remaining >= 0:
                upgrade_currency = remaining
                _save_progress()
        elif Rect2(510,390,260,70).has_point(pos):
            var remaining := upgrade_manager.buy("durability",upgrade_currency)
            if remaining >= 0:
                upgrade_currency = remaining
                _save_progress()
    elif mode == "map":
        if Rect2(500,535,280,54).has_point(pos): mode = "menu"; return
        for i in range(5):
            var rect := Rect2(235.0+float(i%3)*275.0,250.0+float(i/3)*145.0,220,100)
            if rect.has_point(pos) and i+1 <= unlocked_level:
                _start_level(i+1); return
    elif mode == "tutorial":
        if Rect2(470,420,340,58).has_point(pos):
            if tutorial_manager.next_step():
                tutorial_active = false
                tutorial_seen = true
                mode = "playing"
                _save_settings()
    elif mode == "playing":
        if Rect2(1080,30,150,48).has_point(pos): mode = "paused"; return
        if pos.y >= 635:
            var idx := int((pos.x-26)/145)
            if idx>=0 and idx<GameData.PLANT_DATA.size() and energy>=GameData.PLANT_DATA[idx].cost:
                selected = idx
            return
        if selected >= 0 and pos.x>=GRID_X and pos.y>=GRID_Y and pos.x<GRID_X+COLS*CELL_W and pos.y<GRID_Y+ROWS*CELL_H:
            var c := int((pos.x-GRID_X)/CELL_W)
            var r := int((pos.y-GRID_Y)/CELL_H)
            var center := Vector2(GRID_X+c*CELL_W+CELL_W/2,GRID_Y+r*CELL_H+CELL_H/2)
            var occupied := false
            for p in plants:
                if p.row==r and p.col==c: occupied=true
            if not occupied and energy>=GameData.PLANT_DATA[selected].cost:
                var d: Dictionary = GameData.PLANT_DATA[selected]
                plants.append({"kind":selected,"row":r,"col":c,"pos":center,"hp":int(float(d.hp)*upgrade_manager.durability_multiplier()),"max_hp":int(float(d.hp)*upgrade_manager.durability_multiplier()),"cooldown":0.5,"anim":randf()*6.0})
                energy -= d.cost
                selected = -1
                AudioManager.play_sfx("plant")
    elif mode == "paused":
        if Rect2(470,405,340,58).has_point(pos):
            mode = "playing"
    elif mode == "result":
        if Rect2(470,405,340,58).has_point(pos):
            mode = "menu"

func _save_progress() -> void:
    # Level baru hanya terbuka setelah kemenangan, bukan saat membeli upgrade.
    if mode == "result" and lives > 0:
        unlocked_level = min(5,max(unlocked_level,level+1))
    best_score = max(best_score,score)
    _write_save()

func _save_settings() -> void:
    _write_save()

func _write_save() -> void:
    var data := {
        "unlocked_level": unlocked_level,
        "best_score": best_score,
        "sound_on": sound_on,
        "music_on": music_on,
        "tutorial_seen": tutorial_seen,
        "upgrade_currency": upgrade_currency
    }
    SaveManagerScript.write_data(SAVE_PATH, data)

func _load_save() -> void:
    var parsed: Dictionary = SaveManagerScript.load_data(SAVE_PATH)
    if parsed.is_empty():
        return
    unlocked_level = clampi(int(parsed.get("unlocked_level", 1)), 1, 5)
    best_score = maxi(0, int(parsed.get("best_score", 0)))
    sound_on = bool(parsed.get("sound_on", true))
    music_on = bool(parsed.get("music_on", true))
    tutorial_seen = bool(parsed.get("tutorial_seen", false))
    upgrade_currency = maxi(0,int(parsed.get("upgrade_currency",0)))
    AudioManager.set_music_enabled(music_on)
    AudioManager.set_sfx_enabled(sound_on)
