
#> switch:modes/simultaneous_jump/done
#
# @executed	at @s
#
# @within	switch:modes/simultaneous_jump/tick [ at @s ]
#

function switch:modes/_common/place_wool_count_sides

execute unless score #points switch.data matches 5 run scoreboard players set @s switch.temp.streak 0
execute if score #points switch.data matches 5 run scoreboard players add @s switch.temp.streak 1
execute unless score #test_mode switch.data matches 1 if score @s switch.temp.streak matches 2 run advancement grant @s only switch:visible/44
execute if score #points switch.data matches 5 run setblock ~ ~ ~ emerald_block
execute if score #points switch.data matches 5 run function switch:modes/_common/firework

execute if score #points switch.data matches 5 run scoreboard players set #points switch.data 6
execute if score #points switch.data matches 6 run scoreboard players add @s switch.temp.nb_de_a_coudre 1
execute unless score #test_mode switch.data matches 1 if score @s switch.temp.nb_de_a_coudre matches 3 run advancement grant @s only switch:visible/21
function switch:modes/simultaneous_jump/translations/done
scoreboard players operation @s switch.temp.points += #points switch.data

function switch:modes/simultaneous_jump/teleport
execute at @s run playsound entity.player.levelup ambient @s

