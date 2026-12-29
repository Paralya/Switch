
#> switch:suggestions/trigger
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/main
#

scoreboard players operation #value switch.data = @s switch.trigger.suggestions
scoreboard players set @s switch.trigger.suggestions 0
execute unless entity @s[tag=switch.suggestions.reader] run return fail

execute if score #value switch.data matches 3 run return run dialog clear @s
scoreboard players set #shown switch.data 0
execute if score #value switch.data matches 2 run scoreboard players set #shown switch.data 1
execute if score #value switch.data matches ..9 run return run function switch:suggestions/list/main

data modify storage switch:suggestions view set value {n:0}
scoreboard players operation #number switch.data = #value switch.data
execute store result storage switch:suggestions view.n int 1 run scoreboard players operation #number switch.data /= #10 switch.data
scoreboard players operation #value switch.data %= #10 switch.data
function switch:suggestions/act with storage switch:suggestions view

