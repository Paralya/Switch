
#> switch:prestige/stage/constellation/sit_down
#
# @executed	positioned ~0 ~ ~
#
# @within	switch:prestige/stage/constellation/sit {slot:1,height:3.5} [ positioned ~0 ~ ~ ]
#			switch:prestige/stage/constellation/sit {slot:1,height:4} [ positioned ~-0.7 ~ ~ ]
#			switch:prestige/stage/constellation/sit {slot:2,height:4} [ positioned ~0.7 ~ ~ ]
#			switch:prestige/stage/constellation/sit {slot:1,height:4} [ positioned ~-1.4 ~ ~ ]
#			switch:prestige/stage/constellation/sit {slot:2,height:3.5} [ positioned ~0 ~ ~ ]
#			switch:prestige/stage/constellation/sit {slot:3,height:4} [ positioned ~1.4 ~ ~ ]
#			switch:prestige/stage/constellation/sit {slot:1,height:4} [ positioned ~-2.1 ~ ~ ]
#			switch:prestige/stage/constellation/sit {slot:2,height:4} [ positioned ~-0.7 ~ ~ ]
#			switch:prestige/stage/constellation/sit {slot:3,height:4} [ positioned ~0.7 ~ ~ ]
#			switch:prestige/stage/constellation/sit {slot:4,height:4} [ positioned ~2.1 ~ ~ ]
#
# @args		height (double)
#			slot (int)
#

$summon item_display ~ ~$(height) ~3.15 {Tags:["switch.prestige.stage","switch.prestige.seat"]}
$execute positioned ~ ~$(height) ~3.15 run ride @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=$(slot)},limit=1] mount @n[type=item_display,tag=switch.prestige.seat]

