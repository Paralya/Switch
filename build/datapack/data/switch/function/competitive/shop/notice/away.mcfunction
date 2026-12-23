
#> switch:competitive/shop/notice/away
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_receiver
#			switch:competitive/shop/choose_amount
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": [{"text": "Il n'y a personne à qui donner"}]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": [{"text": "There is nobody to give to"}]}]}}

