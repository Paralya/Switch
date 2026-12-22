
#> switch:competitive/shop/give_to
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/give with storage switch:competitive temp
#
# @args		receiver (unknown)
#

$execute unless data storage switch:competitive members[{group:$(receiver)}] run return fail
execute if score #value switch.competitive matches 0 run scoreboard players set #cost switch.competitive 1
execute if score #value switch.competitive matches 1 run scoreboard players set #cost switch.competitive 2
execute if score #value switch.competitive matches 2 run scoreboard players set #cost switch.competitive 3
execute if score #value switch.competitive matches 3 run scoreboard players set #cost switch.competitive 5
execute if score #value switch.competitive matches 4 run scoreboard players set #cost switch.competitive 10
execute if score #value switch.competitive matches 5 run scoreboard players set #cost switch.competitive 20
function switch:competitive/topaz/read
execute if score #cost switch.competitive > #gift switch.competitive run function switch:competitive/shop/notice/limit
execute if score #cost switch.competitive > #gift switch.competitive run return run function switch:competitive/shop/show_amounts
execute store success score #paid switch.competitive run function switch:competitive/topaz/pay
execute if score #paid switch.competitive matches 0 run function switch:competitive/shop/notice/poor
execute if score #paid switch.competitive matches 0 run return run function switch:competitive/shop/show_amounts
$scoreboard players operation #group_$(receiver) switch.competitive.topaz += #cost switch.competitive
$data modify storage switch:competitive temp.gift set from storage switch:competitive groups.$(receiver)
function switch:competitive/shop/read_giver with storage switch:competitive temp
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " donne ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, " au groupe ", {"nbt": "temp.gift.fr", "storage": "switch:competitive", "interpret": true, "color": "#FFE60A"}, ". Il en reste ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " gives ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, " to the group ", {"nbt": "temp.gift.en", "storage": "switch:competitive", "interpret": true, "color": "#FFE60A"}, ". ", {"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, " left."]
$scoreboard players set #group switch.competitive $(receiver)
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Le groupe ", {"nbt": "temp.giver.fr", "storage": "switch:competitive", "interpret": true, "color": "#FFE60A"}, " vous donne ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "The group ", {"nbt": "temp.giver.en", "storage": "switch:competitive", "interpret": true, "color": "#FFE60A"}, " gives you ", {"score": {"name": "#cost", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 1 1.6
function switch:competitive/shop/show_amounts

