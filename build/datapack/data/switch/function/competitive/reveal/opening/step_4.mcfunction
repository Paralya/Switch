
#> switch:competitive/reveal/opening/step_4
#
# @within	switch:competitive/reveal/opening/tick
#

execute if data storage switch:main selections[3] run function switch:competitive/reveal/opening/unfold {slot:4,pitch:1.3}
scoreboard players add #reveal_opening_step switch.data 1

