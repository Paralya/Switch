
#> switch:prestige/stage/place
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/build with storage switch:prestige ceremony.heroes[{slot:1}]
#			switch:prestige/stage/build with storage switch:prestige ceremony.heroes[{slot:2}]
#			switch:prestige/stage/build with storage switch:prestige ceremony.heroes[{slot:3}]
#			switch:prestige/stage/build with storage switch:prestige ceremony.heroes[{slot:4}]
#			switch:prestige/stage/build with storage switch:prestige ceremony.heroes[{slot:5}]
#			switch:prestige/stage/build with storage switch:prestige ceremony.heroes[{slot:6}]
#			switch:prestige/stage/build with storage switch:prestige ceremony.heroes[{slot:7}]
#			switch:prestige/stage/build with storage switch:prestige ceremony.heroes[{slot:8}]
#
# @args		slot (int)
#			x (unknown)
#			z (unknown)
#

$execute positioned ~$(x) ~ ~$(z) as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=$(slot)},limit=1] run function switch:prestige/stage/set_down
$data modify storage switch:prestige ceremony.heroes[{slot:$(slot)}].name set from entity @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.prestige.slot=$(slot)},limit=1] profile.name
$function switch:prestige/stage/word with storage switch:prestige ceremony.heroes[{slot:$(slot)}]

