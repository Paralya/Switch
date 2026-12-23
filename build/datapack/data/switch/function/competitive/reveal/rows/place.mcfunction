
#> switch:competitive/reveal/rows/place
#
# @within	switch:competitive/reveal/rows/move_row {slot:$(slot)}
#
# @args		slot (int)
#

$execute if score #layout switch.competitive matches 0 store result storage switch:competitive temp.pose.drop double -0.000156000 run scoreboard players get #place_$(slot) switch.competitive
execute if score #layout switch.competitive matches 0 run function switch:competitive/reveal/rows/place_5 with storage switch:competitive temp.pose
$execute if score #layout switch.competitive matches 1 store result storage switch:competitive temp.pose.drop double -0.000098000 run scoreboard players get #place_$(slot) switch.competitive
execute if score #layout switch.competitive matches 1 run function switch:competitive/reveal/rows/place_8 with storage switch:competitive temp.pose

