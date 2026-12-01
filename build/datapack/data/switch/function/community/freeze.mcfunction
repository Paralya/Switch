
#> switch:community/freeze
#
# @within	switch:community/reach with storage switch:community reached
#
# @args		o (unknown)
#			tier (unknown)
#

$data modify storage switch:community pending append from storage switch:community tiers.$(o)_$(tier)
execute store result storage switch:community pending[-1].frozen int 1 run scoreboard players get #next_id switch.id

