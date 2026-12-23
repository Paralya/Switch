
#> switch:competitive/objects/notice/unplayable
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/coup/choose
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Ce jeu ne se joue pas à ce nombre de joueurs"]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["This game cannot be played by this number of players"]}]}}

