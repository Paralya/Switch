
#> switch:competitive/history/next
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/build
#			switch:competitive/history/next
#

data modify storage switch:competitive temp.deed set from storage switch:competitive temp.left[0]
execute if data storage switch:competitive temp.deed{key:"game"} run data modify storage switch:competitive temp.game set from storage switch:competitive temp.deed
execute unless data storage switch:competitive temp.deed{key:"game"} run function switch:competitive/history/add with storage switch:competitive temp.deed
data remove storage switch:competitive temp.left[0]
execute if data storage switch:competitive temp.left[0] run function switch:competitive/history/next

