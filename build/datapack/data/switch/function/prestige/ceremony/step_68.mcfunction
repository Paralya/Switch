
#> switch:prestige/ceremony/step_68
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.hero] run function switch:prestige/apply
scoreboard players set #ceremony_applied switch.data 1
execute in minecraft:overworld positioned 0.5 69 0.5 positioned ~ ~20 ~ run function switch:prestige/ceremony/forfeits
execute in minecraft:overworld positioned 0.5 69 0.5 positioned ~ ~20 ~ run function switch:prestige/stage/impact

scoreboard players add #ceremony_step switch.data 1

