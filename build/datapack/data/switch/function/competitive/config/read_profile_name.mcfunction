
#> switch:competitive/config/read_profile_name
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/ask_delete with storage switch:competitive temp
#
# @args		rank (unknown)
#

$data modify storage switch:competitive temp.name set from storage switch:competitive profiles[$(rank)].name

