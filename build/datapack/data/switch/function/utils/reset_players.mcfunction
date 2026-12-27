
#> switch:utils/reset_players
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:engine/start_state
#			switch:engine/launch_game/launch
#			switch:engine/stop
#

# Attributes
execute as @a[tag=!detached] run function switch:utils/reset_attributes

# Gamemode
execute unless score #set_spec switch.data matches 1 as @a[tag=!detached] run gamemode adventure @s
execute if score #set_spec switch.data matches 1 as @a[tag=!detached] run gamemode spectator @s
scoreboard players reset #set_spec switch.data

# Clear inventory (if /disable, clear only players that doesn't have convention.debug tag)
execute as @a[tag=!detached] run function switch:player/layout/deactivate
execute unless score #disable switch.data matches 1 run clear @a[tag=!detached]
execute if score #disable switch.data matches 1 run clear @a[tag=!detached,tag=!convention.debug]

# The death of the last tick of a game is still to be teleported, which would pull the player out of the map of the next one
tag @a remove switch.to_tp

# Other stuff
execute in switch:game run spawnpoint @a 0 70 0
xp set @a[tag=!detached] 0 levels
xp set @a[tag=!detached] 0 points
effect clear @a[tag=!detached]
function switch:prestige/team/leave_mode
execute as @a run function switch:engine/ambiance/remove

