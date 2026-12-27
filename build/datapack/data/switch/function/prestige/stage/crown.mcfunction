
#> switch:prestige/stage/crown
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/stage/impact with storage switch:prestige ceremony.heroes[{slot:1}]
#			switch:prestige/stage/impact with storage switch:prestige ceremony.heroes[{slot:2}]
#			switch:prestige/stage/impact with storage switch:prestige ceremony.heroes[{slot:3}]
#			switch:prestige/stage/impact with storage switch:prestige ceremony.heroes[{slot:4}]
#			switch:prestige/stage/impact with storage switch:prestige ceremony.heroes[{slot:5}]
#			switch:prestige/stage/impact with storage switch:prestige ceremony.heroes[{slot:6}]
#			switch:prestige/stage/impact with storage switch:prestige ceremony.heroes[{slot:7}]
#			switch:prestige/stage/impact with storage switch:prestige ceremony.heroes[{slot:8}]
#
# @args		slot (int)
#			rank (unknown)
#			badge_height (unknown)
#			shards (unknown)
#			sparks (unknown)
#

$execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.prestige.slot=$(slot)},limit=1] run function switch:prestige/stage/rise
$execute at @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.prestige.slot=$(slot)},limit=1] run function switch:prestige/stage/show_badge {rank:$(rank),badge_height:$(badge_height),shards:$(shards),sparks:$(sparks)}

