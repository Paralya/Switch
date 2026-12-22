
#> switch:competitive/ceremony/start
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/finish
#

data modify storage switch:competitive podium set from storage switch:competitive temp.rows
data modify storage switch:competitive crowd set value []
data modify storage switch:competitive crowd append from storage switch:competitive podium[].members[]
execute if data storage switch:competitive podium[0] run function switch:competitive/ceremony/leave_crowd with storage switch:competitive podium[0]
execute if data storage switch:competitive podium[1] run function switch:competitive/ceremony/leave_crowd with storage switch:competitive podium[1]
execute if data storage switch:competitive podium[2] run function switch:competitive/ceremony/leave_crowd with storage switch:competitive podium[2]
execute store result score #finale_groups switch.data if data storage switch:competitive podium[]
execute if score #finale_groups switch.data matches 0 run return run function switch:competitive/results
execute if score #finale_groups switch.data matches 3.. run scoreboard players set #finale_groups switch.data 3

tag @a[tag=!detached] add switch.competitive.viewer
tag @a[tag=switch.competitive.spectator,gamemode=spectator] add switch.competitive.viewer
scoreboard players set #finale_count switch.data 0
stopsound @a[tag=switch.competitive.viewer]
scoreboard players set #finale_step switch.data 0
scoreboard players set #finale_ticks switch.data 0
scoreboard players set #finale_active switch.data 1

