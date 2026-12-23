
#> switch:competitive/points/capture
#
# @within	switch:competitive/points/tick
#

scoreboard players set #captured switch.competitive 1
scoreboard players set #results switch.competitive 1
tag @a remove switch.competitive.player
execute as @a[tag=!detached,scores={switch.competitive.group=1..}] if score @s switch.competitive.game = #game switch.competitive run tag @s add switch.competitive.player
execute store result score #players switch.competitive if entity @a[tag=switch.competitive.player]

scoreboard players set @a[tag=switch.competitive.player] switch.competitive.key 0
scoreboard players set @a[tag=switch.competitive.player] switch.competitive.rank 0
scoreboard players set @a[tag=switch.competitive.player] switch.competitive.earned 2
function switch:competitive/points/find_rule with storage switch:main
function switch:competitive/points/run_rule with storage switch:competitive temp
function switch:competitive/objects/outcomes
execute as @a[tag=switch.competitive.player] run function switch:competitive/points/award
function switch:competitive/objects/settle
scoreboard players add #since_auction switch.competitive 1
function switch:competitive/topaz/gain
function switch:competitive/shop/prices/fall

