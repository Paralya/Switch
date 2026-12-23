
#> switch:competitive/objects/notice/alone
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/choose_curse
#			switch:competitive/objects/choose_theft
#			switch:competitive/objects/choose_hex
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Il n'y a pas d'autre groupe"]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["There is no other group"]}]}}

