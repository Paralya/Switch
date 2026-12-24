
#> switch:competitive/points/tick
#
# @within	switch:engine/signals/tick
#

execute if score #captured switch.competitive matches 1 run return 0
execute if score #process_end switch.data matches 1.. run return run function switch:competitive/points/capture
execute if score #squads switch.competitive matches 1 run function switch:competitive/squads/tick

# switch.competitive.out is the tick a player last became a spectator, 0 while they play: the intro and a lost life make them one for a while.
# In MLG à Coudre everyone but the jumper is a spectator, so only the lives count
execute if data storage switch:main {current_game:"mlg_a_coudre"} run return run function switch:competitive/points/track_lives
scoreboard players set @a[tag=!detached,gamemode=!spectator,scores={switch.competitive.out=1..}] switch.competitive.out 0
scoreboard players operation @a[tag=!detached,gamemode=spectator,scores={switch.competitive.out=0}] switch.competitive.out = #game_ticks switch.data

