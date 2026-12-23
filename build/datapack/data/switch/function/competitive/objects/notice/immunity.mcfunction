
#> switch:competitive/objects/notice/immunity
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_immunity_slot
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Les votes de ce jeu sont déjà annulés"]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["The votes of this game are already cancelled"]}]}}

