
#> switch:competitive/reveal/next
#
# @within	switch:competitive/reveal/opening/step_9
#			switch:competitive/reveal/stage_1
#			switch:competitive/reveal/stage_2
#			switch:competitive/reveal/stage_3
#			switch:competitive/reveal/stage_4
#			switch:competitive/reveal/stage_5
#			switch:competitive/reveal/flight/tick
#

scoreboard players add #stage switch.competitive 1
execute if score #stage switch.competitive matches 0 run return run function switch:competitive/reveal/stage_0
execute if score #stage switch.competitive matches 1 run return run function switch:competitive/reveal/stage_1
execute if score #stage switch.competitive matches 2 run return run function switch:competitive/reveal/stage_2
execute if score #stage switch.competitive matches 3 run return run function switch:competitive/reveal/stage_3
execute if score #stage switch.competitive matches 4 run return run function switch:competitive/reveal/stage_4
execute if score #stage switch.competitive matches 5 run return run function switch:competitive/reveal/stage_5
execute if score #tied switch.competitive matches 2.. run return run function switch:competitive/reveal/draw/start
function switch:competitive/reveal/winner/start

