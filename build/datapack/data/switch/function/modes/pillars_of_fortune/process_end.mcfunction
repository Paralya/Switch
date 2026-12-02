
#> switch:modes/pillars_of_fortune/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/pillars_of_fortune/tick
#

execute if score #process_end switch.data matches 0 run function switch:modes/_common/recap/show
function switch:modes/_common/process_end/winner_by_health

execute if score #process_end switch.data matches 200 run function switch:engine/restart

