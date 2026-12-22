
#> switch:competitive/shop/notice/closed
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_boosted
#			switch:competitive/shop/choose_halved
#			switch:competitive/shop/choose_victim
#			switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#			switch:competitive/shop/boost
#			switch:competitive/shop/halve
#			switch:competitive/shop/curse
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Ces achats se font pendant un vote.", "color": "#FF3347"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "This is sold during a vote.", "color": "#FF3347"}}

