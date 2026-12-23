
#> switch:competitive/auction/sale/write_deed
#
# @executed	as @a[tag=switch.auction.leader,limit=1]
#
# @within	switch:competitive/auction/sale/deliver [ as @a[tag=switch.auction.leader,limit=1] ]
#

data modify storage switch:competitive temp.deed set value {key:"auction",refund:0b}
data modify storage switch:competitive temp.deed.fr set from storage switch:competitive temp.aimed.fr
data modify storage switch:competitive temp.deed.en set from storage switch:competitive temp.aimed.en
data modify storage switch:competitive temp.deed.target_color set from storage switch:competitive temp.aimed.color
execute store result storage switch:competitive temp.deed.amount int 1 run scoreboard players get #bid switch.competitive
data modify storage switch:competitive temp.unit set value "points"
execute if score #bid switch.competitive matches ..1 run data modify storage switch:competitive temp.unit set value "point"
data modify storage switch:competitive temp.deed.unit set from storage switch:competitive temp.unit
function switch:competitive/history/note

