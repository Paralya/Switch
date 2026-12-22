
#> switch:competitive/request/refuse
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

scoreboard players remove #value switch.competitive 400000

execute unless score #state switch.competitive matches 1 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
scoreboard players operation #group switch.competitive = @s switch.competitive.group

scoreboard players set #found switch.competitive 0
execute as @a[tag=!detached] if score @s switch.id = #value switch.competitive if score @s switch.competitive.ask = #group switch.competitive run function switch:competitive/request/turn_down
execute if score #found switch.competitive matches 0 run function switch:competitive/request/expired

