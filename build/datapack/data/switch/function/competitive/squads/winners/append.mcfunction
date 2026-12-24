
#> switch:competitive/squads/winners/append
#
# @executed	as @a[tag=switch.competitive.uncounted]
#
# @within	switch:competitive/squads/winners/name_group with storage switch:competitive temp
#
# @args		group (unknown)
#

$data modify storage switch:competitive temp.winners_fr append from storage switch:competitive groups.$(group).label_fr
$data modify storage switch:competitive temp.winners_en append from storage switch:competitive groups.$(group).label_en

