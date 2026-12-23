
#> switch:competitive/reveal/flight/land
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/step
#

execute store result storage switch:competitive temp.hit.slot int 1 run scoreboard players get @s switch.competitive.orb_slot
scoreboard players operation #index switch.competitive = @s switch.competitive.orb_slot
execute store result storage switch:competitive temp.hit.index int 1 run scoreboard players remove #index switch.competitive 1
scoreboard players operation #carried switch.competitive = @s switch.competitive.orb_votes
execute store result storage switch:competitive temp.hit.note int 1 run scoreboard players get #landed switch.competitive
execute if score #landed switch.competitive matches ..9 run scoreboard players add #landed switch.competitive 1
execute if score #stage switch.competitive matches 0 run function switch:competitive/reveal/flight/hit_0 with storage switch:competitive temp.hit
execute if score #stage switch.competitive matches 1 run function switch:competitive/reveal/flight/hit_1 with storage switch:competitive temp.hit
execute if score #stage switch.competitive matches 2 run function switch:competitive/reveal/flight/hit_2 with storage switch:competitive temp.hit
execute if score #stage switch.competitive matches 3 run function switch:competitive/reveal/flight/hit_3 with storage switch:competitive temp.hit
execute if score #stage switch.competitive matches 4 run function switch:competitive/reveal/flight/hit_4 with storage switch:competitive temp.hit
execute if score #stage switch.competitive matches 5 run function switch:competitive/reveal/flight/hit_5 with storage switch:competitive temp.hit
kill @s

