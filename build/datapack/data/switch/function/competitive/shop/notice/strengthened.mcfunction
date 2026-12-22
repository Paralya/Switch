
#> switch:competitive/shop/notice/strengthened
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Votre vote est déjà renforcé.", "color": "#FF3347"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Your vote is already strengthened.", "color": "#FF3347"}}

