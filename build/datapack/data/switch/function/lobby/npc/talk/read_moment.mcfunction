
#> switch:lobby/npc/talk/read_moment
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/talk/advance with storage switch:npc
#
# @args		start (unknown)
#

$data modify storage switch:npc now set from storage switch:npc moments[$(start)]

