
#> switch:competitive/stalls/pay
#
# @executed	at @s
#
# @within	switch:competitive/stalls/answer with storage switch:competitive temp.sold [ at @s ]
#
# @args		x (double)
#			z (double)
#

$execute anchored eyes positioned ^0.4 ^-0.5 ^1.1 run particle trail{color:15764028,target:[$(x),103,$(z)],duration:12} ~ ~ ~ 0.12 0.12 0.12 0 26 force @s
$particle item{item:{id:"minecraft:paper",components:{"minecraft:item_model":"switch:topaz"}}} $(x) 103 $(z) 0.4 0.35 0.2 0.05 14 force @s

