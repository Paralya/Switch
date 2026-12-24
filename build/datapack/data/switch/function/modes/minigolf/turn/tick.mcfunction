
#> switch:modes/minigolf/turn/tick
#
# @within	switch:modes/minigolf/tick
#

execute as @a[tag=!detached,tag=!switch.watcher,scores={switch.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}] run function switch:modes/minigolf/turn/give

