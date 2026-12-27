
#> switch:modes/infected/secrets/lost_graveyard/ingot_set_owner
#
# @executed	at @s
#
# @within	switch:modes/infected/secrets/lost_graveyard/item_tick
#

scoreboard players add @a[tag=!detached,team=switch.temp.human] switch.temp.took_ingot 0
data modify entity @s Owner set value [I;1,1,1,1]
data modify entity @s Owner set from entity @p[tag=!detached,team=switch.temp.human,scores={switch.temp.took_ingot=0}] UUID

