
#> switch:competitive/reveal/opening/step_1
#
# @within	switch:competitive/reveal/opening/tick
#

execute if data storage switch:main selections[0] run function switch:competitive/reveal/opening/unfold {slot:1,pitch:1.0}
scoreboard players add #reveal_opening_step switch.data 1

