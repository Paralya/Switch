
#> switch:prestige/stage/rise
#
# @executed	at @s
#
# @within	switch:prestige/stage/impact [ at @s ]
#

execute if score @s switch.data matches 2 run tp @s ~ ~0.3 ~
execute if score @s switch.data matches 4 run tp @s ~ ~0.3 ~
rotate @s 180 -30
attribute @s scale base set 1.3
execute if score #heroes switch.data matches 2.. run data modify entity @s CustomName set from entity @s profile.name
execute if score #heroes switch.data matches 2.. run data modify entity @s CustomNameVisible set value true
particle item{item:{id:"stone",components:{"minecraft:item_model":"switch:sapphire"}}} ~ ~1.2 ~ 0.2 0.4 0.2 0.45 260 force @a[tag=switch.prestige.seated]
particle end_rod ~ ~1.2 ~ 0.3 0.5 0.3 0.35 160 force @a[tag=switch.prestige.seated]

