
#> switch:competitive/stalls/line/frozen
#
# @executed	as @a[tag=!detached,scores={switch.competitive.looked_at=1..}]
#
# @within	switch:competitive/stalls/line/gift
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Les dons sont fermés depuis que le classement est caché"]}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Gifts are closed since the ranking is hidden"]}]}

