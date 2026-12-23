
#> switch:competitive/group/add_latecomer
#
# @executed	as @a
#
# @within	switch:competitive/group/add_by_host [ as @a ]
#

function switch:competitive/group/draw
execute unless score @s switch.competitive.group matches 1.. run return fail
function switch:competitive/group/name_after_players
tag @s remove switch.competitive.spectator
execute unless score #engine_state switch.data matches 3 run return run function switch:player/trigger/attach/real_attach
tag @s add switch.competitive.waiting
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Vous rejoignez la session au prochain vote !"]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "You join the session at the next vote!"]

