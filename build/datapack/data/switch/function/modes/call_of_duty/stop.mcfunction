
#> switch:modes/call_of_duty/stop
#
# @within	switch:modes/call_of_duty/calls/stop
#

scoreboard players set #cod_playing switch.data 0
function #mgs:multiplayer/host/stop
dialog clear @a[tag=!detached]
function switch:utils/reset_gamerules
scoreboard objectives setdisplay list switch.stats.wins
execute as @a[tag=!detached] run gamemode spectator @s

