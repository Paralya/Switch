
#> switch:competitive/reveal/rows/pose_bars
#
# @within	switch:competitive/reveal/rows/pose with storage switch:competitive temp.pose
#
# @args		slot (unknown)
#			low (unknown)
#			tall (unknown)
#			wide (unknown)
#

$data merge entity @e[tag=switch.reveal.back_$(slot),limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,$(low)f,0f],scale:[18.0f,$(tall)f,0.1f]}}
$data merge entity @e[tag=switch.reveal.bar_$(slot),limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,$(low)f,0f],scale:[$(wide)f,$(tall)f,0.22f]}}

