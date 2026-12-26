
#> switch:welcome/choice/leave
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/wait
#

scoreboard players operation #welcome_left switch.data = #welcome_now switch.data
scoreboard players set @s switch.welcome 999
data modify storage switch:welcome watch.look set from entity @s Rotation
function switch:welcome/choice/watch with storage switch:welcome watch

