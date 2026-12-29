
#> switch:prestige/stage/forfeit
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/stage/roll_call {slot:1}
#			switch:prestige/stage/roll_call {slot:2}
#			switch:prestige/stage/roll_call {slot:3}
#			switch:prestige/stage/roll_call {slot:4}
#
# @args		slot (int)
#

$execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=$(slot)},limit=1] at @s run tp @s ~ ~-500 ~
$data remove storage switch:prestige ceremony.heroes[{slot:$(slot)}]

