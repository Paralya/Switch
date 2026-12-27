
#> switch:prestige/ceremony/read_badge
#
# @executed	as @a[tag=switch.prestige.hero]
#
# @within	switch:prestige/ceremony/enlist with storage switch:prestige hero
#
# @args		rank (unknown)
#

$data modify storage switch:prestige hero.badge set from storage switch:prestige badges[$(rank)]

