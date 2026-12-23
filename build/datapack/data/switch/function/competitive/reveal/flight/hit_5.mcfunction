
#> switch:competitive/reveal/flight/hit_5
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/land with storage switch:competitive temp.hit
#
# @args		slot (unknown)
#			index (unknown)
#			note (unknown)
#

$function switch:competitive/reveal/flight/cut {slot:$(slot),parts:1}
$scoreboard players operation #shown_$(slot) switch.competitive += #carried switch.competitive
$function switch:competitive/reveal/rows/update {slot:$(slot),before:4,color:"#F4E3B8",block:"white_concrete",badge:'""'}
$function switch:competitive/reveal/rows/cross_out {slot:$(slot),index:$(index)}
particle flash{color:-1} ~ ~ ~0.4 0 0 0 0 1 force
particle end_rod ~ ~ ~0.4 1.6 0.4 0.1 0.08 40 force
particle dust{color:16049080,scale:1.6} ~ ~ ~0.2 0.2 0.4 0.1 0 16 force
$data modify storage switch:competitive temp.sound set from storage switch:competitive flight.pitch[$(note)]
function switch:competitive/reveal/flight/ring_5 with storage switch:competitive temp

