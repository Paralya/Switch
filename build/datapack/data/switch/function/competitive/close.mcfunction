
#> switch:competitive/close
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 1.. run return fail
scoreboard players set #state switch.competitive 0
dialog clear @a
function switch:competitive/auction/clear
scoreboard players set #coup_active switch.data 0
function switch:competitive/board/clear
execute in switch:game run forceload remove -16 -2048 15 -1985
execute in switch:game run forceload remove 16 -2016 63 -1985
execute in switch:game run forceload remove -48 -2016 -17 -1985
function switch:competitive/stalls/clear
tag @a remove switch.competitive.waiting
tag @a remove switch.competitive.host
execute as @a[tag=switch.competitive.spectator,tag=detached,gamemode=spectator] run function switch:player/trigger/detach/basic_stuff
tag @a remove switch.competitive.spectator
execute in switch:game run function switch:engine/stop
function switch:maps/survival/competitive_palace/regenerate
tellraw @a[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "La session compétitive est fermée."]
tellraw @a[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "The competitive session is closed."]

