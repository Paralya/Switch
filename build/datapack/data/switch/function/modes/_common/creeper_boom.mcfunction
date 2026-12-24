
#> switch:modes/_common/creeper_boom
#
# @executed	as @e[type=area_effect_cloud] & at @s
#
# @within	switch:modes/creeper_apocalypse/creeper_exploded
#			switch:modes/glassrunner/arrow_explosion
#			switch:modes/glassrunner/apocalypse/tick_player
#			switch:modes/glassrunner/shop/apocalypse_player
#			switch:modes/pitch_creep/tick [ at @e[type=area_effect_cloud,distance=0..] ]
#

execute store result score #now switch.data run time query gametime
execute as @a[tag=!detached,distance=..16] unless score @s switch.next_boom > #now switch.data run function switch:modes/_common/hear_creeper_boom

