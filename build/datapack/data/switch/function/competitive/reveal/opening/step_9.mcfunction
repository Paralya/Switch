
#> switch:competitive/reveal/opening/step_9
#
# @within	switch:competitive/reveal/opening/tick
#

scoreboard players set #reveal_opening_active switch.data 0
execute as @a[tag=!detached] run stopsound @s ambient minecraft:item.elytra.flying
function switch:competitive/reveal/next
scoreboard players add #reveal_opening_step switch.data 1

