
#> switch:competitive/reveal/flight/cut
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/hit_4 {slot:$(slot),parts:2}
#			switch:competitive/reveal/flight/hit_5 {slot:$(slot),parts:1}
#
# @args		slot (unknown)
#			parts (int)
#

$function switch:competitive/reveal/rows/measure {slot:$(slot)}
execute if score #width switch.competitive matches 0 run return 0
scoreboard players operation #start switch.competitive = #width switch.competitive
$scoreboard players set #parts switch.competitive $(parts)
scoreboard players operation #width switch.competitive /= #parts switch.competitive
scoreboard players operation #start switch.competitive -= #width switch.competitive
execute store result storage switch:competitive temp.cut.x double 0.001800000 run scoreboard players get #start switch.competitive
$data modify storage switch:competitive temp.cut.slot set value $(slot)
$execute at @e[tag=switch.reveal.bar_$(slot),limit=1] run function switch:competitive/reveal/flight/cut_bar with storage switch:competitive temp.cut

