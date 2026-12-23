
#> switch:competitive/auction/draw
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/auction/start with storage switch:competitive temp
#
# @args		rank (unknown)
#

$execute store result score #lot switch.competitive run data get storage switch:competitive auction_bag[$(rank)]

