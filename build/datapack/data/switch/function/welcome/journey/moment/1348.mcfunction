
#> switch:welcome/journey/moment/1348
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1347_1348
#

execute store result score #welcome_now switch.data run time query gametime
execute unless score #welcome_fly_betray switch.data = #welcome_now switch.data run function switch:welcome/journey/fly_betray
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 1.2

