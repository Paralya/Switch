
#> switch:prestige/stage/forfeit
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/forfeits {slot:1}
#			switch:prestige/ceremony/forfeits {slot:2}
#			switch:prestige/ceremony/forfeits {slot:3}
#			switch:prestige/ceremony/forfeits {slot:4}
#			switch:prestige/ceremony/forfeits {slot:5}
#			switch:prestige/ceremony/forfeits {slot:6}
#			switch:prestige/ceremony/forfeits {slot:7}
#			switch:prestige/ceremony/forfeits {slot:8}
#
# @args		slot (int)
#

$execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.prestige.slot=$(slot)},limit=1] at @s run tp @s ~ ~-500 ~
$data remove storage switch:prestige ceremony.heroes[{slot:$(slot)}]

