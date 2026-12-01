
#> switch:player/trigger/succes/skip
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/succes/entry
#			switch:player/trigger/succes/skip
#

data remove storage switch:temp succes.entries[0]
scoreboard players remove #succes_skip switch.data 1
execute if score #succes_skip switch.data matches 1.. if data storage switch:temp succes.entries[0] run function switch:player/trigger/succes/skip

