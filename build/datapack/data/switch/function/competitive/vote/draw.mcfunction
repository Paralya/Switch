
#> switch:competitive/vote/draw
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/vote/start
#			switch:competitive/vote/draw
#

execute store result score #modulo_rand switch.data if data storage switch:competitive temp.pool[]
execute if score #modulo_rand switch.data matches 0 run return 0
function switch:utils/get_random/main
execute store result storage switch:competitive temp.rank int 1 run scoreboard players get #random switch.data
function switch:competitive/vote/take with storage switch:competitive temp

scoreboard players remove #draws switch.competitive 1
execute if score #draws switch.competitive matches 1.. run function switch:competitive/vote/draw

