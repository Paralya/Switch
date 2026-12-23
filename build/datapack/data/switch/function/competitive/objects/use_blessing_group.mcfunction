
#> switch:competitive/objects/use_blessing_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_blessing with storage switch:competitive temp
#
# @args		group (unknown)
#

$scoreboard players set #group_$(group) switch.competitive.blessed 3
$data modify storage switch:competitive temp.actor set from storage switch:competitive groups.$(group)
data modify storage switch:competitive temp.deed set value {key:"blessing",refund:0b}
function switch:competitive/history/note
function switch:competitive/objects/use_up with storage switch:competitive temp.deed
execute as @a[tag=!detached] run function switch:competitive/objects/proclaim/blessing
tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耪","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"nbt": "temp.actor.label_fr", "storage": "switch:competitive", "interpret": true}, " : points x1.5 pendant 3 parties"]
tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耪","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"nbt": "temp.actor.label_en", "storage": "switch:competitive", "interpret": true}, ": points x1.5 for 3 games"]
execute as @a[tag=!detached] at @s run playsound item.totem.use ambient @s ~ ~ ~ 0.4 1.3
execute as @a[tag=!detached] at @s run playsound block.beacon.power_select ambient @s ~ ~ ~ 0.7 1.4
function switch:competitive/board/build
dialog clear @s

