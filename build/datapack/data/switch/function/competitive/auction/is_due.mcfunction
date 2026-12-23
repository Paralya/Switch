
#> switch:competitive/auction/is_due
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/intermission
#

execute unless score #since_auction switch.competitive matches 3.. run return fail

# Two groups at least have to be there, and one of them able to open
scoreboard players set #bidders switch.competitive 0
scoreboard players set #able switch.competitive 0
execute if entity @a[tag=!detached,scores={switch.competitive.group=1}] run function switch:competitive/auction/count_group {group:1}
execute if entity @a[tag=!detached,scores={switch.competitive.group=2}] run function switch:competitive/auction/count_group {group:2}
execute if entity @a[tag=!detached,scores={switch.competitive.group=3}] run function switch:competitive/auction/count_group {group:3}
execute if entity @a[tag=!detached,scores={switch.competitive.group=4}] run function switch:competitive/auction/count_group {group:4}
execute if entity @a[tag=!detached,scores={switch.competitive.group=5}] run function switch:competitive/auction/count_group {group:5}
execute if entity @a[tag=!detached,scores={switch.competitive.group=6}] run function switch:competitive/auction/count_group {group:6}
execute if entity @a[tag=!detached,scores={switch.competitive.group=7}] run function switch:competitive/auction/count_group {group:7}
execute if entity @a[tag=!detached,scores={switch.competitive.group=8}] run function switch:competitive/auction/count_group {group:8}
execute if entity @a[tag=!detached,scores={switch.competitive.group=9}] run function switch:competitive/auction/count_group {group:9}
execute if entity @a[tag=!detached,scores={switch.competitive.group=10}] run function switch:competitive/auction/count_group {group:10}
execute if entity @a[tag=!detached,scores={switch.competitive.group=11}] run function switch:competitive/auction/count_group {group:11}
execute if entity @a[tag=!detached,scores={switch.competitive.group=12}] run function switch:competitive/auction/count_group {group:12}
execute if entity @a[tag=!detached,scores={switch.competitive.group=13}] run function switch:competitive/auction/count_group {group:13}
execute if entity @a[tag=!detached,scores={switch.competitive.group=14}] run function switch:competitive/auction/count_group {group:14}
execute if entity @a[tag=!detached,scores={switch.competitive.group=15}] run function switch:competitive/auction/count_group {group:15}
execute if entity @a[tag=!detached,scores={switch.competitive.group=16}] run function switch:competitive/auction/count_group {group:16}
execute if entity @a[tag=!detached,scores={switch.competitive.group=17}] run function switch:competitive/auction/count_group {group:17}
execute if entity @a[tag=!detached,scores={switch.competitive.group=18}] run function switch:competitive/auction/count_group {group:18}
execute if entity @a[tag=!detached,scores={switch.competitive.group=19}] run function switch:competitive/auction/count_group {group:19}
execute if entity @a[tag=!detached,scores={switch.competitive.group=20}] run function switch:competitive/auction/count_group {group:20}
execute if entity @a[tag=!detached,scores={switch.competitive.group=21}] run function switch:competitive/auction/count_group {group:21}
execute if entity @a[tag=!detached,scores={switch.competitive.group=22}] run function switch:competitive/auction/count_group {group:22}
execute if entity @a[tag=!detached,scores={switch.competitive.group=23}] run function switch:competitive/auction/count_group {group:23}
execute if entity @a[tag=!detached,scores={switch.competitive.group=24}] run function switch:competitive/auction/count_group {group:24}
execute unless score #bidders switch.competitive matches 2.. run return fail
execute unless score #able switch.competitive matches 1.. run return fail
return 1

