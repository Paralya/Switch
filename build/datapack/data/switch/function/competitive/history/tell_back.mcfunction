
#> switch:competitive/history/tell_back
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/history/refund {group:1}
#			switch:competitive/history/refund {group:2}
#			switch:competitive/history/refund {group:3}
#			switch:competitive/history/refund {group:4}
#			switch:competitive/history/refund {group:5}
#			switch:competitive/history/refund {group:6}
#			switch:competitive/history/refund {group:7}
#			switch:competitive/history/refund {group:8}
#			switch:competitive/history/refund {group:9}
#			switch:competitive/history/refund {group:10}
#			switch:competitive/history/refund {group:11}
#			switch:competitive/history/refund {group:12}
#			switch:competitive/history/refund {group:13}
#			switch:competitive/history/refund {group:14}
#			switch:competitive/history/refund {group:15}
#			switch:competitive/history/refund {group:16}
#			switch:competitive/history/refund {group:17}
#			switch:competitive/history/refund {group:18}
#			switch:competitive/history/refund {group:19}
#			switch:competitive/history/refund {group:20}
#			switch:competitive/history/refund {group:21}
#			switch:competitive/history/refund {group:22}
#			switch:competitive/history/refund {group:23}
#			switch:competitive/history/refund {group:24}
#
# @args		group (int)
#

$scoreboard players set #group switch.competitive $(group)
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Le vote s'arrête\nVotre groupe récupère ce qu'il venait d'utiliser"]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "The vote stops\nYour group gets back what it had just used"]

