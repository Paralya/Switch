
#> switch:competitive/reveal/opening/step_2
#
# @within	switch:competitive/reveal/opening/tick
#

execute if data storage switch:main selections[1] run function switch:competitive/reveal/opening/unfold {slot:2,pitch:1.1}
scoreboard players add #reveal_opening_step switch.data 1

