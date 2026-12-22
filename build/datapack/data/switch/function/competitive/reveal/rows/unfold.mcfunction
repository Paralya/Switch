
#> switch:competitive/reveal/rows/unfold
#
# @within	switch:competitive/reveal/opening/unfold {slot:$(slot)}
#
# @args		slot (int)
#

$execute if score #layout switch.competitive matches 0 run function switch:competitive/reveal/rows/unfold_5 {slot:$(slot)}
$execute if score #layout switch.competitive matches 1 run function switch:competitive/reveal/rows/unfold_8 {slot:$(slot)}

