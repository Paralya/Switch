
#> switch:competitive/reveal/opening/step_7
#
# @within	switch:competitive/reveal/opening/tick
#

execute if data storage switch:main selections[6] run function switch:competitive/reveal/opening/unfold {slot:7,pitch:1.6}
scoreboard players add #reveal_opening_step switch.data 1

