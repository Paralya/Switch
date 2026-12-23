
#> switch:competitive/auction/bids/offer
#
# @executed	as @a[tag=!detached,sort=random,scores={switch.right_click=1..}] & at @s
#
# @within	switch:competitive/auction/bids/click
#

execute if score @s switch.competitive.group = #bidder switch.competitive run return run function switch:competitive/auction/bids/refuse_leading
function switch:competitive/topaz/read
scoreboard players operation #offer switch.competitive = #bid switch.competitive
scoreboard players operation #offer switch.competitive += #raise switch.competitive
execute if score #topaz switch.competitive < #offer switch.competitive run return run function switch:competitive/auction/bids/refuse_poor
function switch:competitive/auction/bids/accept

