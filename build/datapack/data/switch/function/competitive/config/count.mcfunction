
#> switch:competitive/config/count
#
# @within	switch:competitive/dialog/home/main
#			switch:competitive/dialog/games/main
#

# Opening the session attaches the host reading the menu
function switch:competitive/config/read
execute store result score #present switch.competitive if entity @a[tag=!detached]
execute if score #state switch.competitive matches 0 if entity @s[tag=detached] run scoreboard players add #present switch.competitive 1
scoreboard players operation #places switch.competitive = #size switch.competitive
scoreboard players operation #places switch.competitive *= #24 switch.data

# A full vote holds the options and the random game, drawn without the last game played
scoreboard players operation #needed switch.competitive = #options switch.competitive
scoreboard players add #needed switch.competitive 2

scoreboard players set #enabled switch.competitive 0
scoreboard players set #playable switch.competitive 0
data modify storage switch:competitive temp.entries set from storage switch:competitive entries
function switch:competitive/config/count_entry with storage switch:competitive temp.entries[0]
execute store result storage switch:competitive temp.counts.present int 1 run scoreboard players get #present switch.competitive
execute store result storage switch:competitive temp.counts.places int 1 run scoreboard players get #places switch.competitive
execute store result storage switch:competitive temp.counts.enabled int 1 run scoreboard players get #enabled switch.competitive
execute store result storage switch:competitive temp.counts.playable int 1 run scoreboard players get #playable switch.competitive
execute store result storage switch:competitive temp.counts.needed int 1 run scoreboard players get #needed switch.competitive

