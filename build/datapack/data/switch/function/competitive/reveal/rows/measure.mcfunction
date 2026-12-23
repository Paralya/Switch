
#> switch:competitive/reveal/rows/measure
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/rows/update {slot:$(slot)}
#			switch:competitive/reveal/flight/prepare {slot:$(slot)}
#			switch:competitive/reveal/flight/cut {slot:$(slot)}
#
# @args		slot (int)
#

# #width is how full the bar of a game is, in parts of 10000
$scoreboard players operation #width switch.competitive = #shown_$(slot) switch.competitive
scoreboard players operation #width switch.competitive *= #10000 switch.data
scoreboard players operation #width switch.competitive /= #peak switch.competitive
execute if score #width switch.competitive matches ..-1 run scoreboard players set #width switch.competitive 0

