
#> switch:competitive/objects/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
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
#			switch:competitive/objects/use_boost_slot
#			switch:competitive/objects/use_halve
#			switch:competitive/objects/use_halve_slot
#			switch:competitive/objects/use_immunity
#			switch:competitive/objects/use_immunity_slot
#			switch:competitive/objects/use_curse
#			switch:competitive/objects/use_theft
#			switch:competitive/objects/use_theft_group
#			switch:competitive/objects/use_hex
#			switch:competitive/objects/use_hex_group
#			switch:competitive/objects/use_blessing
#			switch:competitive/objects/coup/choose
#

execute unless score #state switch.competitive matches 2 run return run function switch:competitive/shop/main
execute unless score @s switch.competitive.group matches 1.. run return run function switch:competitive/shop/main
function switch:competitive/objects/read
function switch:competitive/shop/is_voting
execute store result storage switch:competitive temp.objects.curse int 1 run scoreboard players get #own_curse switch.competitive
data modify storage switch:competitive temp.objects.curse_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_curse switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.curse_color set value "yellow"
execute store result storage switch:competitive temp.objects.double int 1 run scoreboard players get #own_double switch.competitive
data modify storage switch:competitive temp.objects.double_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_double switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.double_color set value "yellow"
execute store result storage switch:competitive temp.objects.triple int 1 run scoreboard players get #own_triple switch.competitive
data modify storage switch:competitive temp.objects.triple_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_triple switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.triple_color set value "yellow"
execute store result storage switch:competitive temp.objects.boost int 1 run scoreboard players get #own_boost switch.competitive
data modify storage switch:competitive temp.objects.boost_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_boost switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.boost_color set value "yellow"
execute store result storage switch:competitive temp.objects.halve int 1 run scoreboard players get #own_halve switch.competitive
data modify storage switch:competitive temp.objects.halve_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_halve switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.halve_color set value "yellow"
execute store result storage switch:competitive temp.objects.immunity int 1 run scoreboard players get #own_immunity switch.competitive
data modify storage switch:competitive temp.objects.immunity_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_immunity switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.immunity_color set value "yellow"
execute store result storage switch:competitive temp.objects.theft int 1 run scoreboard players get #own_theft switch.competitive
data modify storage switch:competitive temp.objects.theft_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_theft switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.theft_color set value "yellow"
execute store result storage switch:competitive temp.objects.hex int 1 run scoreboard players get #own_hex switch.competitive
data modify storage switch:competitive temp.objects.hex_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_hex switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.hex_color set value "yellow"
execute store result storage switch:competitive temp.objects.blessing int 1 run scoreboard players get #own_blessing switch.competitive
data modify storage switch:competitive temp.objects.blessing_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_blessing switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.blessing_color set value "yellow"
execute store result storage switch:competitive temp.objects.coup int 1 run scoreboard players get #own_coup switch.competitive
data modify storage switch:competitive temp.objects.coup_color set value "#FFB0B0"
execute if score #voting switch.competitive matches 1 if score #own_coup switch.competitive matches 1.. run data modify storage switch:competitive temp.objects.coup_color set value "yellow"
execute store result storage switch:competitive temp.objects.hexed int 1 run scoreboard players get #hexed switch.competitive
execute store result storage switch:competitive temp.objects.blessed int 1 run scoreboard players get #blessed switch.competitive
function switch:competitive/dialog/objects/main

