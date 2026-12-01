
#> switch:community/reach
#
# @within	switch:community/second {o:"games"}
#			switch:community/second {o:"kills"}
#			switch:community/second {o:"deaths"}
#			switch:community/second {o:"wins"}
#			switch:community/second {o:"hours"}
#			switch:community/second {o:"advancements"}
#			switch:community/second {o:"ratings"}
#			switch:community/second {o:"players"}
#			switch:community/second {o:"online_record"}
#			switch:community/second {o:"winners"}
#			switch:community/second {o:"jumpers"}
#			switch:community/second {o:"world_tour"}
#			switch:community/second {o:"sapphires_spent"}
#
# @args		o (string)
#

$scoreboard players add #tier_$(o) switch.community 1
$execute store result storage switch:community reached.tier int 1 run scoreboard players get #tier_$(o) switch.community
$data modify storage switch:community reached.o set value "$(o)"
function switch:community/freeze with storage switch:community reached

$function switch:community/$(o)/tiers
$bossbar set switch:community/$(o)/fr visible false
$bossbar set switch:community/$(o)/en visible false

