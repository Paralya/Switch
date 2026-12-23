
#> switch:competitive/auction/bids/refund_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/auction/bids/refund with storage switch:competitive temp
#
# @args		group (unknown)
#

$scoreboard players operation #group_$(group) switch.competitive.topaz += #bid switch.competitive

