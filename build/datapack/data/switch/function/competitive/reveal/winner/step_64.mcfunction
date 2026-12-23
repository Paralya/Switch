
#> switch:competitive/reveal/winner/step_64
#
# @within	switch:competitive/reveal/winner/tick
#

scoreboard players set #reveal_winner_active switch.data 0
scoreboard players set #reveal switch.competitive 2
function switch:engine/launch_game/transition
scoreboard players add #reveal_winner_step switch.data 1

