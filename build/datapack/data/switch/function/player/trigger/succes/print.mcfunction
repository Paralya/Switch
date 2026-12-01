
#> switch:player/trigger/succes/print
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/succes/entry
#			switch:player/trigger/succes/print
#

data modify storage switch:temp temp set from storage switch:temp succes.entries[0]
execute if data storage switch:temp temp.fr run tellraw @s[scores={switch.lang=0}] {"nbt":"temp.fr","storage":"switch:temp","interpret":true}
execute if data storage switch:temp temp.en run tellraw @s[scores={switch.lang=1}] {"nbt":"temp.en","storage":"switch:temp","interpret":true}
execute unless data storage switch:temp temp.fr run function switch:player/translations/trigger_succes_line with storage switch:temp temp

data remove storage switch:temp succes.entries[0]
scoreboard players remove #succes_lines switch.data 1
execute if score #succes_lines switch.data matches 1.. if data storage switch:temp succes.entries[0] run function switch:player/trigger/succes/print

