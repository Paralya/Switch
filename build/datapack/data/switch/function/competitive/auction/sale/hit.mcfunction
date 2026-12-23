
#> switch:competitive/auction/sale/hit
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/step_11
#

execute as @a[tag=!detached] run function switch:competitive/auction/sale/say_sold
particle dust_pillar{block_state:"gold_block"} -27.5 101.25 -1999.5 1.4 0.1 1.4 0.4 90 force
particle item{item:{id:"minecraft:paper",components:{"minecraft:item_model":"switch:topaz"}}} -27.5 102.15 -1999.5 0.9 0.4 0.9 0.16 60 force
particle flash{color:-13312} -27.5 102.15 -1999.5 0 0 0 0 1 force
kill @e[tag=switch.auction.gem]
kill @e[tag=switch.auction.gone]
function switch:competitive/auction/sale/fireworks with storage switch:competitive auction.leader

