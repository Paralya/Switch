
#> switch:prestige/ceremony/subtitle/reaches
#
# @within	switch:prestige/ceremony/step_89
#

execute if score #crowned switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].name", "interpret": true, "separator": ", "}, " atteint le prestige ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].rank", "interpret": false, "separator": ", ", "color": "#FFA600"}]
execute if score #crowned switch.data matches 2..4 run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "Nouveaux prestiges : ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[].reached", "interpret": true, "separator": ", "}]
execute if score #crowned switch.data matches 5.. run title @a[tag=switch.prestige.seated,scores={switch.lang=0}] actionbar [{"text": "", "font": "switch:subtitle"}, "Nouveaux prestiges : ", {"score": {"name": "#crowned", "objective": "switch.data"}, "color": "#FFA600"}, " joueurs"]
execute if score #crowned switch.data matches 1 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].name", "interpret": true, "separator": ", "}, " reaches prestige ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].rank", "interpret": false, "separator": ", ", "color": "#FFA600"}]
execute if score #crowned switch.data matches 2..4 run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "New prestiges: ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[].reached", "interpret": true, "separator": ", "}]
execute if score #crowned switch.data matches 5.. run title @a[tag=switch.prestige.seated,scores={switch.lang=1}] actionbar [{"text": "", "font": "switch:subtitle"}, "New prestiges: ", {"score": {"name": "#crowned", "objective": "switch.data"}, "color": "#FFA600"}, " players"]

