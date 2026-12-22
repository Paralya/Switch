
#> switch:competitive/group/add_by_host
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

scoreboard players remove #value switch.competitive 300000
execute as @a if score @s switch.id = #value switch.competitive unless score @s switch.competitive.group matches 1.. run function switch:competitive/group/add_latecomer
scoreboard players set #group switch.competitive 1
execute as @a if score @s switch.id = #value switch.competitive unless score @s switch.competitive.group matches 1.. run scoreboard players set #group switch.competitive 0
execute if score #group switch.competitive matches 0 run return run function switch:competitive/group/refuse_latecomer
execute if score #state switch.competitive matches 2 if score #engine_state switch.data matches 2 run function switch:competitive/board/build
function switch:competitive/dialog/players/main

