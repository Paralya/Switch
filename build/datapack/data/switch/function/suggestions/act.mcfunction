
#> switch:suggestions/act
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:suggestions/trigger with storage switch:suggestions view
#
# @args		n (int)
#

$execute unless data storage switch:suggestions list[{n:$(n)}] run return run function switch:suggestions/list/main
$execute store result score #shown switch.data run data get storage switch:suggestions list[{n:$(n)}].done
$execute if score #value switch.data matches 1 run data modify storage switch:suggestions list[{n:$(n)}].done set value 1b
$execute if score #value switch.data matches 2 run data modify storage switch:suggestions list[{n:$(n)}].done set value 0b
$execute if score #value switch.data matches 4 run data remove storage switch:suggestions list[{n:$(n)}]
execute unless score #value switch.data matches 0 unless score #value switch.data matches 3 run return run function switch:suggestions/list/main

$data modify storage switch:suggestions view set from storage switch:suggestions list[{n:$(n)}]
execute if score #value switch.data matches 3 run scoreboard players set #shown switch.data 2
function switch:suggestions/read/main

