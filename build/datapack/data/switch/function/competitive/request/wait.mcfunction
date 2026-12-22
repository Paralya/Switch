
#> switch:competitive/request/wait
#
# @executed	as @a[tag=!detached,scores={switch.competitive.ask_ticks=1..}]
#
# @within	switch:competitive/tick [ as @a[tag=!detached,scores={switch.competitive.ask_ticks=1..}] ]
#

scoreboard players remove @s switch.competitive.ask_ticks 1
execute if score @s switch.competitive.ask_ticks matches 1.. run return 0
execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Personne n'a répondu à votre demande", "color": "#FF3347"}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "Nobody answered your request", "color": "#FF3347"}
function switch:competitive/request/end

