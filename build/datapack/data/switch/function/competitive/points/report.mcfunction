
#> switch:competitive/points/report
#
# @executed	as @a[tag=!...]
#
# @within	switch:competitive/intermission [ as @a[tag=!...] ]
#

data modify storage switch:competitive temp.unit set value "points"
execute if score @s switch.competitive.earned matches ..1 run data modify storage switch:competitive temp.unit set value "point"
title @s times 5 50 15
execute if score @s switch.lang matches 0 run title @s subtitle ["et ", {"score": {"name": "@s", "objective": "switch.competitive.topaz"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " pour votre groupe"]
execute if score @s switch.lang matches 1 run title @s subtitle ["and ", {"score": {"name": "@s", "objective": "switch.competitive.topaz"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " for your group"]
title @s title ["", {"text": "", "color": "#FFE60A", "extra": [{"text": "+"}, {"score": {"name": "@s", "objective": "switch.competitive.earned"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}]}]

data modify storage switch:competitive parts_fr set value []
data modify storage switch:competitive parts_en set value []
execute if score @s switch.competitive.rank matches 1.. run data modify storage switch:competitive parts_fr append value [", place ",{score:{name:"@s",objective:"switch.competitive.rank"}}," sur ",{score:{name:"#players",objective:"switch.competitive"}}]
execute if score @s switch.competitive.rank matches 1.. run data modify storage switch:competitive parts_en append value [", place ",{score:{name:"@s",objective:"switch.competitive.rank"}}," of ",{score:{name:"#players",objective:"switch.competitive"}}]
execute if score @s switch.competitive.kills matches 1.. run data modify storage switch:competitive parts_fr append value [", dont ",{score:{name:"@s",objective:"switch.competitive.kills"}}," pour les kills"]
execute if score @s switch.competitive.kills matches 1.. run data modify storage switch:competitive parts_en append value [", ",{score:{name:"@s",objective:"switch.competitive.kills"}}," of them for kills"]
execute unless data storage switch:competitive {played_factor:"1"} run data modify storage switch:competitive parts_fr append value [", points x",{nbt:"played_factor",storage:"switch:competitive",interpret:true}]
execute unless data storage switch:competitive {played_factor:"1"} run data modify storage switch:competitive parts_en append value [", points x",{nbt:"played_factor",storage:"switch:competitive",interpret:true}]
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "+"}, {"score": {"name": "@s", "objective": "switch.competitive.earned"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}, {"nbt": "parts_fr[]", "storage": "switch:competitive", "interpret": true, "separator": "", "color": "#AEBBD0"}]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "+"}, {"score": {"name": "@s", "objective": "switch.competitive.earned"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}, {"nbt": "parts_en[]", "storage": "switch:competitive", "interpret": true, "separator": "", "color": "#AEBBD0"}]

function switch:competitive/topaz/read
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Votre groupe gagne ", {"score": {"name": "@s", "objective": "switch.competitive.topaz"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " et en possède ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Your group earns ", {"score": {"name": "@s", "objective": "switch.competitive.topaz"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " and now has ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]
function switch:competitive/objects/report

