
#> switch:competitive/reveal/flight/hit_4
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/land with storage switch:competitive temp.hit
#
# @args		slot (unknown)
#			note (unknown)
#

$function switch:competitive/reveal/flight/cut {slot:$(slot),parts:2}
$scoreboard players operation #shown_$(slot) switch.competitive += #carried switch.competitive
$function switch:competitive/reveal/rows/update {slot:$(slot),before:3,color:"#B56BFF",block:"purple_concrete",badge:'"/2"'}

particle sweep_attack ~ ~ ~0.4 0.2 0.2 0 0 3 force
particle dust{color:11889663,scale:1.6} ~ ~ ~0.2 0.2 0.4 0.1 0 16 force
$data modify storage switch:competitive temp.sound set from storage switch:competitive flight.pitch[$(note)]
function switch:competitive/reveal/flight/ring_4 with storage switch:competitive temp

