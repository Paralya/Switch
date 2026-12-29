
#> switch:prestige/ceremony/subtitle/reaches
#
# @within	switch:prestige/ceremony/step_534
#

execute if score #heroes switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ""}, " atteint le prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 2 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": " et "}, " atteignent le prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 3.. run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ", "}, " atteignent le prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ""}, " reaches prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 2 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": " and "}, " reach prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]
execute if score #heroes switch.data matches 3.. run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ", "}, " reach prestige ", {"score": {"name": "#level", "objective": "switch.data"}, "color": "#FFA600"}]

