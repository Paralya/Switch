
#> switch:competitive/shop/notice/away
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_victim
#			switch:competitive/shop/choose_receiver
#			switch:competitive/shop/curse
#			switch:competitive/shop/choose_amount
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Ce joueur n'est pas dans la session.", "color": "#FF3347"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "This player is not in the session.", "color": "#FF3347"}}

