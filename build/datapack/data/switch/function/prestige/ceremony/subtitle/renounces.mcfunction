
#> switch:prestige/ceremony/subtitle/renounces
#
# @within	switch:prestige/ceremony/step_96
#

execute if score #heroes switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ""}, " renonce à tout."]
execute if score #heroes switch.data matches 2 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": " et "}, " renoncent à tout."]
execute if score #heroes switch.data matches 3.. run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ", "}, " renoncent à tout."]
execute if score #heroes switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ""}, " gives up everything."]
execute if score #heroes switch.data matches 2 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": " and "}, " give up everything."]
execute if score #heroes switch.data matches 3.. run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[].name", "interpret": true, "separator": ", "}, " give up everything."]

