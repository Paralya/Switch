
#> switch:modes/minigolf/turn/give_up
#
# @executed	as the player & at current position
#
# @within	advancement switch:minigolf/give_up
#

advancement revoke @s only switch:minigolf/give_up
tag @s add switch.turns_done
scoreboard players set @s switch.competitive.idle 0
function switch:modes/minigolf/turn/give
execute unless entity @s[tag=switch.watcher] run tag @a[tag=!detached,predicate=switch:competitive/same_group] remove switch.absent
execute unless entity @s[tag=switch.watcher] run function switch:modes/minigolf/turn/give
execute unless entity @s[tag=switch.watcher] run return run function golf_ball:ball/exit_player

gamemode spectator @s
function switch:modes/minigolf/translations/give_up

