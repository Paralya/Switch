
#> switch:competitive/request/wait
#
# @executed	as @a[tag=!detached,scores={switch.competitive.ask_ticks=1..}]
#
# @within	switch:competitive/tick [ as @a[tag=!detached,scores={switch.competitive.ask_ticks=1..}] ]
#

scoreboard players remove @s switch.competitive.ask_ticks 1
execute if score @s switch.competitive.ask_ticks matches 1.. run return 0
execute if score @s switch.lang matches 0 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Personne n'a répondu à votre demande"]}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Nobody answered your request"]}]}
function switch:competitive/request/end

