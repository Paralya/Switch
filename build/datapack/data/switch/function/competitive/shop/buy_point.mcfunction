
#> switch:competitive/shop/buy_point
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
function switch:competitive/topaz/read
scoreboard players operation #cost switch.competitive = #price switch.competitive
execute store success score #paid switch.competitive run function switch:competitive/topaz/pay
execute if score #paid switch.competitive matches 0 run function switch:competitive/shop/notice/poor
execute if score #paid switch.competitive matches 0 run return run function switch:competitive/shop/main
function switch:competitive/shop/add_point with storage switch:competitive temp
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "achète 1 point", " pour ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, ". Il en reste ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "buys 1 point", " for ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, ". ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, " left."]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 1 1.4
function switch:competitive/shop/main

