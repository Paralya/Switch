
#> switch:competitive/dialog/players/count_others
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_receiver
#			switch:competitive/objects/choose_curse
#			switch:competitive/objects/choose_theft
#			switch:competitive/objects/choose_hex
#

execute store result score #others switch.competitive if data storage switch:competitive members[]
function switch:competitive/group/count_mine
scoreboard players operation #others switch.competitive -= #members switch.competitive

