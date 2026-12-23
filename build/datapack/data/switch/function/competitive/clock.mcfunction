
#> switch:competitive/clock
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/intermission
#			switch:competitive/points/begin
#

scoreboard players operation #total switch.competitive = #duration switch.competitive
scoreboard players operation #total switch.competitive *= #60 switch.data
execute store result score #elapsed switch.competitive run stopwatch query switch:competitive 1
scoreboard players operation #left switch.competitive = #total switch.competitive
scoreboard players operation #left switch.competitive -= #elapsed switch.competitive

scoreboard players operation #quarter switch.competitive = #elapsed switch.competitive
scoreboard players operation #quarter switch.competitive *= #4 switch.data
scoreboard players operation #quarter switch.competitive /= #total switch.competitive
execute if score #quarter switch.competitive matches 0.. run scoreboard players set #multiplier switch.competitive 100
execute if score #quarter switch.competitive matches 0.. run data modify storage switch:competitive factor set value "1"
execute if score #quarter switch.competitive matches 1.. run scoreboard players set #multiplier switch.competitive 110
execute if score #quarter switch.competitive matches 1.. run data modify storage switch:competitive factor set value "1.1"
execute if score #quarter switch.competitive matches 2.. run scoreboard players set #multiplier switch.competitive 125
execute if score #quarter switch.competitive matches 2.. run data modify storage switch:competitive factor set value "1.25"
execute if score #quarter switch.competitive matches 3.. run scoreboard players set #multiplier switch.competitive 150
execute if score #quarter switch.competitive matches 3.. run data modify storage switch:competitive factor set value "1.5"

# The ranking hides #hide minutes before the end, or by itself for the last hour, the last third of a session shorter than three hours
scoreboard players operation #hide_at switch.competitive = #total switch.competitive
scoreboard players operation #hide_at switch.competitive /= #3 switch.data
scoreboard players operation #hide_at switch.competitive < #3600 switch.data
execute unless score #hide switch.competitive matches -1 run scoreboard players operation #hide_at switch.competitive = #hide switch.competitive
execute unless score #hide switch.competitive matches -1 run scoreboard players operation #hide_at switch.competitive *= #60 switch.data
scoreboard players set #hidden switch.competitive 0
execute if score #left switch.competitive <= #hide_at switch.competitive run scoreboard players set #hidden switch.competitive 1

scoreboard players operation #minutes switch.competitive = #left switch.competitive
scoreboard players operation #minutes switch.competitive /= #60 switch.data
scoreboard players operation #hours switch.competitive = #minutes switch.competitive
scoreboard players operation #hours switch.competitive /= #60 switch.data
scoreboard players operation #minutes switch.competitive %= #60 switch.data

