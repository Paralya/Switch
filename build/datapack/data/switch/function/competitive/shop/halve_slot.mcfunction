
#> switch:competitive/shop/halve_slot
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/halve with storage switch:competitive temp
#
# @args		slot (unknown)
#

$scoreboard players operation #taken switch.competitive = #halve_$(slot) switch.competitive
execute if score #taken switch.competitive matches 1 run function switch:competitive/shop/notice/halved
execute if score #taken switch.competitive matches 1 run return run function switch:competitive/shop/main
execute unless score @s switch.competitive.seen_halve = #price_halve switch.competitive run function switch:competitive/shop/notice/changed
execute unless score @s switch.competitive.seen_halve = #price_halve switch.competitive run return run function switch:competitive/shop/main
scoreboard players operation #cost switch.competitive = #price_halve switch.competitive
execute store success score #paid switch.competitive run function switch:competitive/topaz/pay
execute if score #paid switch.competitive matches 0 run function switch:competitive/shop/notice/poor
execute if score #paid switch.competitive matches 0 run return run function switch:competitive/shop/main
scoreboard players add #price_halve switch.competitive 4
function switch:competitive/stalls/show_prices
$scoreboard players set #halve_$(slot) switch.competitive 1
scoreboard players remove #value switch.competitive 1
execute store result storage switch:competitive temp.index int 1 run scoreboard players get #value switch.competitive
function switch:competitive/shop/read_game with storage switch:competitive temp
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "divise par 2 les votes de ", {"nbt": "selections[-1].display_name_fr", "storage": "switch:competitive", "interpret": true}, " pour ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, ". Il en reste ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " ", "halves the votes of ", {"nbt": "selections[-1].display_name_en", "storage": "switch:competitive", "interpret": true}, " for ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, ". ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, " left."]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 1 1.4
function switch:competitive/shop/main

