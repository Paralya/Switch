
#> switch:prestige/stage/depths/flood
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_57 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

fill ~-10 ~5 ~-2 ~10 ~26 ~2 light[level=15,waterlogged=true] replace air strict
fill ~-9 ~5 ~-4 ~9 ~26 ~4 light[level=15,waterlogged=true] replace air strict
fill ~-8 ~5 ~-6 ~8 ~26 ~6 light[level=15,waterlogged=true] replace air strict
fill ~-7 ~5 ~-7 ~7 ~26 ~7 light[level=15,waterlogged=true] replace air strict
fill ~-6 ~5 ~-8 ~6 ~26 ~8 light[level=15,waterlogged=true] replace air strict
fill ~-4 ~5 ~-9 ~4 ~26 ~9 light[level=15,waterlogged=true] replace air strict
fill ~-2 ~5 ~-10 ~2 ~26 ~10 light[level=15,waterlogged=true] replace air strict
fill ~ ~6 ~ ~ ~22 ~ light[level=15,waterlogged=true] replace light strict
function switch:prestige/stage/leap {height:8.5}
execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] at @s run rotate @s 180 32
data modify storage switch:prestige stage.spin set value 1

