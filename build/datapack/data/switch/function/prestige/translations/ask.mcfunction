
#> switch:prestige/translations/ask
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/ask
#

# French
tellraw @a[scores={switch.lang=0}] ["", "\n", {"text": "[", "color": "#B8860B"}, {"text": "Prestige", "color": "#FFA600"}, {"text": "]", "color": "#B8860B"}, " ", {"selector": "@s", "color": "#FFA600"}, {"text": " va tout sacrifier pour atteindre le prestige ", "color": "#FFE60A"}, {"nbt": "shown.next_badge", "storage": "switch:prestige", "interpret": true}, {"text": " à la fin de cette partie !", "color": "#FFE60A"}, "\n"]

# English
tellraw @a[scores={switch.lang=1}] ["", "\n", {"text": "[", "color": "#B8860B"}, {"text": "Prestige", "color": "#FFA600"}, {"text": "]", "color": "#B8860B"}, " ", {"selector": "@s", "color": "#FFA600"}, {"text": " is going to sacrifice everything to reach prestige ", "color": "#FFE60A"}, {"nbt": "shown.next_badge", "storage": "switch:prestige", "interpret": true}, {"text": " at the end of this game!", "color": "#FFE60A"}, "\n"]

