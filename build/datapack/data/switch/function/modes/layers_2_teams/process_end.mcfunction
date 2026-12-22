
#> switch:modes/layers_2_teams/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/layers_2_teams/tick
#

execute if score #process_end switch.data matches 0 run function switch:modes/_common/recap/show
function switch:modes/_common/process_end/spectate_only

