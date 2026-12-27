
#> switch:prestige/stage/rise
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/stage/crown
#

rotate @s 180 -30
attribute @s scale base set 1.3
execute if score #heroes switch.data matches 2.. run data modify entity @s CustomName set from entity @s profile.name
execute if score #heroes switch.data matches 2.. run data modify entity @s CustomNameVisible set value true

