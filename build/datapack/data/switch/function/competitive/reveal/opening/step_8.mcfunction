
#> switch:competitive/reveal/opening/step_8
#
# @within	switch:competitive/reveal/opening/tick
#

execute if data storage switch:main selections[7] run function switch:competitive/reveal/opening/unfold {slot:8,pitch:1.7}
scoreboard players add #reveal_opening_step switch.data 1

