
#> switch:competitive/reveal/opening/step_5
#
# @within	switch:competitive/reveal/opening/tick
#

execute if data storage switch:main selections[4] run function switch:competitive/reveal/opening/unfold {slot:5,pitch:1.4}
scoreboard players add #reveal_opening_step switch.data 1

