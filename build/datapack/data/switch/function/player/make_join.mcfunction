
#> switch:player/make_join
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/joined
#

execute if score #state switch.competitive matches 2.. unless score @s switch.competitive.group matches 1.. run return run function switch:competitive/spectate
execute if score #state switch.competitive matches 1.. unless score #engine_state switch.data matches 3 run return run function switch:competitive/arrive

# Selon l'état du jeu, on exécute les fonctions correspondantes
scoreboard players add @s switch.alive 0
execute if score #engine_state switch.data matches 2 run function switch:engine/voting_time/player_join
execute if score #engine_state switch.data matches 3 run function switch:engine/signals/joined
execute unless score #engine_state switch.data matches 2..3 unless score #ceremony_active switch.data matches 1 run function switch:player/trigger/detach/basic_stuff

