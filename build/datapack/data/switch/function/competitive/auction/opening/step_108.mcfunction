
#> switch:competitive/auction/opening/step_108
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute if score #lot switch.competitive matches 0 run function switch:competitive/auction/opening/camera_0
execute if score #lot switch.competitive matches 1 run function switch:competitive/auction/opening/camera_1
execute if score #lot switch.competitive matches 2 run function switch:competitive/auction/opening/camera_2
execute if score #lot switch.competitive matches 3 run function switch:competitive/auction/opening/camera_3
execute if score #lot switch.competitive matches 4 run function switch:competitive/auction/opening/camera_4
scoreboard players add #auction_opening_step switch.data 1

