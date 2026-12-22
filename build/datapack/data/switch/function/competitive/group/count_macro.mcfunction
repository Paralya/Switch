
#> switch:competitive/group/count_macro
#
# @executed	as @a[tag=!detached,sort=random]
#
# @within	switch:competitive/group/count with storage switch:competitive temp
#
# @args		group (unknown)
#

$execute store result score #members switch.competitive if data storage switch:competitive members[{group:$(group)}]

