
#> switch:prestige/ceremony/subtitle/recap
#
# @within	switch:prestige/ceremony/step_573
#			switch:prestige/ceremony/step_579
#

execute if score #heroes switch.data matches 1 run tellraw @a[scores={switch.lang=0}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.badge", "interpret": true}, " ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ""}, " atteint le prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 2 run tellraw @a[scores={switch.lang=0}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.badge", "interpret": true}, " ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": " et "}, " atteignent le prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 3.. run tellraw @a[scores={switch.lang=0}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.badge", "interpret": true}, " ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ", "}, " atteignent le prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 1 run tellraw @a[scores={switch.lang=1}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.badge", "interpret": true}, " ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ""}, " reaches prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 2 run tellraw @a[scores={switch.lang=1}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.badge", "interpret": true}, " ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": " and "}, " reach prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 3.. run tellraw @a[scores={switch.lang=1}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.badge", "interpret": true}, " ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ", "}, " reach prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]

