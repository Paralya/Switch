
#> switch:prestige/team/leave_mode
#
# @within	switch:modes/murder_mystery/process_end
#			switch:utils/reset_players
#

team leave @a[tag=!detached]
execute as @a[tag=!detached,scores={switch.prestige=1..}] run function switch:prestige/team/game

