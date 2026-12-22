
#> switch:competitive/dialog/profiles/add
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/profiles/main with storage switch:competitive temp.profiles[0]
#			switch:competitive/dialog/profiles/add with storage switch:competitive temp.profiles[0]
#
# @args		name (string)
#

$data modify storage switch:competitive temp.button set value {name:"$(name)"}
execute store result storage switch:competitive temp.button.load int 1 run scoreboard players get #item switch.competitive
execute store result storage switch:competitive temp.button.delete int 1 run scoreboard players add #item switch.competitive 100
scoreboard players remove #item switch.competitive 99
function switch:competitive/dialog/profiles/add_buttons with storage switch:competitive temp.button

data remove storage switch:competitive temp.profiles[0]
execute if data storage switch:competitive temp.profiles[0] run function switch:competitive/dialog/profiles/add with storage switch:competitive temp.profiles[0]

