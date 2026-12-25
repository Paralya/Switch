
#> switch:modes/minigolf/stop
#
# @within	switch:modes/minigolf/calls/stop
#

scoreboard objectives remove switch.temp.respawn
tag @a remove switch.in_hole

# A game cut short still has its balls, which the engine leaves alone
execute as @e[tag=golf_ball.base] run function switch:utils/safe_kill

