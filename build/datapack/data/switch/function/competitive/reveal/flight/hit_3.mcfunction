
#> switch:competitive/reveal/flight/hit_3
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/land with storage switch:competitive temp.hit
#
# @args		slot (unknown)
#			note (unknown)
#

$scoreboard players operation #shown_$(slot) switch.competitive += #carried switch.competitive
$function switch:competitive/reveal/rows/update {slot:$(slot),before:2,color:"#FF9A3C",block:"orange_concrete",badge:'"x2"'}

particle flash{color:-26051} ~ ~ ~0.4 0 0 0 0 1 force
particle firework ~ ~ ~0.4 0.2 0.2 0.1 0.22 45 force
particle dust{color:16751164,scale:1.6} ~ ~ ~0.2 0.2 0.4 0.1 0 16 force
$data modify storage switch:competitive temp.sound set from storage switch:competitive flight.pitch[$(note)]
function switch:competitive/reveal/flight/ring_3 with storage switch:competitive temp

