
#> switch:engine/stop
#
# @within	switch:tick
#			switch:engine/disable [ in switch:game ]
#			switch:engine/restart [ in switch:game ]
#			switch:competitive/close [ in switch:game ]
#

execute if score #ceremony_active switch.data matches 1 run function switch:prestige/ceremony/clean
execute if score #finale_active switch.data matches 1 run function switch:competitive/ceremony/clean
execute unless score #engine_state switch.data matches 3 unless score #disable switch.data matches 1 in minecraft:overworld run tp @a[tag=!detached] 0 69 0
scoreboard players set #engine_state switch.data 0
scoreboard players set #cut_clean switch.data 0
scoreboard players set #process_end switch.data 0
scoreboard players set #end_staged switch.data 0
scoreboard players set #end_at switch.data 1
scoreboard players set #end_winners switch.data 0
tag @a remove switch.end_winner

scoreboard players set #set_spec switch.data 1
function switch:utils/reset_players
worldborder set 59999968
worldborder center 0 0
function switch:border/stop
scoreboard objectives setdisplay list switch.stats.wins
scoreboard objectives setdisplay sidebar
scoreboard players reset #disable switch.data
scoreboard players reset * switch.alive
function switch:utils/reset_gamerules

function switch:engine/signals/stop
execute as @a[tag=!detached] run function #cinemalya:v1/stop {with:{restore:false}}
execute as @e[type=!player,tag=!detached,tag=!global.ignore.kill,tag=!smithed.strict] run function switch:utils/safe_kill

# After the mode's own stop, which may unload chunks that the rebuild of the map needs until its end
execute unless score #dont_regenerate switch.data matches 1 unless score #already_regenerated switch.data matches 1 run function switch:maps/regenerate_map
scoreboard players reset #dont_regenerate switch.data

# Update the stats of the minigame
execute if score #test_mode switch.data matches 1.. run return 1
data modify storage switch:main input set value {id:""}
data modify storage switch:main input.id set from storage switch:main current_game
function switch:stats/sort_minigames_stats/update_minigame with storage switch:main input

