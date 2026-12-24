
#> switch:modes/pillars_of_fortune/choose_next
#
# @executed	in switch:game & positioned 10050 142 -11950 & rotated 0 0 & as @e[tag=switch.place_pillar,sort=random,limit=1]
#
# @within	switch:modes/pillars_of_fortune/place_one
#			switch:modes/pillars_of_fortune/place_ring
#

execute if score #squads switch.competitive matches 1 run function switch:competitive/squads/pick_mate {from:"switch.place_pillar",tag:"switch.next_pillar"}
execute unless entity @e[tag=switch.next_pillar] run tag @e[tag=switch.place_pillar,sort=random,limit=1] add switch.next_pillar

