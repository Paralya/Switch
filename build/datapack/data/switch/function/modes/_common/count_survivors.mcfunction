
#> switch:modes/_common/count_survivors
#
# @within	switch:modes/castagne/tick
#			switch:modes/pillars_of_fortune/tick
#

execute store result score #remaining_players switch.data if entity @a[tag=!detached,gamemode=survival]
execute if score #squads switch.competitive matches 1 if score #remaining_players switch.data matches 2.. run function switch:competitive/squads/count_alive

