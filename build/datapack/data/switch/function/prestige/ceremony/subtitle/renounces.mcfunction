
#> switch:prestige/ceremony/subtitle/renounces
#
# @within	switch:prestige/ceremony/step_6
#

execute if score #crowned switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].name", "interpret": true, "separator": ", "}, " renonce à tout."]
execute if score #crowned switch.data matches 2..4 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ", "}, " renoncent à tout."]
execute if score #crowned switch.data matches 5.. run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"score": {"name": "#crowned", "objective": "switch.data"}, "color": "#FFA600"}, " joueurs", " renoncent à tout."]
execute if score #crowned switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].name", "interpret": true, "separator": ", "}, " gives up everything."]
execute if score #crowned switch.data matches 2..4 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ", "}, " give up everything."]
execute if score #crowned switch.data matches 5.. run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"score": {"name": "#crowned", "objective": "switch.data"}, "color": "#FFA600"}, " players", " give up everything."]

