
#> switch:modes/minigolf/turn/tick
#
# @within	switch:modes/minigolf/tick
#

execute unless score #remaining_time switch.data matches 1.. run return 0
execute as @a[tag=!detached,tag=!switch.watcher,scores={switch.alive=1}] if score @s golf_ball.cooldown matches 0 if score @s golf_ball.shots matches 1.. run function switch:modes/minigolf/turn/give
execute as @a[tag=!detached,tag=!switch.watcher,scores={switch.alive=1}] if items entity @s hotbar.8 barrier[custom_data~{exit_golf_ball:true}] run function switch:modes/minigolf/turn/offer_give_up

scoreboard players set @a[scores={golf_ball.right_click=1..}] switch.competitive.idle 0
execute if score #minigolf_seconds switch.data matches 1.. as @a[tag=!detached,tag=!switch.watcher,scores={switch.alive=1}] if function switch:competitive/squads/turns/is_absent run function switch:modes/minigolf/turn/give

