
#> switch:competitive/reveal/flight/count
#
# @within	switch:competitive/reveal/stage_0 {stage:0,slot:1,unit:1}
#			switch:competitive/reveal/stage_0 {stage:0,slot:2,unit:1}
#			switch:competitive/reveal/stage_0 {stage:0,slot:3,unit:1}
#			switch:competitive/reveal/stage_0 {stage:0,slot:4,unit:1}
#			switch:competitive/reveal/stage_0 {stage:0,slot:5,unit:1}
#			switch:competitive/reveal/stage_0 {stage:0,slot:6,unit:1}
#			switch:competitive/reveal/stage_0 {stage:0,slot:7,unit:1}
#			switch:competitive/reveal/stage_0 {stage:0,slot:8,unit:1}
#			switch:competitive/reveal/stage_1 {stage:1,slot:1,unit:1}
#			switch:competitive/reveal/stage_1 {stage:1,slot:2,unit:1}
#			switch:competitive/reveal/stage_1 {stage:1,slot:3,unit:1}
#			switch:competitive/reveal/stage_1 {stage:1,slot:4,unit:1}
#			switch:competitive/reveal/stage_1 {stage:1,slot:5,unit:1}
#			switch:competitive/reveal/stage_1 {stage:1,slot:6,unit:1}
#			switch:competitive/reveal/stage_1 {stage:1,slot:7,unit:1}
#			switch:competitive/reveal/stage_1 {stage:1,slot:8,unit:1}
#			switch:competitive/reveal/stage_2 {stage:2,slot:1,unit:2}
#			switch:competitive/reveal/stage_2 {stage:2,slot:2,unit:2}
#			switch:competitive/reveal/stage_2 {stage:2,slot:3,unit:2}
#			switch:competitive/reveal/stage_2 {stage:2,slot:4,unit:2}
#			switch:competitive/reveal/stage_2 {stage:2,slot:5,unit:2}
#			switch:competitive/reveal/stage_2 {stage:2,slot:6,unit:2}
#			switch:competitive/reveal/stage_2 {stage:2,slot:7,unit:2}
#			switch:competitive/reveal/stage_2 {stage:2,slot:8,unit:2}
#			switch:competitive/reveal/stage_3 {stage:3,slot:1,unit:1000000}
#			switch:competitive/reveal/stage_3 {stage:3,slot:2,unit:1000000}
#			switch:competitive/reveal/stage_3 {stage:3,slot:3,unit:1000000}
#			switch:competitive/reveal/stage_3 {stage:3,slot:4,unit:1000000}
#			switch:competitive/reveal/stage_3 {stage:3,slot:5,unit:1000000}
#			switch:competitive/reveal/stage_3 {stage:3,slot:6,unit:1000000}
#			switch:competitive/reveal/stage_3 {stage:3,slot:7,unit:1000000}
#			switch:competitive/reveal/stage_3 {stage:3,slot:8,unit:1000000}
#			switch:competitive/reveal/stage_4 {stage:4,slot:1,unit:1000000}
#			switch:competitive/reveal/stage_4 {stage:4,slot:2,unit:1000000}
#			switch:competitive/reveal/stage_4 {stage:4,slot:3,unit:1000000}
#			switch:competitive/reveal/stage_4 {stage:4,slot:4,unit:1000000}
#			switch:competitive/reveal/stage_4 {stage:4,slot:5,unit:1000000}
#			switch:competitive/reveal/stage_4 {stage:4,slot:6,unit:1000000}
#			switch:competitive/reveal/stage_4 {stage:4,slot:7,unit:1000000}
#			switch:competitive/reveal/stage_4 {stage:4,slot:8,unit:1000000}
#			switch:competitive/reveal/stage_5 {stage:5,slot:1,unit:1000000}
#			switch:competitive/reveal/stage_5 {stage:5,slot:2,unit:1000000}
#			switch:competitive/reveal/stage_5 {stage:5,slot:3,unit:1000000}
#			switch:competitive/reveal/stage_5 {stage:5,slot:4,unit:1000000}
#			switch:competitive/reveal/stage_5 {stage:5,slot:5,unit:1000000}
#			switch:competitive/reveal/stage_5 {stage:5,slot:6,unit:1000000}
#			switch:competitive/reveal/stage_5 {stage:5,slot:7,unit:1000000}
#			switch:competitive/reveal/stage_5 {stage:5,slot:8,unit:1000000}
#
# @args		stage (int)
#			slot (int)
#			unit (int)
#

$scoreboard players operation #items switch.competitive = #$(stage)_$(slot) switch.competitive.tally
$scoreboard players operation #items switch.competitive -= #shown_$(slot) switch.competitive
execute if score #items switch.competitive matches ..-1 run scoreboard players operation #items switch.competitive *= #-1 switch.data
$scoreboard players set #unit switch.competitive $(unit)
scoreboard players operation #items switch.competitive += #unit switch.competitive
scoreboard players remove #items switch.competitive 1
scoreboard players operation #items switch.competitive /= #unit switch.competitive
scoreboard players operation #waves switch.competitive > #items switch.competitive

