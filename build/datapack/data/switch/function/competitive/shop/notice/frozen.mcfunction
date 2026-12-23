
#> switch:competitive/shop/notice/frozen
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_receiver
#			switch:competitive/shop/choose_amount
#			switch:competitive/shop/give
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": [{"text": "Les dons sont fermés depuis que le classement est caché"}]}]}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.notice set value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": [{"text": "Gifts are closed since the ranking is hidden"}]}]}}

