
#> switch:competitive/reveal/flight/hit_1
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/land with storage switch:competitive temp.hit
#
# @args		slot (unknown)
#			note (unknown)
#

$scoreboard players operation #shown_$(slot) switch.competitive += #carried switch.competitive
$function switch:competitive/reveal/rows/update {slot:$(slot),before:0,color:"#8CF03C",block:"lime_concrete",badge:'"+",{score:{name:"#delta",objective:"switch.competitive"}}'}

particle happy_villager ~ ~ ~0.3 0.3 0.5 0.2 0 8 force
particle dust{color:9236540,scale:1.6} ~ ~ ~0.2 0.2 0.4 0.1 0 16 force
$data modify storage switch:competitive temp.sound set from storage switch:competitive flight.pitch[$(note)]
function switch:competitive/reveal/flight/ring_1 with storage switch:competitive temp

