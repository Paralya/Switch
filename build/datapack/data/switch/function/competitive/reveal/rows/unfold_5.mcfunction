
#> switch:competitive/reveal/rows/unfold_5
#
# @within	switch:competitive/reveal/rows/unfold {slot:$(slot)}
#
# @args		slot (int)
#

$data merge entity @e[tag=switch.reveal.name_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{scale:[2.7f,2.7f,2.7f]}}
$data merge entity @e[tag=switch.reveal.number_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{scale:[2.7f,2.7f,2.7f]}}
$data merge entity @e[tag=switch.reveal.badge_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{scale:[2.7f,2.7f,2.7f]}}
$data merge entity @e[tag=switch.reveal.back_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.655f,0f]}}
$data modify entity @e[tag=switch.reveal.back_$(slot),limit=1] transformation.scale[1] set value 1.31f
$data merge entity @e[tag=switch.reveal.bar_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.655f,0f]}}
$data modify entity @e[tag=switch.reveal.bar_$(slot),limit=1] transformation.scale[1] set value 1.31f

