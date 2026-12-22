
#> switch:competitive/reveal/rows/unfold_8
#
# @within	switch:competitive/reveal/rows/unfold {slot:$(slot)}
#
# @args		slot (int)
#

$data merge entity @e[tag=switch.reveal.name_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{scale:[1.8f,1.8f,1.8f]}}
$data merge entity @e[tag=switch.reveal.number_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{scale:[1.8f,1.8f,1.8f]}}
$data merge entity @e[tag=switch.reveal.badge_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{scale:[1.8f,1.8f,1.8f]}}
$data merge entity @e[tag=switch.reveal.back_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.411f,0f]}}
$data modify entity @e[tag=switch.reveal.back_$(slot),limit=1] transformation.scale[1] set value 0.823f
$data merge entity @e[tag=switch.reveal.bar_$(slot),limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.411f,0f]}}
$data modify entity @e[tag=switch.reveal.bar_$(slot),limit=1] transformation.scale[1] set value 0.823f

