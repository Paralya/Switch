
#> switch:prestige/ceremony/subtitle/recap
#
# @within	switch:prestige/ceremony/step_115
#

tellraw @a[scores={switch.lang=0}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.badge", "interpret": true}, " ", {"storage": "switch:prestige", "nbt": "ceremony.name", "interpret": true}, " atteint le prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
tellraw @a[scores={switch.lang=1}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.badge", "interpret": true}, " ", {"storage": "switch:prestige", "nbt": "ceremony.name", "interpret": true}, " reaches prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]

