
#> switch:competitive/ceremony/stage/clear
#
# @executed	in switch:competitive
#
# @within	switch:competitive/ceremony/stage/prepare
#			switch:competitive/ceremony/clean [ in switch:competitive ]
#

execute as @e[tag=switch.finale] at @s run tp @s ~ ~-500 ~
kill @e[tag=switch.finale]
fill -1 105 -33 1 130 -31 air
fill -5 104 -33 -3 129 -31 air
fill 3 103 -33 5 128 -31 air
fill -15 104 -32 15 135 -21 air replace light
scoreboard players set #finale_left switch.data 0
scoreboard players set #gild_left switch.data 0

