extends RefCounted
class_name UpgradeManager

const PATH := "user://tlh_upgrades.json"
const COSTS := {"damage": [100,180,280], "income": [120,220,320], "durability": [110,200,300]}
var levels := {"damage":0,"income":0,"durability":0}

func load_data() -> void:
    if not FileAccess.file_exists(PATH):
        return
    var f := FileAccess.open(PATH,FileAccess.READ)
    if f == null:
        return
    var d: Variant = JSON.parse_string(f.get_as_text())
    if d is Dictionary:
        for k in levels:
            levels[k] = clampi(int(d.get(k,0)),0,3)

func save_data() -> void:
    var f := FileAccess.open(PATH,FileAccess.WRITE)
    if f:
        f.store_string(JSON.stringify(levels))

func cost(key: String) -> int:
    var lv := int(levels.get(key,0))
    if lv >= 3:
        return -1
    return COSTS[key][lv]

func buy(key: String, currency: int) -> int:
    var price := cost(key)
    if price < 0 or currency < price:
        return -1
    levels[key] = int(levels[key]) + 1
    save_data()
    return currency-price

func damage_multiplier() -> float:
    return 1.0 + float(levels.damage)*0.12
func income_bonus() -> int:
    return int(levels.income)*5
func durability_multiplier() -> float:
    return 1.0 + float(levels.durability)*0.10
