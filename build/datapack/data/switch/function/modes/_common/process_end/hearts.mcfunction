
#> switch:modes/_common/process_end/hearts
#
# @executed	as @r[tag=!detached,gamemode=!spectator]
#
# @within	switch:modes/_common/process_end/winner_by_health [ as @r[tag=!detached,gamemode=!spectator] ]
#			switch:modes/_common/process_end/winner_health
#

execute store result score #hearts switch.data run data get entity @s Health 5
execute if score #hearts switch.data matches ..0 run scoreboard players set #hearts switch.data 1

data modify storage switch:temp hearts set value {fr_unit:" coeurs restants",en_unit:" hearts left"}
execute if score #hearts switch.data matches ..19 run data modify storage switch:temp hearts.fr_unit set value " coeur restant"
execute if score #hearts switch.data matches 10 run data modify storage switch:temp hearts.en_unit set value " heart left"

scoreboard players operation #tenths switch.data = #hearts switch.data
scoreboard players operation #tenths switch.data %= #10 switch.data
execute store result storage switch:temp hearts.tenths int 1 run scoreboard players get #tenths switch.data
execute store result storage switch:temp hearts.whole int 1 run scoreboard players operation #hearts switch.data /= #10 switch.data
function switch:modes/_common/process_end/hearts_text with storage switch:temp hearts

