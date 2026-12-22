
#> switch:competitive/shop/read_game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/boost_slot with storage switch:competitive temp
#			switch:competitive/shop/halve_slot with storage switch:competitive temp
#
# @args		index (unknown)
#

data modify storage switch:competitive selections set value []
$data modify storage switch:competitive selections append from storage switch:main selections[$(index)]

