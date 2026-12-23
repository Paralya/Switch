
#> switch:competitive/history/add
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/next with storage switch:competitive temp.deed
#
# @args		key (unknown)
#

execute if data storage switch:competitive temp.game run function switch:competitive/history/add_game with storage switch:competitive temp.game
$function switch:competitive/history/add_$(key) with storage switch:competitive temp.deed

