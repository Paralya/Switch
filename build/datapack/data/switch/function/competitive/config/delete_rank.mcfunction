
#> switch:competitive/config/delete_rank
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/delete_profile with storage switch:competitive temp
#
# @args		rank (unknown)
#

$data remove storage switch:competitive profiles[$(rank)]

