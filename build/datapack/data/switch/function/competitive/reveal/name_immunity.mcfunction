
#> switch:competitive/reveal/name_immunity
#
# @within	switch:competitive/reveal/start {slot:1}
#			switch:competitive/reveal/start {slot:2}
#			switch:competitive/reveal/start {slot:3}
#			switch:competitive/reveal/start {slot:4}
#			switch:competitive/reveal/start {slot:5}
#			switch:competitive/reveal/start {slot:6}
#			switch:competitive/reveal/start {slot:7}
#			switch:competitive/reveal/start {slot:8}
#
# @args		slot (int)
#

$execute store result storage switch:competitive temp.group int 1 run scoreboard players get #immunity_$(slot) switch.competitive
function switch:competitive/reveal/name_immunity_group with storage switch:competitive temp

