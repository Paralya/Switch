
#> switch:competitive/objects/use_curse
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
function switch:competitive/shop/is_voting
execute if score #voting switch.competitive matches 0 run function switch:competitive/objects/notice/closed
execute if score #voting switch.competitive matches 0 run return run function switch:competitive/objects/main
function switch:competitive/objects/read
execute unless score #own_curse switch.competitive matches 1.. run function switch:competitive/objects/notice/none
execute unless score #own_curse switch.competitive matches 1.. run return run function switch:competitive/objects/main
scoreboard players remove #value switch.competitive 600000
tag @a remove switch.competitive.victim
execute as @a[tag=!detached,scores={switch.competitive.group=1..}] if score @s switch.id = #value switch.competitive run tag @s add switch.competitive.victim
execute unless entity @a[tag=switch.competitive.victim] run function switch:competitive/objects/notice/away
execute unless entity @a[tag=switch.competitive.victim] run return run function switch:competitive/objects/main
execute if score @s switch.competitive.group = @a[tag=switch.competitive.victim,limit=1] switch.competitive.group run function switch:competitive/objects/notice/teammate
execute if score @s switch.competitive.group = @a[tag=switch.competitive.victim,limit=1] switch.competitive.group run return run function switch:competitive/objects/main
execute if entity @a[tag=switch.competitive.victim,scores={switch.competitive.cursed=1}] run function switch:competitive/objects/notice/cursed
execute if entity @a[tag=switch.competitive.victim,scores={switch.competitive.cursed=1}] run return run function switch:competitive/objects/main
scoreboard players set @a[tag=switch.competitive.victim] switch.competitive.cursed 1
execute as @a[tag=switch.competitive.victim] run function switch:competitive/objects/read_player
data modify storage switch:competitive temp.deed set value {key:"curse",refund:1b}
data modify storage switch:competitive temp.deed.fr set from storage switch:competitive temp.aimed.fr
data modify storage switch:competitive temp.deed.en set from storage switch:competitive temp.aimed.en
data modify storage switch:competitive temp.deed.target_color set from storage switch:competitive temp.aimed.color
function switch:competitive/history/note
function switch:competitive/objects/use_up with storage switch:competitive temp.deed
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耤","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", {"text": "rend négatif le vote de "}, {"nbt": "temp.aimed.fr", "storage": "switch:competitive", "interpret": true, "color": "#FFE60A"}]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耤","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", {"text": "turns the vote of "}, {"nbt": "temp.aimed.en", "storage": "switch:competitive", "interpret": true, "color": "#FFE60A"}, {"text": " negative"}]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.enchantment_table.use ambient @s ~ ~ ~ 0.5 1.3
dialog clear @s

