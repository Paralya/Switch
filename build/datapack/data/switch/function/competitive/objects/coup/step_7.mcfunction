
#> switch:competitive/objects/coup/step_7
#
# @within	switch:competitive/objects/coup/tick
#

scoreboard players set #coup_active switch.data 0
function switch:competitive/objects/coup/fight
scoreboard players add #coup_step switch.data 1

