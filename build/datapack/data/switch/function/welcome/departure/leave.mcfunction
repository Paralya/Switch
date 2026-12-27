
#> switch:welcome/departure/leave
#
# @executed	as @a[scores={switch.welcome=0..998,switch.welcome.language=10..}] & at @s
#
# @within	switch:welcome/departure/find
#

scoreboard players set @s switch.welcome 999
data modify storage switch:welcome watch.look set from entity @s Rotation
function switch:welcome/departure/watch with storage switch:welcome watch

