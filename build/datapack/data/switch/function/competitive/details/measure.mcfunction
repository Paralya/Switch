
#> switch:competitive/details/measure
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/results
#

scoreboard players set #peak switch.competitive 1
scoreboard players set #any_won switch.competitive 0
scoreboard players set #any_taken switch.competitive 0
scoreboard players set #any_purchased switch.competitive 0
scoreboard players set #any_converted switch.competitive 0
scoreboard players set #any_lost switch.competitive 0
execute if data storage switch:competitive members[{group:1}] run function switch:competitive/details/measure_group {group:1}
execute if data storage switch:competitive members[{group:2}] run function switch:competitive/details/measure_group {group:2}
execute if data storage switch:competitive members[{group:3}] run function switch:competitive/details/measure_group {group:3}
execute if data storage switch:competitive members[{group:4}] run function switch:competitive/details/measure_group {group:4}
execute if data storage switch:competitive members[{group:5}] run function switch:competitive/details/measure_group {group:5}
execute if data storage switch:competitive members[{group:6}] run function switch:competitive/details/measure_group {group:6}
execute if data storage switch:competitive members[{group:7}] run function switch:competitive/details/measure_group {group:7}
execute if data storage switch:competitive members[{group:8}] run function switch:competitive/details/measure_group {group:8}
execute if data storage switch:competitive members[{group:9}] run function switch:competitive/details/measure_group {group:9}
execute if data storage switch:competitive members[{group:10}] run function switch:competitive/details/measure_group {group:10}
execute if data storage switch:competitive members[{group:11}] run function switch:competitive/details/measure_group {group:11}
execute if data storage switch:competitive members[{group:12}] run function switch:competitive/details/measure_group {group:12}
execute if data storage switch:competitive members[{group:13}] run function switch:competitive/details/measure_group {group:13}
execute if data storage switch:competitive members[{group:14}] run function switch:competitive/details/measure_group {group:14}
execute if data storage switch:competitive members[{group:15}] run function switch:competitive/details/measure_group {group:15}
execute if data storage switch:competitive members[{group:16}] run function switch:competitive/details/measure_group {group:16}
execute if data storage switch:competitive members[{group:17}] run function switch:competitive/details/measure_group {group:17}
execute if data storage switch:competitive members[{group:18}] run function switch:competitive/details/measure_group {group:18}
execute if data storage switch:competitive members[{group:19}] run function switch:competitive/details/measure_group {group:19}
execute if data storage switch:competitive members[{group:20}] run function switch:competitive/details/measure_group {group:20}
execute if data storage switch:competitive members[{group:21}] run function switch:competitive/details/measure_group {group:21}
execute if data storage switch:competitive members[{group:22}] run function switch:competitive/details/measure_group {group:22}
execute if data storage switch:competitive members[{group:23}] run function switch:competitive/details/measure_group {group:23}
execute if data storage switch:competitive members[{group:24}] run function switch:competitive/details/measure_group {group:24}

