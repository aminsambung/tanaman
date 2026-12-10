extends RefCounted
class_name GameData

const PLANT_DATA := [
    {"name":"Matahari","cost":50,"hp":100,"damage":0,"rate":4.5,"color":Color("#ffd34e"),"desc":"Menghasilkan energi"},
    {"name":"Cabai","cost":100,"hp":90,"damage":32,"rate":1.1,"color":Color("#ef5548"),"desc":"Serangan cepat"},
    {"name":"Bambu","cost":75,"hp":180,"damage":18,"rate":1.7,"color":Color("#69bd72"),"desc":"Penjaga tangguh"},
    {"name":"Durian","cost":125,"hp":240,"damage":48,"rate":2.0,"color":Color("#9bc66c"),"desc":"Tembakan kuat"},
    {"name":"Kantong","cost":100,"hp":120,"damage":10,"rate":2.5,"color":Color("#63c6ad"),"desc":"Memperlambat hantu"},
    {"name":"Kelapa","cost":150,"hp":150,"damage":85,"rate":3.0,"color":Color("#a77a4d"),"desc":"Ledakan area"}
]

const GHOST_DATA := [
    {"name":"Pocong","hp":90,"speed":25.0,"reward":20,"color":Color("#e8e6d8"),"damage":1},
    {"name":"Kuntilanak","hp":70,"speed":39.0,"reward":25,"color":Color("#d8d0e8"),"damage":1},
    {"name":"Tuyul","hp":48,"speed":54.0,"reward":18,"color":Color("#8bd18c"),"damage":1},
    {"name":"Genderuwo","hp":300,"speed":16.0,"reward":70,"color":Color("#8b6254"),"damage":2},
    {"name":"Raja Genderuwo","hp":1250,"speed":11.0,"reward":250,"color":Color("#a94e4e"),"damage":2}
]

const LEVEL_NAMES := [
    "Desa Kabut",
    "Hutan Bambu",
    "Kebun Durian",
    "Bukit Angker",
    "Gerbang Genderuwo"
]
