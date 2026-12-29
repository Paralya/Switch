
#> switch:modes/pillars_of_fortune/tick
#
# @within	switch:modes/pillars_of_fortune/calls/tick
#

scoreboard players add #pillars_of_fortune_ticks switch.data 1

## Death system
execute in switch:game run spawnpoint @a[tag=!detached] 0 70 0
function switch:utils/on_death_run_function {function:"switch:utils/classic_death"}

## Advancements, before the end of the game stops this function from being called
execute unless score #test_mode switch.data matches 1 run advancement grant @a[tag=!detached,scores={switch.temp.kills=3..}] only switch:visible/91
execute unless score #test_mode switch.data matches 1 if score #pillars_of_fortune_seconds switch.data matches 3..12 run advancement grant @a[tag=!detached,scores={switch.temp.deaths=1..}] only switch:visible/90
# A pillar ends at y=141: feet at 140 stand one layer below it, while a slab, a boat or a minecart keeps them a little above
execute if score #pillars_of_fortune_seconds switch.data matches 1.. as @a[tag=!detached,gamemode=survival,tag=!switch.went_below] at @s if entity @s[y=-1000,dy=1139.05] run tag @s add switch.went_below

# Feet at y=314 or more, 5 layers under the highest block of the dimension
execute unless score #test_mode switch.data matches 1 if score #pillars_of_fortune_seconds switch.data matches 1.. as @a[tag=!detached,gamemode=survival] at @s unless entity @s[y=-1000,dy=1313] run advancement grant @s only switch:visible/98

## Don't move and make pillars
execute if score #pillars_of_fortune_seconds switch.data matches ..0 as @a[tag=!detached,gamemode=survival,predicate=!switch:has_vehicle] at @s run ride @s mount @e[tag=switch.pillars_of_fortune,sort=nearest,limit=1]
execute if score #pillars_of_fortune_seconds switch.data matches ..0 at @e[tag=switch.pillars_of_fortune] run fill ~ 110 ~ ~ ~-2 ~ bedrock
execute if score #pillars_of_fortune_seconds switch.data matches ..0 if data storage switch:main {map:"void_desert"} at @e[tag=switch.pillars_of_fortune] run fill ~ 111 ~ ~ ~-2 ~ red_sand
execute if score #pillars_of_fortune_seconds switch.data matches ..0 at @e[tag=switch.pillars_of_fortune] run setblock ~ ~ ~ light

## End game
function switch:modes/_common/count_survivors
execute if score #pillars_of_fortune_seconds switch.data matches 1.. if score #remaining_players switch.data matches ..1 run function switch:modes/pillars_of_fortune/process_end
execute if score #remaining_time switch.data matches ..0 run function switch:modes/pillars_of_fortune/process_end

