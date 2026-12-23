
#> switch:competitive/vote/start
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/intermission
#			switch:competitive/vote/start_again
#			switch:competitive/vote/tick
#			switch:competitive/auction/leave
#

# Every game the settings allow for this number of players, but the last one played unless no other is left
execute store result score #player_count switch.data if entity @a[tag=!detached]
data modify storage switch:competitive temp.entries set from storage switch:competitive entries
data modify storage switch:competitive temp.pool set value []
function switch:competitive/vote/filter with storage switch:competitive temp.entries[0]
execute unless data storage switch:competitive temp.pool[0] if data storage switch:competitive last run return run function switch:competitive/vote/start_again

# The random slot is one more game of the same draw, under another name
data modify storage switch:main selections set value []
scoreboard players operation #draws switch.competitive = #options switch.competitive
function switch:competitive/vote/draw
execute store result score #offered switch.competitive if data storage switch:main selections[]
scoreboard players set #draws switch.competitive 1
function switch:competitive/vote/draw
execute store result score #vote_slots switch.data if data storage switch:main selections[]
execute if score #vote_slots switch.data > #offered switch.competitive run function switch:competitive/vote/hide_random

# One vote in two is anonymous
scoreboard players operation #anonymous switch.competitive = #game switch.competitive
scoreboard players operation #anonymous switch.competitive %= #2 switch.data

scoreboard players set #vote_round switch.data 3
scoreboard players set #reveal switch.competitive 0
scoreboard players set #vote_game_1 switch.data 0
scoreboard players set #vote_game_2 switch.data 0
scoreboard players set #vote_game_3 switch.data 0
scoreboard players set #vote_game_4 switch.data 0
scoreboard players set #vote_game_5 switch.data 0
scoreboard players set #vote_game_6 switch.data 0
scoreboard players set #vote_game_7 switch.data 0
scoreboard players set #vote_game_8 switch.data 0
scoreboard players reset * switch.competitive.extra
scoreboard players reset * switch.competitive.cursed
scoreboard players set #boost_1 switch.competitive 0
scoreboard players set #boost_2 switch.competitive 0
scoreboard players set #boost_3 switch.competitive 0
scoreboard players set #boost_4 switch.competitive 0
scoreboard players set #boost_5 switch.competitive 0
scoreboard players set #boost_6 switch.competitive 0
scoreboard players set #boost_7 switch.competitive 0
scoreboard players set #boost_8 switch.competitive 0
scoreboard players set #halve_1 switch.competitive 0
scoreboard players set #halve_2 switch.competitive 0
scoreboard players set #halve_3 switch.competitive 0
scoreboard players set #halve_4 switch.competitive 0
scoreboard players set #halve_5 switch.competitive 0
scoreboard players set #halve_6 switch.competitive 0
scoreboard players set #halve_7 switch.competitive 0
scoreboard players set #halve_8 switch.competitive 0
scoreboard players set #immunity_1 switch.competitive 0
scoreboard players set #immunity_2 switch.competitive 0
scoreboard players set #immunity_3 switch.competitive 0
scoreboard players set #immunity_4 switch.competitive 0
scoreboard players set #immunity_5 switch.competitive 0
scoreboard players set #immunity_6 switch.competitive 0
scoreboard players set #immunity_7 switch.competitive 0
scoreboard players set #immunity_8 switch.competitive 0
scoreboard players set @a switch.trigger.game_vote 0
scoreboard players operation #voting_timer switch.data = #vote switch.competitive
scoreboard players operation #voting_timer switch.data *= #20 switch.data
execute if score #vote_slots switch.data matches 0 run scoreboard players set #voting_timer switch.data 100
execute if score #vote_slots switch.data matches 1.. as @a[tag=!detached] run function switch:engine/voting_time/message
execute as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s

