
#> switch:welcome/scenes/dodge/act/13
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dodge/act
#

execute if score @s switch.data matches 1230 run data modify entity @s view_range set value 3f
execute if score @s switch.data matches 1230 run particle explosion_emitter 10060.5 132 2026.5 0 0 0 1 1 force @a[distance=..100]
execute if score @s switch.data matches 1230 run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 3.4
execute if score @s switch.data matches 1230..1275 run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute if score @s switch.data matches 1230..1275 run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute if score @s switch.data matches 1230..1275 run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute if score @s switch.data matches 1275 run data modify entity @s view_range set value 0f
execute if score @s switch.data matches 1275 run particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 force @a[distance=..100]
execute if score @s switch.data matches 1275 run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 0.35 1 0.12
execute if score @s switch.data matches 1290 run data modify entity @s view_range set value 3f
execute if score @s switch.data matches 1290 run particle explosion_emitter 10057.5 132 2026.5 0 0 0 1 1 force @a[distance=..100]
execute if score @s switch.data matches 1290 run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 3.4
execute if score @s switch.data matches 1290..1334 run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute if score @s switch.data matches 1290..1334 run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute if score @s switch.data matches 1290..1334 run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute if score @s switch.data matches 1334 run data modify entity @s view_range set value 0f
execute if score @s switch.data matches 1334 run particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 force @a[distance=..100]
execute if score @s switch.data matches 1334 run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 0.35 1 0.12

