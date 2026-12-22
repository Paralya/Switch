
#> switch:competitive/topaz/gain
#
# @within	switch:competitive/points/capture
#

# The last third is one group out of 2 to 4, two out of 5 to 7, and so on, plus the ones tied with them
function switch:competitive/board/rank
execute store result score #ranked switch.competitive if data storage switch:competitive temp.rows[]
scoreboard players operation #last_third switch.competitive = #ranked switch.competitive
scoreboard players add #last_third switch.competitive 1
scoreboard players operation #last_third switch.competitive /= #3 switch.data

scoreboard players set #threshold switch.competitive -1
scoreboard players operation #ranked switch.competitive -= #last_third switch.competitive
execute store result storage switch:competitive temp.first int 1 run scoreboard players get #ranked switch.competitive
execute if score #last_third switch.competitive matches 1.. run function switch:competitive/topaz/read_threshold with storage switch:competitive temp
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=1}] run function switch:competitive/topaz/earn {group:1}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=2}] run function switch:competitive/topaz/earn {group:2}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=3}] run function switch:competitive/topaz/earn {group:3}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=4}] run function switch:competitive/topaz/earn {group:4}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=5}] run function switch:competitive/topaz/earn {group:5}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=6}] run function switch:competitive/topaz/earn {group:6}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=7}] run function switch:competitive/topaz/earn {group:7}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=8}] run function switch:competitive/topaz/earn {group:8}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=9}] run function switch:competitive/topaz/earn {group:9}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=10}] run function switch:competitive/topaz/earn {group:10}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=11}] run function switch:competitive/topaz/earn {group:11}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=12}] run function switch:competitive/topaz/earn {group:12}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=13}] run function switch:competitive/topaz/earn {group:13}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=14}] run function switch:competitive/topaz/earn {group:14}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=15}] run function switch:competitive/topaz/earn {group:15}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=16}] run function switch:competitive/topaz/earn {group:16}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=17}] run function switch:competitive/topaz/earn {group:17}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=18}] run function switch:competitive/topaz/earn {group:18}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=19}] run function switch:competitive/topaz/earn {group:19}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=20}] run function switch:competitive/topaz/earn {group:20}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=21}] run function switch:competitive/topaz/earn {group:21}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=22}] run function switch:competitive/topaz/earn {group:22}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=23}] run function switch:competitive/topaz/earn {group:23}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=24}] run function switch:competitive/topaz/earn {group:24}

