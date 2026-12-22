
#> switch:competitive/shop/notice/changed
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#			switch:competitive/shop/boost_slot
#			switch:competitive/shop/halve_slot
#			switch:competitive/shop/curse
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Le prix vient de changer.", "color": "#FF3347"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "The price has just changed.", "color": "#FF3347"}}

