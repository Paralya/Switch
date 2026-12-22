
#> switch:prestige/read_macro
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/read with storage switch:prestige shown
#
# @args		rank (unknown)
#			next_rank (unknown)
#			filled (unknown)
#

$data modify storage switch:prestige shown.badge set from storage switch:prestige badges[$(rank)]
$data modify storage switch:prestige shown.next_badge set from storage switch:prestige badges[$(next_rank)]
$data modify storage switch:prestige shown.bar set from storage switch:prestige bars[$(filled)]

