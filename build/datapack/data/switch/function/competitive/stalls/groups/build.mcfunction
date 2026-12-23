
#> switch:competitive/stalls/groups/build
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/crowd
#

kill @e[tag=switch.competitive.stall.group]
data modify storage switch:competitive temp.left set value []
execute if data storage switch:competitive members[{group:1}] run function switch:competitive/stalls/groups/take {group:1}
execute if data storage switch:competitive members[{group:2}] run function switch:competitive/stalls/groups/take {group:2}
execute if data storage switch:competitive members[{group:3}] run function switch:competitive/stalls/groups/take {group:3}
execute if data storage switch:competitive members[{group:4}] run function switch:competitive/stalls/groups/take {group:4}
execute if data storage switch:competitive members[{group:5}] run function switch:competitive/stalls/groups/take {group:5}
execute if data storage switch:competitive members[{group:6}] run function switch:competitive/stalls/groups/take {group:6}
execute if data storage switch:competitive members[{group:7}] run function switch:competitive/stalls/groups/take {group:7}
execute if data storage switch:competitive members[{group:8}] run function switch:competitive/stalls/groups/take {group:8}
execute if data storage switch:competitive members[{group:9}] run function switch:competitive/stalls/groups/take {group:9}
execute if data storage switch:competitive members[{group:10}] run function switch:competitive/stalls/groups/take {group:10}
execute if data storage switch:competitive members[{group:11}] run function switch:competitive/stalls/groups/take {group:11}
execute if data storage switch:competitive members[{group:12}] run function switch:competitive/stalls/groups/take {group:12}
execute if data storage switch:competitive members[{group:13}] run function switch:competitive/stalls/groups/take {group:13}
execute if data storage switch:competitive members[{group:14}] run function switch:competitive/stalls/groups/take {group:14}
execute if data storage switch:competitive members[{group:15}] run function switch:competitive/stalls/groups/take {group:15}
execute if data storage switch:competitive members[{group:16}] run function switch:competitive/stalls/groups/take {group:16}
execute if data storage switch:competitive members[{group:17}] run function switch:competitive/stalls/groups/take {group:17}
execute if data storage switch:competitive members[{group:18}] run function switch:competitive/stalls/groups/take {group:18}
execute if data storage switch:competitive members[{group:19}] run function switch:competitive/stalls/groups/take {group:19}
execute if data storage switch:competitive members[{group:20}] run function switch:competitive/stalls/groups/take {group:20}
execute if data storage switch:competitive members[{group:21}] run function switch:competitive/stalls/groups/take {group:21}
execute if data storage switch:competitive members[{group:22}] run function switch:competitive/stalls/groups/take {group:22}
execute if data storage switch:competitive members[{group:23}] run function switch:competitive/stalls/groups/take {group:23}
execute if data storage switch:competitive members[{group:24}] run function switch:competitive/stalls/groups/take {group:24}
execute store result score #cards switch.competitive if data storage switch:competitive temp.left[]
data modify storage switch:competitive temp.places set from storage switch:competitive places.groups_24
execute if score #cards switch.competitive matches ..16 run data modify storage switch:competitive temp.places set from storage switch:competitive places.groups_16
execute if score #cards switch.competitive matches ..6 run data modify storage switch:competitive temp.places set from storage switch:competitive places.groups_6
execute if data storage switch:competitive temp.left[0] run function switch:competitive/stalls/groups/next

