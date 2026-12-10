extends RefCounted
class_name TutorialManager

const STEPS := [
    {"title":"KUMPULKAN ENERGI","body":"Tanaman Matahari menghasilkan energi. Gunakan energi untuk menanam pertahanan."},
    {"title":"ATUR PERTAHANAN","body":"Pilih kartu tanaman, lalu ketuk petak kosong untuk menempatkannya."},
    {"title":"HADAPI GELOMBANG","body":"Lindungi sisi kiri kebun. Hantu yang lolos akan mengurangi nyawa."},
    {"title":"KALAHKAN RAJA HANTU","body":"Selesaikan tiga gelombang untuk memancing boss. Kombinasikan tanaman sesuai kebutuhan."}
]
var step := 0
func current() -> Dictionary:
    return STEPS[clampi(step,0,STEPS.size()-1)]
func next_step() -> bool:
    step += 1
    return step >= STEPS.size()
func reset() -> void:
    step = 0
