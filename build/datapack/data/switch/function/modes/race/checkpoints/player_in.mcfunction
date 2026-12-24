
#> switch:modes/race/checkpoints/player_in
#
# @executed	as @a[tag=!detached,gamemode=!spectator,distance=..20,predicate=switch:has_same_checkpoint]
#
# @within	switch:modes/race/checkpoints/check_player_pos
#

# Switch to next checkpoint
scoreboard players add @s switch.checkpoint 1
scoreboard players add @s switch.temp.checkpoint 1
scoreboard players operation @s switch.checkpoint %= #modulo switch.data
execute if score @s switch.checkpoint matches 0 run scoreboard players add @s switch.lap 1
execute if score @s switch.checkpoint matches 0 unless score @s switch.lap > #total_laps switch.data run scoreboard players operation @s switch.temp.pos_on_last_lap = @s switch.temp.pv_classement

# Playsounds & messages
execute if score @s switch.checkpoint matches 0 at @e[limit=2] at @s run playsound item.goat_horn.sound.1 ambient @s ^ ^ ^10 100 1 1
function switch:modes/race/translations/checkpoints_player_in
execute unless score @s switch.checkpoint matches 0 at @s run playsound entity.player.levelup ambient @s ^ ^ ^10 100 2 1
execute if score @s switch.checkpoint matches 0 if score @s switch.lap > #total_laps switch.data run function switch:modes/race/complete

# Checkpoint remember
function switch:modes/race/checkpoints/remember/main

# In a competitive session played in groups, a teammate drives on
execute if score #squads switch.competitive matches 1 if score @s switch.alive matches 1 run function switch:modes/race/turn/give

