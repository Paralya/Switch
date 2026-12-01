
#> switch:stats/display/append_practice_time
#
# @executed	positioned -8 81.5 -22
#
# @within	switch:stats/display/jump_times_summon with storage switch:temp practice_times[0]
#			switch:stats/display/append_practice_time with storage switch:temp practice_times[0]
#
# @args		name (unknown)
#			display (unknown)
#

$data modify storage switch:temp array append value {name:"$(name)",display:{text:"$(display)",extra:[{text:" Practice",color:"light_purple"}]}}
data remove storage switch:temp practice_times[0]
execute unless data storage switch:temp array[14] if data storage switch:temp practice_times[0] run function switch:stats/display/append_practice_time with storage switch:temp practice_times[0]

