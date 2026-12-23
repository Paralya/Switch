
#> switch:competitive/reveal/flight/hit_2
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/land with storage switch:competitive temp.hit
#
# @args		slot (unknown)
#			note (unknown)
#

$scoreboard players operation #shown_$(slot) switch.competitive += #carried switch.competitive
$function switch:competitive/reveal/rows/update {slot:$(slot),before:1,color:"#FF4D5E",block:"red_concrete",badge:'{score:{name:"#delta",objective:"switch.competitive"}}'}

particle item{item:"poisonous_potato"} ~ ~ ~0.2 0.1 0.2 0.1 0.15 18 force
particle angry_villager ~ ~ ~0.3 0.4 0.3 0.1 0 4 force
particle dust{color:16731486,scale:1.6} ~ ~ ~0.2 0.2 0.4 0.1 0 16 force
$data modify storage switch:competitive temp.sound set from storage switch:competitive flight.pitch[$(note)]
function switch:competitive/reveal/flight/ring_2 with storage switch:competitive temp

