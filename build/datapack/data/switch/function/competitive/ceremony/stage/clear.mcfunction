
#> switch:competitive/ceremony/stage/clear
#
# @executed	in switch:game
#
# @within	switch:competitive/ceremony/stage/prepare
#			switch:competitive/ceremony/clean [ in switch:game ]
#

execute as @e[tag=switch.finale] at @s run tp @s ~ ~-500 ~
kill @e[tag=switch.finale]
fill -1 105 -2033 1 130 -2031 air
fill -5 104 -2033 -3 129 -2031 air
fill 3 103 -2033 5 128 -2031 air
fill -15 104 -2032 15 135 -2021 air replace light
scoreboard players set #finale_left switch.data 0
scoreboard players set #gild_left switch.data 0

