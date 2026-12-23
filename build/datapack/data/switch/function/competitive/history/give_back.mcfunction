
#> switch:competitive/history/give_back
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/refund with storage switch:competitive temp.left[0]
#			switch:competitive/history/give_back with storage switch:competitive temp.left[0]
#
# @args		group (unknown)
#			key (unknown)
#

$scoreboard players add #group_$(group) switch.competitive.own_$(key) 1
$scoreboard players set #back_$(group) switch.competitive 1
data remove storage switch:competitive temp.left[0]
execute if data storage switch:competitive temp.left[0] run function switch:competitive/history/give_back with storage switch:competitive temp.left[0]

