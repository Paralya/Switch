
#> switch:modes/fireblast/propel/rise
#
# @executed	as @a[scores={switch.temp.propelled=1..}]
#
# @within	switch:modes/fireblast/tick [ as @a[scores={switch.temp.propelled=1..}] ]
#

scoreboard players remove @s switch.temp.propelled 1
execute store result score #rise switch.data run data get entity @s Pos[1] 10
scoreboard players operation #rise switch.data -= @s switch.temp.propelled_from
execute unless score #test_mode switch.data matches 1 if score #rise switch.data matches 15.. run advancement grant @s only switch:visible/86

