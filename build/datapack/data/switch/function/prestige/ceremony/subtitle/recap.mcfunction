
#> switch:prestige/ceremony/subtitle/recap
#
# @within	switch:prestige/ceremony/subtitle/recap
#			switch:prestige/ceremony/step_115
#

tellraw @a[scores={switch.lang=0}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].badge", "interpret": true, "separator": ", "}, " ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].name", "interpret": true, "separator": ", "}, " atteint le prestige ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].rank", "interpret": false, "separator": ", ", "color": "#FFA600"}]
tellraw @a[scores={switch.lang=1}] ["", {"text": "[Prestige] ", "color": "#FFA600"}, {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].badge", "interpret": true, "separator": ", "}, " ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].name", "interpret": true, "separator": ", "}, " reaches prestige ", {"storage": "switch:prestige", "nbt": "ceremony.heroes[0].rank", "interpret": false, "separator": ", ", "color": "#FFA600"}]

data remove storage switch:prestige ceremony.heroes[0]
execute if data storage switch:prestige ceremony.heroes[0] run function switch:prestige/ceremony/subtitle/recap

