
#> switch:welcome/scenes/dodge/act/14
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dodge/act
#

execute if score @s switch.data matches 1356 run data modify entity @s view_range set value 3f
execute if score @s switch.data matches 1356 run particle explosion_emitter 10054.5 132 2026.5 0 0 0 1 1 force @a[distance=..100]
execute if score @s switch.data matches 1356 run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 3.4
execute if score @s switch.data matches 1356..1400 run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute if score @s switch.data matches 1356..1400 run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute if score @s switch.data matches 1356..1400 run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute if score @s switch.data matches 1400 run data modify entity @s view_range set value 0f
execute if score @s switch.data matches 1400 run particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 force @a[distance=..100]
execute if score @s switch.data matches 1400 run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 0.35 1 0.12
execute if score @s switch.data matches 1416 run data modify entity @s view_range set value 3f
execute if score @s switch.data matches 1416 run particle explosion_emitter 10060.5 132 2026.5 0 0 0 1 1 force @a[distance=..100]
execute if score @s switch.data matches 1416 run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 3.4
execute if score @s switch.data matches 1416..1457 run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute if score @s switch.data matches 1416..1457 run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute if score @s switch.data matches 1416..1457 run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute if score @s switch.data matches 1457 run data modify entity @s view_range set value 0f
execute if score @s switch.data matches 1457 run particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 force @a[distance=..100]
execute if score @s switch.data matches 1457 run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 0.35 1 0.12

