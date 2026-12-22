
#> switch:competitive/shop/curse
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
function switch:competitive/shop/is_voting
execute if score #voting switch.competitive matches 0 run function switch:competitive/shop/notice/closed
execute if score #voting switch.competitive matches 0 run return run function switch:competitive/shop/main
scoreboard players remove #value switch.competitive 600000
tag @a remove switch.competitive.victim
execute as @a[tag=!detached,scores={switch.competitive.group=1..}] if score @s switch.id = #value switch.competitive run tag @s add switch.competitive.victim
execute unless entity @a[tag=switch.competitive.victim] run function switch:competitive/shop/notice/away
execute unless entity @a[tag=switch.competitive.victim] run return run function switch:competitive/shop/main
execute if score @s switch.competitive.group = @p[tag=switch.competitive.victim] switch.competitive.group run return fail
execute if entity @a[tag=switch.competitive.victim,scores={switch.competitive.cursed=1}] run function switch:competitive/shop/notice/cursed
execute if entity @a[tag=switch.competitive.victim,scores={switch.competitive.cursed=1}] run return run function switch:competitive/shop/main
execute unless score @s switch.competitive.seen_curse = #price_curse switch.competitive run function switch:competitive/shop/notice/changed
execute unless score @s switch.competitive.seen_curse = #price_curse switch.competitive run return run function switch:competitive/shop/main
scoreboard players operation #cost switch.competitive = #price_curse switch.competitive
execute store success score #paid switch.competitive run function switch:competitive/topaz/pay
execute if score #paid switch.competitive matches 0 run function switch:competitive/shop/notice/poor
execute if score #paid switch.competitive matches 0 run return run function switch:competitive/shop/main
scoreboard players add #price_curse switch.competitive 4
function switch:competitive/stalls/show_prices
scoreboard players set @a[tag=switch.competitive.victim] switch.competitive.cursed 1
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "rend négatif le vote de ", {"selector": "@a[tag=switch.competitive.victim]", "color": "#FF3347"}, " pour ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, ". Il en reste ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "turns the vote of ", {"selector": "@a[tag=switch.competitive.victim]", "color": "#FF3347"}, " negative", " for ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, ". ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, " left."]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 1 1.4
function switch:competitive/shop/main

