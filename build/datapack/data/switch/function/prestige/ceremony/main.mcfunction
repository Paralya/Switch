
#> switch:prestige/ceremony/main
#
# @within	switch:tick
#

# A hero who leaves before the impact has lost nothing, and gets their ceremony at the end of another game
execute if score #ceremony_applied switch.data matches 0 unless entity @a[tag=switch.prestige.hero] run return run function switch:prestige/ceremony/clean

function switch:prestige/ceremony/tick
execute in minecraft:overworld positioned 0.5 69 0.5 as @a[tag=switch.prestige.seated] run spectate @e[type=item_display,tag=switch.prestige.camera,distance=..100,limit=1] @s
execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/tick

