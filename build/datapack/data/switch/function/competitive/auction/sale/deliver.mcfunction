
#> switch:competitive/auction/sale/deliver
#
# @within	switch:competitive/auction/sale/start with storage switch:competitive temp
#
# @args		group (unknown)
#

# Nobody bid, or the host removed the group that did
$execute unless data storage switch:competitive members[{group:$(group)}] run return fail
scoreboard players set #sold switch.competitive 1
$execute if score #lot switch.competitive matches 0 run scoreboard players add #group_$(group) switch.competitive.own_immunity 1
$execute if score #lot switch.competitive matches 1 run scoreboard players add #group_$(group) switch.competitive.own_theft 1
$execute if score #lot switch.competitive matches 2 run scoreboard players add #group_$(group) switch.competitive.own_hex 1
$execute if score #lot switch.competitive matches 3 run scoreboard players add #group_$(group) switch.competitive.own_blessing 1
$execute if score #lot switch.competitive matches 4 run scoreboard players add #group_$(group) switch.competitive.own_coup 1
execute store result storage switch:competitive temp.rank int 1 run scoreboard players get #bag_rank switch.competitive
function switch:competitive/auction/sale/take_out with storage switch:competitive temp

data modify storage switch:competitive temp.aimed set from storage switch:competitive auction.object
execute as @a[tag=switch.auction.leader,limit=1] run function switch:competitive/auction/sale/write_deed

