
#> switch:competitive/request/find_refusal
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/request/ask with storage switch:competitive temp
#
# @args		id (unknown)
#			group (unknown)
#

$execute if data storage switch:competitive refusals[{id:$(id),group:$(group)}] run scoreboard players set #refused switch.competitive 1

