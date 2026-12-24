
#> switch:competitive/camps/deal_small
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/small {share:$(roles)}
#
# @args		share (int)
#

function switch:competitive/camps/begin
scoreboard players set @a[tag=!detached] switch.competitive.camp 2
scoreboard players add @a[tag=!detached] switch.competitive.small 0

# #seats of the small camp, rounded up
$scoreboard players set #share switch.competitive $(share)
scoreboard players operation #seats switch.competitive = #present switch.competitive
scoreboard players operation #seats switch.competitive += #share switch.competitive
scoreboard players remove #seats switch.competitive 1
scoreboard players operation #seats switch.competitive /= #share switch.competitive
function switch:competitive/camps/seat_group

