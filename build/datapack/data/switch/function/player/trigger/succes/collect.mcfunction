
#> switch:player/trigger/succes/collect
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/succes/entry with storage switch:temp ids[0]
#			switch:player/trigger/succes/collect with storage switch:temp ids[0]
#
# @args		id (unknown)
#

$data modify storage switch:temp succes.entries append from storage switch:advancements all[{id:$(id)}]
$execute if entity @a[tag=switch.succes_shown,advancements={switch:visible/$(id)=true}] run scoreboard players add #succes_done switch.data 1
data remove storage switch:temp ids[0]
execute if data storage switch:temp ids[0] run function switch:player/trigger/succes/collect with storage switch:temp ids[0]

