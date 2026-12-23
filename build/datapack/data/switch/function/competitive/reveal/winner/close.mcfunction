
#> switch:competitive/reveal/winner/close
#
# @within	switch:competitive/reveal/winner/step_2 {row:0}
#			switch:competitive/reveal/winner/step_3 {row:1}
#			switch:competitive/reveal/winner/step_4 {row:2}
#			switch:competitive/reveal/winner/step_6 {row:3}
#			switch:competitive/reveal/winner/step_7 {row:4}
#			switch:competitive/reveal/winner/step_8 {row:5}
#			switch:competitive/reveal/winner/step_9 {row:6}
#			switch:competitive/reveal/winner/step_10 {row:7}
#
# @args		row (int)
#

$execute if score #row_1 switch.competitive matches $(row) unless score #winner switch.competitive matches 1 run function switch:competitive/reveal/winner/close_row {slot:1}
$execute if score #row_2 switch.competitive matches $(row) unless score #winner switch.competitive matches 2 run function switch:competitive/reveal/winner/close_row {slot:2}
$execute if score #row_3 switch.competitive matches $(row) unless score #winner switch.competitive matches 3 run function switch:competitive/reveal/winner/close_row {slot:3}
$execute if score #row_4 switch.competitive matches $(row) unless score #winner switch.competitive matches 4 run function switch:competitive/reveal/winner/close_row {slot:4}
$execute if score #row_5 switch.competitive matches $(row) unless score #winner switch.competitive matches 5 run function switch:competitive/reveal/winner/close_row {slot:5}
$execute if score #row_6 switch.competitive matches $(row) unless score #winner switch.competitive matches 6 run function switch:competitive/reveal/winner/close_row {slot:6}
$execute if score #row_7 switch.competitive matches $(row) unless score #winner switch.competitive matches 7 run function switch:competitive/reveal/winner/close_row {slot:7}
$execute if score #row_8 switch.competitive matches $(row) unless score #winner switch.competitive matches 8 run function switch:competitive/reveal/winner/close_row {slot:8}

