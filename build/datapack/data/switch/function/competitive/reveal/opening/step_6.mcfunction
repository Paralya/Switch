
#> switch:competitive/reveal/opening/step_6
#
# @within	switch:competitive/reveal/opening/tick
#

execute if data storage switch:main selections[5] run function switch:competitive/reveal/opening/unfold {slot:6,pitch:1.5}
scoreboard players add #reveal_opening_step switch.data 1

