
#> switch:competitive/reveal/rows/calm_slot
#
# @within	switch:competitive/reveal/rows/calm {slot:1}
#			switch:competitive/reveal/rows/calm {slot:2}
#			switch:competitive/reveal/rows/calm {slot:3}
#			switch:competitive/reveal/rows/calm {slot:4}
#			switch:competitive/reveal/rows/calm {slot:5}
#			switch:competitive/reveal/rows/calm {slot:6}
#			switch:competitive/reveal/rows/calm {slot:7}
#			switch:competitive/reveal/rows/calm {slot:8}
#
# @args		slot (int)
#

$scoreboard players remove #pulse_$(slot) switch.competitive 1
$execute if score #pulse_$(slot) switch.competitive matches 0 if score #layout switch.competitive matches 0 run data merge entity @e[tag=switch.reveal.number_$(slot),limit=1] {start_interpolation:0,interpolation_duration:4,transformation:{scale:[2.7f,2.7f,1f]}}
$execute if score #pulse_$(slot) switch.competitive matches 0 if score #layout switch.competitive matches 1 run data merge entity @e[tag=switch.reveal.number_$(slot),limit=1] {start_interpolation:0,interpolation_duration:4,transformation:{scale:[1.8f,1.8f,1f]}}

