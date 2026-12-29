
#> switch:prestige/stage/implode
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/step_472 [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#

kill @e[type=item_display,tag=switch.prestige.relic,distance=..48]
execute at @e[type=mannequin,tag=switch.prestige.body,distance=..48] run particle reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.4 120 force @a[tag=switch.prestige.seated]

