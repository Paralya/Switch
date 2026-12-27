
#> switch:prestige/ceremony/subtitle/bonus
#
# @within	switch:prestige/ceremony/step_101
#

execute if score #crowned switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"score": {"name": "#level_bonus", "objective": "switch.data"}, "color": "#FFA600"}, " % de saphirs, pour toujours."]
execute if score #crowned switch.data matches 2..4 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"text": "20", "color": "#FFA600"}, " % de saphirs en plus pour chacun, pour toujours."]
execute if score #crowned switch.data matches 5.. run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"text": "20", "color": "#FFA600"}, " % de saphirs en plus pour chacun, pour toujours."]
execute if score #crowned switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"score": {"name": "#level_bonus", "objective": "switch.data"}, "color": "#FFA600"}, "% Sapphires, forever."]
execute if score #crowned switch.data matches 2..4 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"text": "20", "color": "#FFA600"}, "% more Sapphires for each of them, forever."]
execute if score #crowned switch.data matches 5.. run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"text": "20", "color": "#FFA600"}, "% more Sapphires for each of them, forever."]

