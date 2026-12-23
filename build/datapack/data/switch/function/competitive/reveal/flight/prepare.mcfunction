
#> switch:competitive/reveal/flight/prepare
#
# @executed	in switch:game
#
# @within	switch:competitive/reveal/flight/throw_0 {slot:$(slot)}
#			switch:competitive/reveal/flight/throw_1 {slot:$(slot)}
#			switch:competitive/reveal/flight/throw_2 {slot:$(slot)}
#			switch:competitive/reveal/flight/throw_3 {slot:$(slot)}
#			switch:competitive/reveal/flight/throw_4 {slot:$(slot)}
#			switch:competitive/reveal/flight/throw_5 {slot:$(slot)}
#
# @args		slot (int)
#

tag @s remove switch.reveal.new
scoreboard players set @s switch.competitive.orb_age 0
$scoreboard players set @s switch.competitive.orb_slot $(slot)
scoreboard players operation @s switch.competitive.orb_votes = #carried switch.competitive
scoreboard players add #lane switch.competitive 1
scoreboard players operation #lane switch.competitive %= #lanes switch.competitive
scoreboard players operation @s switch.competitive.orb_lane = #lane switch.competitive
$function switch:competitive/reveal/rows/measure {slot:$(slot)}
scoreboard players operation #width switch.competitive /= #tip_width switch.competitive
scoreboard players operation @s switch.competitive.orb_tip = #width switch.competitive

