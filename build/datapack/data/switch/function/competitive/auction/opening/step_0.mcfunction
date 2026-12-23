
#> switch:competitive/auction/opening/step_0
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute as @a[tag=!detached] run function switch:competitive/auction/opening/seat
scoreboard players add #auction_opening_step switch.data 1

