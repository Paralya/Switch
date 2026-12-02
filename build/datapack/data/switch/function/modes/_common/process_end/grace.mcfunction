
#> switch:modes/_common/process_end/grace
#
# @within	switch:modes/_common/process_end/last_survivor
#			switch:modes/_common/process_end/spectate_only
#			switch:modes/_common/process_end/winner_by_health
#			switch:modes/block_party/process_end
#			switch:modes/bombardement/process_end
#			switch:modes/fireblast/process_end
#			switch:modes/fish_fight/process_end
#			switch:modes/moutron/process_end
#			switch:modes/pitchout/process_end
#			switch:modes/pvpswap/process_end
#			switch:modes/spleef/process_end
#

execute if score #process_end switch.data matches 1 run scoreboard players set #end_staged switch.data 1
execute if score #process_end switch.data matches 1 run scoreboard players set #end_at switch.data 1
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 run scoreboard players set #end_at switch.data 100

