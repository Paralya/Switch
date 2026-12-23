
#> switch:competitive/objects/use_triple
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/play
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
function switch:competitive/shop/is_voting
execute if score #voting switch.competitive matches 0 run function switch:competitive/objects/notice/closed
execute if score #voting switch.competitive matches 0 run return run function switch:competitive/objects/main
function switch:competitive/objects/read
execute unless score #own_triple switch.competitive matches 1.. run function switch:competitive/objects/notice/none
execute unless score #own_triple switch.competitive matches 1.. run return run function switch:competitive/objects/main
execute if score @s switch.competitive.extra matches 1.. run function switch:competitive/objects/notice/strengthened
execute if score @s switch.competitive.extra matches 1.. run return run function switch:competitive/objects/main
scoreboard players set @s switch.competitive.extra 2
data modify storage switch:competitive temp.deed set value {key:"triple",refund:1b}
function switch:competitive/history/note
function switch:competitive/objects/use_up with storage switch:competitive temp.deed
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耩","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", {"text": "triple son vote"}]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耩","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", {"text": "triples their own vote"}]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.enchantment_table.use ambient @s ~ ~ ~ 0.5 1.3
dialog clear @s

