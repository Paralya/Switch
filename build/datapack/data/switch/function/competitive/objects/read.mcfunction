
#> switch:competitive/objects/read
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/vote/message
#			switch:competitive/stalls/line/objects
#			switch:competitive/objects/main
#			switch:competitive/objects/choose_curse
#			switch:competitive/objects/choose_boost
#			switch:competitive/objects/choose_halve
#			switch:competitive/objects/choose_immunity
#			switch:competitive/objects/choose_theft
#			switch:competitive/objects/choose_hex
#			switch:competitive/objects/choose_coup
#			switch:competitive/objects/use_double
#			switch:competitive/objects/use_triple
#			switch:competitive/objects/use_boost
#			switch:competitive/objects/use_halve
#			switch:competitive/objects/use_immunity
#			switch:competitive/objects/use_curse
#			switch:competitive/objects/use_theft
#			switch:competitive/objects/use_hex
#			switch:competitive/objects/use_blessing
#			switch:competitive/objects/coup/choose
#			switch:competitive/objects/report
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute store result storage switch:competitive temp.group int 1 run scoreboard players get #group switch.competitive
function switch:competitive/objects/read_group with storage switch:competitive temp
scoreboard players set #owned switch.competitive 0
scoreboard players operation #owned switch.competitive += #own_curse switch.competitive
scoreboard players operation #owned switch.competitive += #own_double switch.competitive
scoreboard players operation #owned switch.competitive += #own_triple switch.competitive
scoreboard players operation #owned switch.competitive += #own_boost switch.competitive
scoreboard players operation #owned switch.competitive += #own_halve switch.competitive
scoreboard players operation #owned switch.competitive += #own_immunity switch.competitive
scoreboard players operation #owned switch.competitive += #own_theft switch.competitive
scoreboard players operation #owned switch.competitive += #own_hex switch.competitive
scoreboard players operation #owned switch.competitive += #own_blessing switch.competitive
scoreboard players operation #owned switch.competitive += #own_coup switch.competitive

