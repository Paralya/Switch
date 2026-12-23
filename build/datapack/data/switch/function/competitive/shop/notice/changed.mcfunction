
#> switch:competitive/shop/notice/changed
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/buy_curse
#			switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#			switch:competitive/shop/buy_boost
#			switch:competitive/shop/buy_halve
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": [{"text": "Le prix vient de changer"}]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": [{"text": "The price has just changed"}]}]}}

