
#> switch:player/game_left/build_battle
#
# @executed	in minecraft:overworld & positioned 0 69 0
#
# @within	switch:player/game_left/clock
#

execute if score #build_battle_state switch.data matches 0 run scoreboard players set #secs_left switch.data 300
execute if score #build_battle_state switch.data matches 0 run scoreboard players operation #secs_left switch.data -= #build_battle_seconds switch.data

execute if score #build_battle_state switch.data matches ..1 store result score #to_rate switch.data if entity @a[scores={switch.temp.id=0..}]
execute if score #build_battle_state switch.data matches 2 store result score #to_rate switch.data if entity @a[scores={switch.temp.to_rate=1}]
scoreboard players operation #to_rate switch.data *= #11 switch.data
scoreboard players operation #secs_left switch.data += #to_rate switch.data

