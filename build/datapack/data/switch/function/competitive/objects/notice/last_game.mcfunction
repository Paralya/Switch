
#> switch:competitive/objects/notice/last_game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_immunity
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["C'est le seul jeu qui reste à ce vote"]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["It is the only game left in this vote"]}]}}

