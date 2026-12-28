
#> switch:modes/protect_the_king/count_kings
#
# @within	switch:modes/protect_the_king/detect_end
#

scoreboard players set #kings switch.data 0
scoreboard players set #red_standing switch.data 0
execute if score #red_king switch.data matches 1 store result score #red_standing switch.data if entity @a[tag=!detached,gamemode=!spectator,team=switch.temp.red_king]
scoreboard players operation #kings switch.data += #red_standing switch.data
scoreboard players set #blue_standing switch.data 0
execute if score #blue_king switch.data matches 1 store result score #blue_standing switch.data if entity @a[tag=!detached,gamemode=!spectator,team=switch.temp.blue_king]
scoreboard players operation #kings switch.data += #blue_standing switch.data
scoreboard players set #green_standing switch.data 0
execute if score #green_king switch.data matches 1 store result score #green_standing switch.data if entity @a[tag=!detached,gamemode=!spectator,team=switch.temp.green_king]
scoreboard players operation #kings switch.data += #green_standing switch.data
scoreboard players set #yellow_standing switch.data 0
execute if score #yellow_king switch.data matches 1 store result score #yellow_standing switch.data if entity @a[tag=!detached,gamemode=!spectator,team=switch.temp.yellow_king]
scoreboard players operation #kings switch.data += #yellow_standing switch.data

