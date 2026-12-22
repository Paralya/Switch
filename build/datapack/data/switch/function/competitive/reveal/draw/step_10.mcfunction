
#> switch:competitive/reveal/draw/step_10
#
# @within	switch:competitive/reveal/draw/tick
#

scoreboard players set #reveal_draw_active switch.data 0
function switch:competitive/reveal/winner/start
scoreboard players add #reveal_draw_step switch.data 1

