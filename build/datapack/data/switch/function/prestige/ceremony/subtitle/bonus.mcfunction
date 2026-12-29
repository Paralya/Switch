
#> switch:prestige/ceremony/subtitle/bonus
#
# @within	switch:prestige/ceremony/step_559
#			switch:prestige/ceremony/step_568
#

execute if score #heroes switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"score": {"name": "#level_bonus", "objective": "switch.data"}, "color": "#FFA600"}, " % de saphirs, pour toujours."]
execute if score #heroes switch.data matches 2 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"score": {"name": "#level_bonus", "objective": "switch.data"}, "color": "#FFA600"}, " % de saphirs, pour toujours."]
execute if score #heroes switch.data matches 3.. run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"score": {"name": "#level_bonus", "objective": "switch.data"}, "color": "#FFA600"}, " % de saphirs, pour toujours."]
execute if score #heroes switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"score": {"name": "#level_bonus", "objective": "switch.data"}, "color": "#FFA600"}, "% Sapphires, forever."]
execute if score #heroes switch.data matches 2 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"score": {"name": "#level_bonus", "objective": "switch.data"}, "color": "#FFA600"}, "% Sapphires, forever."]
execute if score #heroes switch.data matches 3.. run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "+", {"score": {"name": "#level_bonus", "objective": "switch.data"}, "color": "#FFA600"}, "% Sapphires, forever."]

