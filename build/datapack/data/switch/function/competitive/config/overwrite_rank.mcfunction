
#> switch:competitive/config/overwrite_rank
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/overwrite_profile with storage switch:competitive temp
#
# @args		rank (unknown)
#

$execute if data storage switch:competitive profiles[$(rank)] run data modify storage switch:competitive profiles[$(rank)].config set from storage switch:competitive config

