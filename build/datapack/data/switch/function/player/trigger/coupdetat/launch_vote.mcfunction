
#> switch:player/trigger/coupdetat/launch_vote
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/coupdetat/action with storage switch:temp input
#
# @args		index_hundred (int)
#

# Extract the wanted minigame by using the index_hundred
$data modify storage switch:main coupdetat set from storage switch:main minigames[{index_hundred:$(index_hundred)}]

# Set up score vote
scoreboard objectives remove switch.trigger.coupdetat_vote
scoreboard objectives add switch.trigger.coupdetat_vote trigger
scoreboard players enable @a[tag=!detached] switch.trigger.coupdetat_vote
scoreboard players set #coupdetat switch.data 1

# Remove 100 sapphires from the player
function switch:engine/spend_money {amount:100}
function switch:stats/util_update_player

# Tag player to indicate they are in a coup d'état
tag @a remove switch.coupdetat
tag @s add switch.coupdetat

# Ask players to support the coup d'état
function switch:player/translations/trigger_coupdetat_launch_vote

