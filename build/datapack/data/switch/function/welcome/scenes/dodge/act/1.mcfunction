
#> switch:welcome/scenes/dodge/act/1
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dodge/act
#

execute if score @s switch.data matches 123..123 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 159..159 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 165..165 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 171..171 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 176..176 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 162..162 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 168..168 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 173..173 run data modify entity @s pose set value "standing"

