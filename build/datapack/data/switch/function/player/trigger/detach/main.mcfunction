
#> switch:player/trigger/detach/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/joined
#			switch:player/trigger/main
#			switch:competitive/group/remove_by_host [ as @a[tag=!detached] ]
#

# An operator who detaches everybody leaves a new player in the welcome
execute unless score @s switch.lang matches 0.. run return fail

# Finish tutorial
execute if score @s switch.tutorial matches 6 run function switch:player/tutorial/finish

# If in tutorial but not finished, ignore a little
execute unless entity @s[team=switch.tutorial] run tag @s add detached
execute unless entity @s[team=switch.tutorial] run function switch:player/trigger/detach/basic_stuff

# Reset score
scoreboard players set @s switch.trigger.detach 0

