
#> switch:modes/creeper_apocalypse/creeper_exploded
#
# @executed	as @e[type=area_effect_cloud] & at @s
#
# @within	switch:modes/creeper_apocalypse/tick [ as @e[type=area_effect_cloud] & at @s ]
#

function switch:modes/_common/creeper_boom
execute if predicate switch:chance/0.5 run summon creeper ~.5 ~ ~1 {AbsorptionAmount:2048.0f,Motion:[0.3d,1.69d,0.5d],attributes:[{id:"minecraft:max_absorption",base:2048.0}],powered:true}
execute if predicate switch:chance/0.5 run summon creeper ~.5 ~ ~-1 {AbsorptionAmount:2048.0f,Motion:[0.3d,1.69d,-0.5d],attributes:[{id:"minecraft:max_absorption",base:2048.0}],powered:true}
execute if predicate switch:chance/0.5 run summon creeper ~1 ~ ~.5 {AbsorptionAmount:2048.0f,Motion:[0.5d,1.69d,0.3d],attributes:[{id:"minecraft:max_absorption",base:2048.0}],powered:true}
execute if predicate switch:chance/0.5 run summon creeper ~-1 ~ ~.5 {AbsorptionAmount:2048.0f,Motion:[-0.5d,1.69d,0.3d],attributes:[{id:"minecraft:max_absorption",base:2048.0}],powered:true}
kill @s

