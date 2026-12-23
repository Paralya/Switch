
#> switch:competitive/objects/proclaim/coup
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/objects/coup/start [ as @a[tag=!detached] ]
#

title @s times 4 50 14
execute if score @s switch.lang matches 0 run title @s subtitle ["", {"selector": "@s", "color": "#FFE60A"}, " lance un coup d'État pour ", {"nbt": "coup.display_name_fr", "storage": "switch:competitive", "interpret": true}]
execute if score @s switch.lang matches 1 run title @s subtitle ["", {"selector": "@s", "color": "#FFE60A"}, " starts a coup d'état for ", {"nbt": "coup.display_name_en", "storage": "switch:competitive", "interpret": true}]
execute if score @s switch.lang matches 0 run title @s title {"text": "COUP D'ÉTAT", "color": "#FF4D5E", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "COUP D'ÉTAT", "color": "#FF4D5E", "bold": true}

