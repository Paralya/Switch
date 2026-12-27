
#> switch:prestige/ceremony/subtitle/nothing
#
# @within	switch:prestige/ceremony/step_34
#

execute if score #crowned switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "Il n'en restera rien."]
execute if score #crowned switch.data matches 2..4 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "Il n'en restera rien."]
execute if score #crowned switch.data matches 5.. run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "Il n'en restera rien."]
execute if score #crowned switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "Nothing will remain."]
execute if score #crowned switch.data matches 2..4 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "Nothing will remain."]
execute if score #crowned switch.data matches 5.. run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "Nothing will remain."]

