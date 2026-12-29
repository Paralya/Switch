
#> switch:prestige/ceremony/step_1
#
# @within	switch:prestige/ceremony/tick
#

posteffect add @a[tag=switch.prestige.viewer] switch:prestige/pull
stopsound @a[tag=switch.prestige.viewer]
execute as @a[tag=switch.prestige.viewer] at @s run playsound entity.warden.sonic_charge ambient @s ~ ~ ~ 1 1.2

scoreboard players add #ceremony_step switch.data 1

