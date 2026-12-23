
#> switch:competitive/auction/gems/step
#
# @executed	as @e[tag=switch.auction.gem] & at @s
#
# @within	switch:competitive/auction/gems/tick [ as @e[tag=switch.auction.gem] & at @s ]
#

scoreboard players add @s switch.competitive.orb_age 1
execute if score @s switch.competitive.orb_age matches 1 run return run tp @s -27.5 102.15 -1999.5
execute if score @s switch.competitive.orb_age matches ..9 run return 0
execute if score @s switch.competitive.orb_age matches 10 run return run data merge entity @s {teleport_duration:2}
execute if score #turn switch.competitive matches 0 run tp @s ~ ~ ~ ~-8 ~

