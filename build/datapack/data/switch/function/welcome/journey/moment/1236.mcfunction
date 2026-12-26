
#> switch:welcome/journey/moment/1236
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1235_1236
#

execute store result score #welcome_now switch.data run time query gametime
execute unless score #welcome_fly_shoot switch.data = #welcome_now switch.data run function switch:welcome/journey/fly_shoot
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 1.2

