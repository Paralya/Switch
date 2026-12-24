
#> switch:competitive/squads/pick_mate
#
# @executed	in switch:game & positioned 10050 142 -11950 & rotated 0 0 & as @e[tag=switch.place_pillar,sort=random,limit=1]
#
# @within	switch:modes/pillars_of_fortune/choose_next {from:"switch.place_pillar",tag:"switch.next_pillar"}
#
# @args		from (string)
#			tag (string)
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
$tag @a[tag=$(from),predicate=switch:competitive/same_group,sort=random,limit=1] add $(tag)

