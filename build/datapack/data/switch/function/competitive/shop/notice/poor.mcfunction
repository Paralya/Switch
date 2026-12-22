
#> switch:competitive/shop/notice/poor
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/buy_point
#			switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#			switch:competitive/shop/boost_slot
#			switch:competitive/shop/halve_slot
#			switch:competitive/shop/curse
#			switch:competitive/shop/give_to
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Votre groupe n'a pas assez de ", "extra": ["Topaz", {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."], "color": "#FF3347"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Your group does not have enough ", "extra": ["Topaz", {"text": " ", "extra": [{"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]}, "."], "color": "#FF3347"}}

