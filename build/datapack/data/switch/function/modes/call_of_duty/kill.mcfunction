
#> switch:modes/call_of_duty/kill
#
# @within	#mgs:signals/on_kill
#

execute unless score #cod_playing switch.data matches 1 run return fail
execute unless entity @a[tag=mgs.temp_victim] run return fail
execute if score #mp_kill_vanilla mgs.data matches 1 run return fail
scoreboard players add @s switch.kill 1
scoreboard players add @s switch.stats.kills 1

