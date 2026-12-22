
#> switch:competitive/shop/notice/boosted
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/boost_slot
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Les votes de ce jeu sont déjà doublés.", "color": "#FF3347"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "The votes of this game are already doubled.", "color": "#FF3347"}}

