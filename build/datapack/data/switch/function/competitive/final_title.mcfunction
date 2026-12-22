
#> switch:competitive/final_title
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/results [ as @a[tag=!detached] ]
#

execute store result storage switch:competitive temp.group int 1 run scoreboard players get @s switch.competitive.group
function switch:competitive/points/read_total with storage switch:competitive temp
title @s[scores={switch.lang=0,switch.competitive.place=1}] title {"text":"Victoire !","color":"#FFA600","bold":true}
title @s[scores={switch.lang=1,switch.competitive.place=1}] title {"text":"Victory!","color":"#FFA600","bold":true}
title @s[scores={switch.lang=0,switch.competitive.place=2..}] title {"text":"Fin de la session","color":"#00E5FF","bold":true}
title @s[scores={switch.lang=1,switch.competitive.place=2..}] title {"text":"End of the session","color":"#00E5FF","bold":true}
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Votre groupe finit à la place ", {"score": {"name": "@s", "objective": "switch.competitive.place"}, "color": "#FFA600"}, " avec ", {"score": {"name": "#my_total", "objective": "switch.competitive"}, "color": "#FFE60A"}, " points."]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Your group finishes at place ", {"score": {"name": "@s", "objective": "switch.competitive.place"}, "color": "#FFA600"}, " with ", {"score": {"name": "#my_total", "objective": "switch.competitive"}, "color": "#FFE60A"}, " points."]

