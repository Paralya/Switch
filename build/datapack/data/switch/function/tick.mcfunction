
#> switch:tick
#
# @within	switch:v2.1.0/tick
#

# Last death timer
scoreboard players operation #deaths switch.community += @a[scores={switch.death=1..}] switch.death
scoreboard players set @a[scores={switch.death=1..}] switch.last_death 0
scoreboard players set @a[scores={switch.death=1..}] switch.death 0

## Timer and tick related
scoreboard players add #tick switch.data 1
scoreboard players set #players_in_lobby switch.data 0
execute as @a[sort=random] at @s run function switch:player/tick

# Fire the per-second logic from the wall clock (lag resistant): fire once whenever another whole
# second of real time has elapsed (at most one catch-up second per tick). The 20-tick rule is only
# a safety fallback so nothing ever freezes if the /stopwatch command is unavailable.
execute store result score #now_secs switch.data run stopwatch query switch:game_clock 1

# The clock runs on while an empty server is paused: past a minute late, those seconds are skipped, not caught up
scoreboard players operation #late_secs switch.data = #now_secs switch.data
scoreboard players operation #late_secs switch.data -= #clock_secs switch.data
execute if score #late_secs switch.data matches 60.. run scoreboard players operation #clock_secs switch.data = #now_secs switch.data
execute if score #now_secs switch.data > #clock_secs switch.data run function switch:second
execute if score #tick switch.data matches 20.. run function switch:second

# Engine : games ticks, start, stop
execute if score #intro_active switch.data matches 1 run function switch:engine/launch_game/intro/tick
execute if score #engine_state switch.data matches 3 run function switch:engine/signals/tick
execute if score #ceremony_active switch.data matches 1 run function switch:prestige/ceremony/main
execute if score #engine_state switch.data matches 0 unless score #state switch.competitive matches 1.. unless score #ceremony_active switch.data matches 1 if entity @a[tag=switch.prestige.pending] run function switch:prestige/ceremony/start
execute if score #engine_state switch.data matches 0 unless score #ceremony_active switch.data matches 1 if entity @a[tag=!detached] run function switch:engine/start
execute unless score #engine_state switch.data matches 0 unless entity @a[tag=!detached] run function switch:engine/stop
execute if score #state switch.competitive matches 1.. run function switch:competitive/tick

# Cut Clean support
execute if score #cut_clean switch.data matches 1 as @e[type=item,tag=!switch.cut_clean,nbt={Age:2s}] run function switch:cut_clean

# Kill players out of the map, including those riding a boat
execute if score #engine_state switch.data matches 3 as @a[tag=!detached,gamemode=!spectator,gamemode=!creative] at @s if block ~ ~-1 ~ barrier if block ~ ~-2 ~ #switch:out_of_map run function switch:player/kill_out_of_map
execute if score #engine_state switch.data matches 3 as @a[tag=!detached,gamemode=!spectator,gamemode=!creative] at @s if block ~ ~-1 ~ barrier if block ~ ~ ~ #switch:out_of_map run function switch:player/kill_out_of_map
execute if score #engine_state switch.data matches 3 as @e[type=#minecraft:boat] at @s if block ~ ~-1 ~ barrier if block ~ ~-2 ~ #switch:out_of_map on passengers if entity @s[type=player,tag=!detached,gamemode=!spectator,gamemode=!creative] run function switch:player/kill_out_of_map
execute if score #engine_state switch.data matches 3 as @e[type=#minecraft:boat] at @s if block ~ ~-1 ~ barrier if block ~ ~ ~ #switch:out_of_map on passengers if entity @s[type=player,tag=!detached,gamemode=!spectator,gamemode=!creative] run function switch:player/kill_out_of_map

# Right click reset
scoreboard players reset @a switch.right_click

# Spectral arrow fix in lobby
execute as @e[type=spectral_arrow,x=26,y=80,z=93,distance=..10,nbt=!{pickup:0b}] run data modify entity @s pickup set value 0b

# Lobby tick
execute in minecraft:overworld positioned 0 69 0 run function switch:lobby/tick

## Profiling
#execute as Stoupy51 run function switch:devtools/profiling/start

execute if score #welcome_open switch.data matches 1.. run function switch:welcome/tick

