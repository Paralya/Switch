
#> switch:modes/build_battle/building_time/vote_more_time
#
# @executed	as @a[tag=!detached,scores={switch.temp.theme_vote=1}] & at @s
#
# @within	switch:modes/build_battle/tick [ as @a[tag=!detached,scores={switch.temp.theme_vote=1}] & at @s ]
#

scoreboard players set @s switch.temp.theme_vote -1

# Votes out of the 75% needed, rounded up
execute store result score #votes switch.data if entity @a[tag=!detached,scores={switch.temp.theme_vote=-1}]
execute store result score #votes_max switch.data if entity @a[tag=!detached]
scoreboard players operation #votes_max switch.data *= #3 switch.data
scoreboard players add #votes_max switch.data 3
scoreboard players operation #votes_max switch.data /= #4 switch.data

function switch:modes/build_battle/translations/building_time/vote_more_time
function switch:sounds/vote/cast

