
#> switch:competitive/objects/notice/closed
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/choose_curse
#			switch:competitive/objects/choose_boost
#			switch:competitive/objects/choose_halve
#			switch:competitive/objects/choose_immunity
#			switch:competitive/objects/choose_theft
#			switch:competitive/objects/choose_hex
#			switch:competitive/objects/choose_coup
#			switch:competitive/objects/use_double
#			switch:competitive/objects/use_triple
#			switch:competitive/objects/use_boost
#			switch:competitive/objects/use_halve
#			switch:competitive/objects/use_immunity
#			switch:competitive/objects/use_curse
#			switch:competitive/objects/use_theft
#			switch:competitive/objects/use_hex
#			switch:competitive/objects/use_blessing
#			switch:competitive/objects/coup/choose
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Ça s'utilise pendant un vote"]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["This is used during a vote"]}]}}

