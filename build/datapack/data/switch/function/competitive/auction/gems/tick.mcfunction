
#> switch:competitive/auction/gems/tick
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/tick [ in switch:game ]
#

scoreboard players operation #turn switch.competitive = #beat switch.competitive
scoreboard players operation #turn switch.competitive %= #2 switch.data
execute as @e[tag=switch.auction.gem] at @s run function switch:competitive/auction/gems/step
scoreboard players add @e[tag=switch.auction.gone] switch.competitive.orb_age 1
kill @e[tag=switch.auction.gone,scores={switch.competitive.orb_age=6..}]

