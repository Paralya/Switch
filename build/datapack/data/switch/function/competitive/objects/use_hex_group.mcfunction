
#> switch:competitive/objects/use_hex_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_hex with storage switch:competitive temp
#
# @args		target (unknown)
#

$execute unless data storage switch:competitive members[{group:$(target)}] run return fail

$scoreboard players operation #taken switch.competitive = #group_$(target) switch.competitive.hexed
execute if score #taken switch.competitive matches 1.. run function switch:competitive/objects/notice/hexed
execute if score #taken switch.competitive matches 1.. run return run function switch:competitive/objects/main
$scoreboard players set #group_$(target) switch.competitive.hexed 3
function switch:competitive/objects/read_names with storage switch:competitive temp
data modify storage switch:competitive temp.deed set value {key:"hex",refund:0b}
data modify storage switch:competitive temp.deed.fr set from storage switch:competitive temp.aimed.fr
data modify storage switch:competitive temp.deed.en set from storage switch:competitive temp.aimed.en
data modify storage switch:competitive temp.deed.target_color set from storage switch:competitive temp.aimed.color
function switch:competitive/history/note
function switch:competitive/objects/use_up with storage switch:competitive temp.deed
execute as @a[tag=!detached] run function switch:competitive/objects/proclaim/hex
tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耦","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"nbt": "temp.actor.label_fr", "storage": "switch:competitive", "interpret": true}, " maudit ", {"nbt": "temp.aimed.label_fr", "storage": "switch:competitive", "interpret": true}, " pour 3 parties"]
tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耦","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"nbt": "temp.actor.label_en", "storage": "switch:competitive", "interpret": true}, " curses ", {"nbt": "temp.aimed.label_en", "storage": "switch:competitive", "interpret": true}, " for 3 games"]
execute as @a[tag=!detached] at @s run playsound entity.evoker.prepare_wololo ambient @s ~ ~ ~ 0.8 0.6
execute as @a[tag=!detached] at @s run playsound entity.wither.ambient ambient @s ~ ~ ~ 0.35 0.7

function switch:competitive/board/build
dialog clear @s

