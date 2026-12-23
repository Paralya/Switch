
#> switch:competitive/reveal/rows/pose
#
# @within	switch:competitive/reveal/rows/move_row {slot:$(slot)}
#
# @args		slot (int)
#

$execute if score #layout switch.competitive matches 0 run function switch:competitive/reveal/rows/measure_5 {slot:$(slot)}
$execute if score #layout switch.competitive matches 1 run function switch:competitive/reveal/rows/measure_8 {slot:$(slot)}
function switch:competitive/reveal/rows/pose_bars with storage switch:competitive temp.pose
execute if score #moving switch.competitive matches 2 run function switch:competitive/reveal/rows/pose_texts with storage switch:competitive temp.pose

