
#> switch:competitive/reveal/rows/measure_5
#
# @within	switch:competitive/reveal/rows/pose {slot:$(slot)}
#
# @args		slot (int)
#

$execute store result storage switch:competitive temp.pose.wide double 0.001800000 run scoreboard players get #bar_$(slot) switch.competitive
$execute store result storage switch:competitive temp.pose.tall double 0.000131000 run scoreboard players get #open_$(slot) switch.competitive
$execute store result storage switch:competitive temp.pose.low double -0.000065500 run scoreboard players get #open_$(slot) switch.competitive
$execute store result storage switch:competitive temp.pose.size double 0.000270000 run scoreboard players get #open_$(slot) switch.competitive
$execute store result storage switch:competitive temp.pose.name_low double -0.000099900 run scoreboard players get #open_$(slot) switch.competitive
$execute store result storage switch:competitive temp.pose.number_low double -0.000033750 run scoreboard players get #open_$(slot) switch.competitive

