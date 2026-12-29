
#> switch:player/trigger/attach/real_attach
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/attach/main
#			switch:competitive/group/add_latecomer
#			switch:competitive/open
#			switch:competitive/end_wait
#

# An operator who attaches everybody leaves a new player in the welcome
execute unless score @s switch.lang matches 0.. run return fail

# A player of the running game would lose their team and items, and the end of the map intro would still put them back in play
execute if score #engine_state switch.data matches 3 unless entity @s[tag=detached] run return fail

execute if score #state switch.competitive matches 2.. unless entity @s[team=switch.tutorial] unless score @s switch.competitive.group matches 1.. run return run function switch:competitive/spectate
execute unless entity @s[team=switch.tutorial] run tag @s remove detached
execute unless entity @s[team=switch.tutorial] run team leave @s
execute unless entity @s[team=switch.tutorial] run function switch:prestige/team/game
execute unless entity @s[team=switch.tutorial] run function switch:player/practice/disable
execute if score #state switch.competitive matches 1.. unless entity @s[team=switch.tutorial] unless score #engine_state switch.data matches 3 run return run function switch:competitive/arrive

# Selon l'état du jeu, on exécute les fonctions correspondantes
scoreboard players add @s switch.alive 0
execute unless entity @s[team=switch.tutorial] if score #engine_state switch.data matches 0 run function switch:engine/voting_time/player_join
execute unless entity @s[team=switch.tutorial] if score #engine_state switch.data matches 2 run function switch:engine/voting_time/player_join
execute unless entity @s[team=switch.tutorial] if score #engine_state switch.data matches 3 run scoreboard players set #reconnect switch.data 0
execute unless entity @s[team=switch.tutorial] if score #engine_state switch.data matches 3 run function switch:engine/signals/joined

# Check if enough players
execute store result score #nb_attached switch.data if entity @a[tag=!detached]
function switch:player/translations/trigger_attach_real_attach

