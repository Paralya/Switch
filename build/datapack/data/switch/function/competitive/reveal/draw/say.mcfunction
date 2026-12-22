
#> switch:competitive/reveal/draw/say
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/reveal/draw/start [ as @a[tag=!detached] ]
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Égalité, le hasard choisit...", "color": "#FFD24A", "bold": true}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "A tie, luck decides...", "color": "#FFD24A", "bold": true}

