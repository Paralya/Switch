
#> switch:competitive/reveal/find_winner
#
# @within	switch:competitive/reveal/start with storage switch:competitive
#
# @args		last (unknown)
#

execute if data storage switch:main selections[0] run data modify storage switch:competitive temp.key set from storage switch:main selections[0].key
$execute if score #winner switch.competitive matches 0 if data storage switch:competitive temp{key:"$(last)"} run scoreboard players set #winner switch.competitive 1
execute if data storage switch:main selections[1] run data modify storage switch:competitive temp.key set from storage switch:main selections[1].key
$execute if score #winner switch.competitive matches 0 if data storage switch:competitive temp{key:"$(last)"} run scoreboard players set #winner switch.competitive 2
execute if data storage switch:main selections[2] run data modify storage switch:competitive temp.key set from storage switch:main selections[2].key
$execute if score #winner switch.competitive matches 0 if data storage switch:competitive temp{key:"$(last)"} run scoreboard players set #winner switch.competitive 3
execute if data storage switch:main selections[3] run data modify storage switch:competitive temp.key set from storage switch:main selections[3].key
$execute if score #winner switch.competitive matches 0 if data storage switch:competitive temp{key:"$(last)"} run scoreboard players set #winner switch.competitive 4
execute if data storage switch:main selections[4] run data modify storage switch:competitive temp.key set from storage switch:main selections[4].key
$execute if score #winner switch.competitive matches 0 if data storage switch:competitive temp{key:"$(last)"} run scoreboard players set #winner switch.competitive 5
execute if data storage switch:main selections[5] run data modify storage switch:competitive temp.key set from storage switch:main selections[5].key
$execute if score #winner switch.competitive matches 0 if data storage switch:competitive temp{key:"$(last)"} run scoreboard players set #winner switch.competitive 6
execute if data storage switch:main selections[6] run data modify storage switch:competitive temp.key set from storage switch:main selections[6].key
$execute if score #winner switch.competitive matches 0 if data storage switch:competitive temp{key:"$(last)"} run scoreboard players set #winner switch.competitive 7
execute if data storage switch:main selections[7] run data modify storage switch:competitive temp.key set from storage switch:main selections[7].key
$execute if score #winner switch.competitive matches 0 if data storage switch:competitive temp{key:"$(last)"} run scoreboard players set #winner switch.competitive 8

