
#> switch:competitive/shop/notice/limit
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/give_to
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Votre groupe ne peut pas donner autant avant la fin de la prochaine partie.", "color": "#FF3347"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Your group cannot give that much before the end of the next game.", "color": "#FF3347"}}

