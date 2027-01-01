
#> switch:competitive/squads/count_alive
#
# @within	switch:modes/_common/count_survivors
#

scoreboard players set #remaining_players switch.data 0
tag @a[tag=!detached,gamemode=!spectator,gamemode=!creative] add switch.competitive.uncounted
execute as @a[tag=switch.competitive.uncounted] run function switch:competitive/squads/count_group

