
#> switch:competitive/objects/use_theft_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_theft with storage switch:competitive temp
#
# @args		target (unknown)
#			group (unknown)
#

$execute unless data storage switch:competitive members[{group:$(target)}] run return fail

$scoreboard players operation #stolen switch.competitive = #group_$(target) switch.competitive.points
scoreboard players operation #stolen switch.competitive < #10 switch.data
execute if score #stolen switch.competitive matches ..0 run function switch:competitive/objects/notice/penniless
execute if score #stolen switch.competitive matches ..0 run return run function switch:competitive/objects/main
$scoreboard players operation #group_$(target) switch.competitive.points -= #stolen switch.competitive
$scoreboard players operation #group_$(target) switch.competitive.lost += #stolen switch.competitive
$scoreboard players operation #group_$(group) switch.competitive.points += #stolen switch.competitive
$scoreboard players operation #group_$(group) switch.competitive.taken += #stolen switch.competitive
function switch:competitive/objects/read_names with storage switch:competitive temp
data modify storage switch:competitive temp.deed set value {key:"theft",refund:0b}
data modify storage switch:competitive temp.deed.fr set from storage switch:competitive temp.aimed.fr
data modify storage switch:competitive temp.deed.en set from storage switch:competitive temp.aimed.en
data modify storage switch:competitive temp.deed.target_color set from storage switch:competitive temp.aimed.color
execute store result storage switch:competitive temp.deed.amount int 1 run scoreboard players get #stolen switch.competitive
data modify storage switch:competitive temp.unit set value "points"
execute if score #stolen switch.competitive matches ..1 run data modify storage switch:competitive temp.unit set value "point"
data modify storage switch:competitive temp.deed.unit set from storage switch:competitive temp.unit
function switch:competitive/history/note
function switch:competitive/objects/use_up with storage switch:competitive temp.deed
execute as @a[tag=!detached] run function switch:competitive/objects/proclaim/theft
tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耨","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"nbt": "temp.actor.label_fr", "storage": "switch:competitive", "interpret": true}, " prend ", {"score": {"name": "#stolen", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}, " à ", {"nbt": "temp.aimed.label_fr", "storage": "switch:competitive", "interpret": true}]
tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耨","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"nbt": "temp.actor.label_en", "storage": "switch:competitive", "interpret": true}, " takes ", {"score": {"name": "#stolen", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}, " from ", {"nbt": "temp.aimed.label_en", "storage": "switch:competitive", "interpret": true}]
execute as @a[tag=!detached] at @s run playsound entity.witch.celebrate ambient @s ~ ~ ~ 0.7 1.1
execute as @a[tag=!detached] at @s run playsound item.bundle.remove_one ambient @s ~ ~ ~ 1 0.7

function switch:competitive/board/build
dialog clear @s

