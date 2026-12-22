
#> switch:competitive/points/report
#
# @executed	as @a[tag=!...]
#
# @within	switch:competitive/intermission [ as @a[tag=!...] ]
#

data modify storage switch:competitive parts_fr set value []
data modify storage switch:competitive parts_en set value []
execute if score @s switch.competitive.rank matches 1.. run data modify storage switch:competitive parts_fr append value [", place ",{score:{name:"@s",objective:"switch.competitive.rank"}}," sur ",{score:{name:"#players",objective:"switch.competitive"}}]
execute if score @s switch.competitive.rank matches 1.. run data modify storage switch:competitive parts_en append value [", place ",{score:{name:"@s",objective:"switch.competitive.rank"}}," of ",{score:{name:"#players",objective:"switch.competitive"}}]
execute if score @s switch.competitive.kills matches 1.. run data modify storage switch:competitive parts_fr append value [", dont ",{score:{name:"@s",objective:"switch.competitive.kills"}}," pour les kills"]
execute if score @s switch.competitive.kills matches 1.. run data modify storage switch:competitive parts_en append value [", ",{score:{name:"@s",objective:"switch.competitive.kills"}}," of them for kills"]
execute unless data storage switch:competitive {played_factor:"1"} run data modify storage switch:competitive parts_fr append value [", points x",{nbt:"played_factor",storage:"switch:competitive",interpret:true}]
execute unless data storage switch:competitive {played_factor:"1"} run data modify storage switch:competitive parts_en append value [", points x",{nbt:"played_factor",storage:"switch:competitive",interpret:true}]
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "+"}, {"score": {"name": "@s", "objective": "switch.competitive.earned"}, "color": "#FFE60A"}, " points", {"nbt": "parts_fr[]", "storage": "switch:competitive", "interpret": true, "separator": "", "color": "#AEBBD0"}, "."]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "+"}, {"score": {"name": "@s", "objective": "switch.competitive.earned"}, "color": "#FFE60A"}, " points", {"nbt": "parts_en[]", "storage": "switch:competitive", "interpret": true, "separator": "", "color": "#AEBBD0"}, "."]

function switch:competitive/topaz/read
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Votre groupe gagne ", {"score": {"name": "@s", "objective": "switch.competitive.topaz"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, " et en a maintenant ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Your group earns ", {"score": {"name": "@s", "objective": "switch.competitive.topaz"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, " and now has ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."]

