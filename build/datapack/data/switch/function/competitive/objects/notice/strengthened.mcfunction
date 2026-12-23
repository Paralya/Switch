
#> switch:competitive/objects/notice/strengthened
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_double
#			switch:competitive/objects/use_triple
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Votre vote est déjà renforcé"]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Your vote is already strengthened"]}]}}

