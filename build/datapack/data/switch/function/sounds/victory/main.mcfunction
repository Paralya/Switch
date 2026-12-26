
#> switch:sounds/victory/main
#
# @within	switch:modes/_common/process_end/stage
#

execute unless score #end_at switch.data matches 100 run return run schedule function switch:sounds/victory/play 16t
function switch:sounds/victory/play

