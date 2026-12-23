
#> switch:competitive/reveal/rows/update
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/hit_0 {slot:$(slot),before:0,color:"#8FC7E8",block:"light_blue_concrete",badge:'""'}
#			switch:competitive/reveal/flight/hit_1 {slot:$(slot),before:0,color:"#8CF03C",block:"lime_concrete",badge:'"+",{score:{name:"#delta",objective:"switch.competitive"}}'}
#			switch:competitive/reveal/flight/hit_2 {slot:$(slot),before:1,color:"#FF4D5E",block:"red_concrete",badge:'{score:{name:"#delta",objective:"switch.competitive"}}'}
#			switch:competitive/reveal/flight/hit_3 {slot:$(slot),before:2,color:"#FF9A3C",block:"orange_concrete",badge:'"x2"'}
#			switch:competitive/reveal/flight/hit_4 {slot:$(slot),before:3,color:"#B56BFF",block:"purple_concrete",badge:'"/2"'}
#			switch:competitive/reveal/flight/hit_5 {slot:$(slot),before:4,color:"#F4E3B8",block:"white_concrete",badge:'""'}
#
# @args		slot (unknown)
#			before (int)
#			color (string)
#			badge (string)
#			block (string)
#

$scoreboard players operation #shown switch.competitive = #shown_$(slot) switch.competitive
$scoreboard players operation #delta switch.competitive = #shown_$(slot) switch.competitive
$scoreboard players operation #delta switch.competitive -= #$(before)_$(slot) switch.competitive.tally
$data modify entity @e[tag=switch.reveal.number_$(slot),limit=1] text set value {score:{name:"#shown",objective:"switch.competitive"},bold:true}
$data modify entity @e[tag=switch.reveal.badge_$(slot),limit=1] text set value {text:"",color:"$(color)",bold:true,extra:[$(badge)]}

$function switch:competitive/reveal/rows/measure {slot:$(slot)}
$scoreboard players operation #to_bar_$(slot) switch.competitive = #width switch.competitive
$data modify entity @e[tag=switch.reveal.bar_$(slot),limit=1] block_state set value "minecraft:$(block)"

$scoreboard players set #pulse_$(slot) switch.competitive 3
$execute if score #layout switch.competitive matches 0 run data merge entity @e[tag=switch.reveal.number_$(slot),limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[4.05f,4.05f,1f]}}
$execute if score #layout switch.competitive matches 1 run data merge entity @e[tag=switch.reveal.number_$(slot),limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[2.7f,2.7f,1f]}}

