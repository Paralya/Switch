
#> switch:competitive/auction/bids/hud
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/bids/tick [ as @a[tag=!detached] ]
#			switch:competitive/auction/bids/accept [ as @a[tag=!detached] ]
#

execute unless score @s switch.competitive.group matches 1.. run return 0
function switch:competitive/topaz/read
execute if score @s switch.competitive.group = #bidder switch.competitive run return run function switch:competitive/auction/bids/hud_leading
execute if score #topaz switch.competitive <= #bid switch.competitive run return run function switch:competitive/auction/bids/hud_beaten
function switch:competitive/auction/bids/hud_open

