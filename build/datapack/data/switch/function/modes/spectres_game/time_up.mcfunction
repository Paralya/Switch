
#> switch:modes/spectres_game/time_up
#
# @within	switch:modes/spectres_game/detect_end
#

# The side with the most survivors wins, the spectror counting for neither
execute store result score #visibles_alive switch.data if entity @a[scores={switch.alive=1..},team=switch.temp.visible]
execute store result score #spectres_alive switch.data if entity @a[scores={switch.alive=1..,switch.temp.spectror=0},team=switch.temp.spectre]
scoreboard players set #game_state switch.data 5
execute if score #visibles_alive switch.data > #spectres_alive switch.data run scoreboard players set #game_state switch.data 1
execute if score #visibles_alive switch.data < #spectres_alive switch.data run scoreboard players set #game_state switch.data 2
function switch:modes/spectres_game/translations/time_up

