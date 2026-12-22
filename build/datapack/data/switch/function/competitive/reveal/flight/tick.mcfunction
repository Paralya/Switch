
#> switch:competitive/reveal/flight/tick
#
# @executed	in switch:competitive
#
# @within	switch:competitive/reveal/tick [ in switch:competitive ]
#

execute as @e[type=item_display,tag=switch.reveal.thrown] at @s run function switch:competitive/reveal/flight/step
execute if score #launching switch.competitive matches 1 run return run function switch:competitive/reveal/flight/launch
execute if entity @e[type=item_display,tag=switch.reveal.thrown,limit=1] run return 0

scoreboard players remove #settle switch.competitive 1
execute if score #settle switch.competitive matches 12 run function switch:competitive/reveal/rows/rank
execute if score #settle switch.competitive matches 0 run function switch:competitive/reveal/next

