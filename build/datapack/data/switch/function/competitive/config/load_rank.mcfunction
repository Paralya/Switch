
#> switch:competitive/config/load_rank
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/load_profile with storage switch:competitive temp
#
# @args		rank (unknown)
#

$data modify storage switch:competitive config set from storage switch:competitive profiles[$(rank)].config

