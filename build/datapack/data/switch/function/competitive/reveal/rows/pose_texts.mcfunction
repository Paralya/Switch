
#> switch:competitive/reveal/rows/pose_texts
#
# @within	switch:competitive/reveal/rows/pose with storage switch:competitive temp.pose
#
# @args		slot (unknown)
#			name_low (unknown)
#			size (unknown)
#			number_low (unknown)
#

$data merge entity @e[tag=switch.reveal.name_$(slot),limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,$(name_low)f,0f],scale:[$(size)f,$(size)f,1f]}}
$data merge entity @e[tag=switch.reveal.number_$(slot),limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,$(number_low)f,0f],scale:[$(size)f,$(size)f,1f]}}
$data merge entity @e[tag=switch.reveal.badge_$(slot),limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,$(number_low)f,0f],scale:[$(size)f,$(size)f,1f]}}

