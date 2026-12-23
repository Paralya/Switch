
#> switch:competitive/shop/buy_curse
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
execute unless score @s switch.competitive.seen_curse = #price_curse switch.competitive run function switch:competitive/shop/notice/changed
execute unless score @s switch.competitive.seen_curse = #price_curse switch.competitive run return run function switch:competitive/shop/main
scoreboard players operation #cost switch.competitive = #price_curse switch.competitive
execute store success score #paid switch.competitive run function switch:competitive/topaz/pay
execute if score #paid switch.competitive matches 0 run function switch:competitive/shop/notice/poor
execute if score #paid switch.competitive matches 0 run return run function switch:competitive/shop/main
scoreboard players add #price_curse switch.competitive 4
function switch:competitive/stalls/show_prices
function switch:competitive/shop/buy_curse_store with storage switch:competitive temp
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "achète un vote négatif pour ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, "\nIl reste ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " à votre groupe"]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "buys a negative vote for ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, "\nYour group has ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " left"]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 0.35 1.1
function switch:competitive/shop/main
function switch:competitive/shop/buy_curse_aim

