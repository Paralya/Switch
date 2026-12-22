
#> switch:competitive/reveal/opening/step_0
#
# @within	switch:competitive/reveal/opening/tick
#

execute as @a[tag=!detached] run function switch:competitive/reveal/seat
execute as @a[tag=!detached] at @s run playsound minecraft:item.elytra.flying ambient @s ~ ~ ~ 0.35 1.5
scoreboard players add #reveal_opening_step switch.data 1

