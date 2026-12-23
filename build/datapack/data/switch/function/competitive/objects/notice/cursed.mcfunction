
#> switch:competitive/objects/notice/cursed
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_curse
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Le vote de ce joueur est déjà négatif"]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["The vote of this player is already negative"]}]}}

