
#> switch:competitive/objects/coup/list
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/choose_coup/main with storage switch:competitive temp.entries[0]
#			switch:competitive/objects/coup/list with storage switch:competitive temp.entries[0]
#
# @args		key (unknown)
#			min_players (unknown)
#			max_players (unknown)
#

$function switch:competitive/objects/coup/check {key:"$(key)",min_players:$(min_players),max_players:$(max_players)}
execute store result storage switch:competitive temp.trigger int 1 run scoreboard players get #rank switch.competitive
execute if score #keep switch.data matches 1 run function switch:competitive/objects/coup/add_game with storage switch:competitive temp

scoreboard players add #rank switch.competitive 1
data remove storage switch:competitive temp.entries[0]
execute if data storage switch:competitive temp.entries[0] run function switch:competitive/objects/coup/list with storage switch:competitive temp.entries[0]

