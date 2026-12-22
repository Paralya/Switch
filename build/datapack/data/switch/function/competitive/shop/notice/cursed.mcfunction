
#> switch:competitive/shop/notice/cursed
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/curse
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Le vote de ce joueur est déjà négatif.", "color": "#FF3347"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "The vote of this player is already negative.", "color": "#FF3347"}}

