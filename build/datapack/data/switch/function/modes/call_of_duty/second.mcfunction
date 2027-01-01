
#> switch:modes/call_of_duty/second
#
# @within	switch:modes/call_of_duty/calls/second
#

execute store result score #remaining_time switch.data run scoreboard players get #mp_timer mgs.data
scoreboard players operation #remaining_time switch.data /= #20 switch.data
execute if data storage mgs:multiplayer game{gamemode:"snd"} run scoreboard players operation #last_time switch.data = #remaining_time switch.data
execute if data storage mgs:multiplayer game{gamemode:"demo"} run scoreboard players operation #last_time switch.data = #remaining_time switch.data

execute if score #cod_playing switch.data matches 1 run function switch:modes/call_of_duty/opponents

