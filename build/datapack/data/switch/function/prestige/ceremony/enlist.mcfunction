
#> switch:prestige/ceremony/enlist
#
# @executed	as @a[tag=switch.prestige.hero]
#
# @within	switch:prestige/ceremony/start [ as @a[tag=switch.prestige.hero] ]
#

execute store result score @s switch.prestige.slot run scoreboard players add #heroes switch.data 1
scoreboard players operation #rank switch.data = @s switch.prestige
scoreboard players add #rank switch.data 1
execute if score #heroes switch.data matches 2.. unless score #rank switch.data = #level switch.data run scoreboard players set #mixed_levels switch.data 1
scoreboard players operation #level switch.data > #rank switch.data

data modify storage switch:prestige hero set value {}
execute store result storage switch:prestige hero.slot int 1 run scoreboard players get @s switch.prestige.slot
execute store result storage switch:prestige hero.rank int 1 run scoreboard players get #rank switch.data
function switch:prestige/ceremony/read_badge with storage switch:prestige hero
data modify storage switch:prestige ceremony.heroes append from storage switch:prestige hero

