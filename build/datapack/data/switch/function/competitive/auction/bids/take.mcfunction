
#> switch:competitive/auction/bids/take
#
# @executed	as @a[tag=!detached,sort=random,scores={switch.right_click=1..}] & at @s
#
# @within	switch:competitive/auction/bids/accept with storage switch:competitive temp
#
# @args		group (unknown)
#

$scoreboard players operation #group_$(group) switch.competitive.topaz -= #bid switch.competitive
$data modify storage switch:competitive auction.leader set from storage switch:competitive groups.$(group)

