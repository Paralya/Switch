
#> switch:competitive/auction/opening/land
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/step_136
#

data merge entity @e[tag=switch.auction.prize,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[2.1f,2.1f,2.1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
particle dust_pillar{block_state:"gold_block"} -27.5 101.25 -1999.5 1.1 0.1 1.1 0.3 60 force
particle firework -27.5 101.25 -1999.5 0.2 0.2 0.2 0.25 40 force
particle flash{color:-1} -27.5 102.15 -1999.5 0 0 0 0 1 force

