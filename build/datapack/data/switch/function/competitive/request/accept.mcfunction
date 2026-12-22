
#> switch:competitive/request/accept
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

scoreboard players remove #value switch.competitive 100000

execute unless score #state switch.competitive matches 1 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
scoreboard players operation #group switch.competitive = @s switch.competitive.group

function switch:competitive/group/count
execute if score #members switch.competitive >= #size switch.competitive run return run function switch:competitive/request/full

scoreboard players set #found switch.competitive 0
execute as @a[tag=!detached] if score @s switch.id = #value switch.competitive if score @s switch.competitive.ask = #group switch.competitive run function switch:competitive/request/welcome
execute if score #found switch.competitive matches 0 run function switch:competitive/request/expired

