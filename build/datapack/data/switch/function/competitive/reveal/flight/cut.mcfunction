
#> switch:competitive/reveal/flight/cut
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/hit_4 {slot:$(slot)}
#
# @args		slot (unknown)
#

$function switch:competitive/reveal/rows/measure {slot:$(slot)}
execute if score #width switch.competitive matches 0 run return 0
scoreboard players operation #width switch.competitive /= #2 switch.data
execute store result storage switch:competitive temp.cut.x double 0.018000 run scoreboard players get #width switch.competitive
$data modify storage switch:competitive temp.cut.slot set value $(slot)
$execute at @e[tag=switch.reveal.bar_$(slot),limit=1] run function switch:competitive/reveal/flight/cut_bar with storage switch:competitive temp.cut

