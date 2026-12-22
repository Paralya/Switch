
#> switch:competitive/shop/notice/frozen
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_receiver
#			switch:competitive/shop/choose_amount
#			switch:competitive/shop/give
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Les dons sont fermés depuis que le classement est caché.", "color": "#FF3347"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Gifts are closed since the ranking is hidden.", "color": "#FF3347"}}

