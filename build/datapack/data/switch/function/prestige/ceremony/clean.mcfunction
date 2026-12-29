
#> switch:prestige/ceremony/clean
#
# @within	switch:engine/stop
#			switch:prestige/ceremony/main
#			switch:prestige/ceremony/step_573
#			switch:prestige/ceremony/step_579
#

scoreboard players set #ceremony_active switch.data 0
execute as @a[tag=switch.prestige.viewer] at @s run function switch:prestige/ceremony/viewer/leave
tag @a remove switch.prestige.hero
execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/clear
execute in minecraft:overworld run forceload remove -16 -64 15 -1

