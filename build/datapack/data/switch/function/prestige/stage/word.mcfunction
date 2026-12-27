
#> switch:prestige/stage/word
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/place with storage switch:prestige ceremony.heroes[{slot:$(slot)}]
#
# @args		slot (int)
#			name (unknown)
#			rank (unknown)
#

$data modify storage switch:prestige ceremony.heroes[{slot:$(slot)}].reached set value {text:"$(name) ",extra:[{text:"$(rank)",color:"gold"}]}

