
#> switch:competitive/squads/turns/finish
#
# @executed	as @a[scores={switch.alive=1},predicate=!golf_ball:has_vehicle] & at @s
#
# @within	switch:modes/minigolf/check_lost_ball
#			switch:modes/race/finished
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
tag @a[tag=!detached,predicate=switch:competitive/same_group] add switch.turns_done

