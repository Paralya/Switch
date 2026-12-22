
#> switch:competitive/reveal/opening/step_3
#
# @within	switch:competitive/reveal/opening/tick
#

execute if data storage switch:main selections[2] run function switch:competitive/reveal/opening/unfold {slot:3,pitch:1.2}
scoreboard players add #reveal_opening_step switch.data 1

