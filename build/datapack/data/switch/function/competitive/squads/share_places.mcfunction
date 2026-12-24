
#> switch:competitive/squads/share_places
#
# @within	switch:competitive/points/rank
#

execute as @a[tag=switch.competitive.captain] run function switch:competitive/squads/share_place
tag @a remove switch.competitive.captain

