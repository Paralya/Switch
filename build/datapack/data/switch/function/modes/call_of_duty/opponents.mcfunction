
#> switch:modes/call_of_duty/opponents
#
# @within	switch:modes/call_of_duty/second
#

execute store result score #cod_sides switch.data if entity @a[scores={mgs.mp.in_game=1}]
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} store success score #cod_sides switch.data if entity @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}]
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} if entity @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}] run scoreboard players add #cod_sides switch.data 1

execute if score #cod_sides switch.data matches 2.. run scoreboard players set #cod_alone switch.data 0
execute if score #cod_sides switch.data matches 2.. run return run scoreboard players set #cod_opposed switch.data 1

# A game forced with a single side lasts as long as a real one
execute unless score #cod_opposed switch.data matches 1 run return 0
scoreboard players add #cod_alone switch.data 1
execute if score #cod_alone switch.data matches 1 run function switch:modes/call_of_duty/translations/alone
execute if score #cod_alone switch.data matches ..30 run return 0
scoreboard players set #cod_forfeit switch.data 1
function #mgs:multiplayer/host/stop

