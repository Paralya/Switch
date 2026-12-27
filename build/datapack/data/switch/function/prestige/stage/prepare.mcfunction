
#> switch:prestige/stage/prepare
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/start [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

function switch:prestige/stage/clear
fill ~0 ~6 ~ ~0 ~22 ~ light[level=15] replace air
execute if score #heroes switch.data matches 2.. run fill ~-10 ~6 ~ ~-10 ~22 ~ light[level=15] replace air
execute if score #heroes switch.data matches 2.. run fill ~-5 ~6 ~ ~-5 ~22 ~ light[level=15] replace air
execute if score #heroes switch.data matches 2.. run fill ~5 ~6 ~ ~5 ~22 ~ light[level=15] replace air
execute if score #heroes switch.data matches 2.. run fill ~10 ~6 ~ ~10 ~22 ~ light[level=15] replace air

