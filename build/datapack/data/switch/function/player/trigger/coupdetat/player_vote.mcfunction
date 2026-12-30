
#> switch:player/trigger/coupdetat/player_vote
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/main
#

# A counted vote is at -1, where trigger/enable leaves it locked: a second click announces nothing
scoreboard players set @s switch.trigger.coupdetat_vote -1

# Votes out of the half of the players, rounded up
execute store result score #votes switch.data if entity @a[scores={switch.trigger.coupdetat_vote=-1},tag=!detached]
execute store result score #votes_max switch.data if entity @a[tag=!detached]
scoreboard players add #votes_max switch.data 1
scoreboard players operation #votes_max switch.data /= #2 switch.data

function switch:player/translations/trigger_coupdetat_player_vote
function switch:sounds/vote/cast

