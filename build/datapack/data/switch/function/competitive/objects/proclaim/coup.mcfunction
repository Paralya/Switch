
#> switch:competitive/objects/proclaim/coup
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/coup/start
#

title @a[tag=!detached] times 4 50 14

title @a[tag=!detached,scores={switch.lang=0}] subtitle ["", {"selector": "@s", "color": "#FFE60A"}, " lance un coup d'État pour ", {"nbt": "coup.display_name_fr", "storage": "switch:competitive", "interpret": true}]
title @a[tag=!detached,scores={switch.lang=0}] title {"text": "COUP D'ÉTAT", "color": "#FF4D5E", "bold": true}

title @a[tag=!detached,scores={switch.lang=1}] subtitle ["", {"selector": "@s", "color": "#FFE60A"}, " starts a coup d'état for ", {"nbt": "coup.display_name_en", "storage": "switch:competitive", "interpret": true}]
title @a[tag=!detached,scores={switch.lang=1}] title {"text": "COUP D'ÉTAT", "color": "#FF4D5E", "bold": true}

