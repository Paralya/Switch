
#> switch:modes/minigolf/turn/tick
#
# @within	switch:modes/minigolf/tick
#

execute as @a[tag=!detached,tag=!switch.watcher,scores={switch.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}] run function switch:modes/minigolf/turn/give

scoreboard players set @a[scores={golf_ball.right_click=1..}] switch.competitive.idle 0
execute if score #minigolf_seconds switch.data matches 1.. if score #remaining_time switch.data matches 1.. as @a[tag=!detached,tag=!switch.watcher,scores={switch.alive=1}] if function switch:competitive/squads/turns/is_absent run function switch:modes/minigolf/turn/give

