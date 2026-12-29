
#> switch:prestige/ceremony/subtitle/restarts
#
# @within	switch:prestige/ceremony/step_367
#

execute if score #heroes switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "Tout repart de zéro."]
execute if score #heroes switch.data matches 2 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "Tout repart de zéro."]
execute if score #heroes switch.data matches 3.. run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "Tout repart de zéro."]
execute if score #heroes switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "Everything starts over."]
execute if score #heroes switch.data matches 2 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "Everything starts over."]
execute if score #heroes switch.data matches 3.. run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "Everything starts over."]

