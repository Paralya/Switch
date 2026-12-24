
#> switch:modes/race/finished
#
# @executed	as @a[tag=!detached,gamemode=!spectator,distance=..20,predicate=switch:has_same_checkpoint]
#
# @within	switch:modes/race/complete
#

scoreboard players operation #digit switch.data = #race_ticks switch.data
scoreboard players operation #digit switch.data *= #5 switch.data
scoreboard players operation #digit switch.data %= #100 switch.data

scoreboard players set @s switch.alive 2
execute if score #squads switch.competitive matches 1 run function switch:competitive/squads/turns/finish
function switch:modes/race/translations/finished
function switch:modes/race/record_save with storage switch:main
execute if score #remaining_time switch.data matches 61.. run scoreboard players set #remaining_time switch.data 60
scoreboard players add @s switch.temp.checkpoint 1000000
scoreboard players operation @s switch.temp.checkpoint -= #race_ticks switch.data

tag @s add switch.temp
execute as @e[tag=switch.vehicle,predicate=switch:have_temp_player_passenger] run function switch:utils/safe_kill
kill @e[type=item,distance=0..]
tag @s remove switch.temp

# Advancement
scoreboard players remove @s switch.temp.pos_on_last_lap 5
execute unless score #test_mode switch.data matches 1 unless score #squads switch.competitive matches 1 if score @s switch.temp.pv_classement <= @s switch.temp.pos_on_last_lap run advancement grant @s only switch:visible/20

# Clear people the vote items
clear @a[tag=!detached] warped_fungus_on_a_stick[custom_data~{switch:{vote:true}}]
scoreboard players reset #can_vote switch.data

