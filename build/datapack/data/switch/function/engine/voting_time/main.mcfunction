
#> switch:engine/voting_time/main
#
# @within	switch:engine/start
#

gamerule minecraft:send_command_feedback false
scoreboard players set #engine_state switch.data 2
scoreboard players set #voting_timer switch.data 399
scoreboard players set #intro_launch switch.data 0

# Round 1: vote between groups of games (8 slots: 7 groups + random)
scoreboard players set #vote_round switch.data 1
scoreboard players set #vote_slots switch.data 8

execute store result score #modulo_rand switch.data run data get storage switch:main groups

# Setup the random choice options
scoreboard players set #fill_index switch.data 1
data modify storage bs:in random.weighted_choice.options set value []
data modify storage switch:temp copy set from storage switch:main groups
execute if data storage switch:temp copy[0] run function switch:engine/voting_time/add_option

# Setup the weights list
data modify storage bs:in random.weighted_choice.weights set value []
data modify storage switch:temp copy set from storage switch:main groups
execute if data storage switch:temp copy[0] run function switch:engine/voting_time/add_weights with storage switch:temp copy[0]

# Set the vote counts to 0
scoreboard players add #game_1 switch.data 0
scoreboard players set #game_2 switch.data 0
scoreboard players set #game_3 switch.data 0
scoreboard players set #game_4 switch.data 0
scoreboard players set #game_5 switch.data 0
scoreboard players set #game_6 switch.data 0
scoreboard players set #game_7 switch.data 0
scoreboard players set #game_8 switch.data 0
scoreboard players set #index switch.data 1

scoreboard players set #player_count switch.data 0
execute store result score #player_count switch.data if entity @a[tag=!detached]
scoreboard players set #max_tries switch.data 1000
function switch:engine/voting_time/select_random_games

data modify storage switch:main selections set value []

scoreboard players set #index switch.data 1
function switch:engine/voting_time/get/information

scoreboard players set #vote_game_1 switch.data 0
scoreboard players set #vote_game_2 switch.data 0
scoreboard players set #vote_game_3 switch.data 0
scoreboard players set #vote_game_4 switch.data 0
scoreboard players set #vote_game_5 switch.data 0
scoreboard players set #vote_game_6 switch.data 0
scoreboard players set #vote_game_7 switch.data 0
scoreboard players set #vote_game_8 switch.data 0
scoreboard players set @a switch.trigger.game_vote 0
function switch:sounds/vote/round_1
execute as @a[tag=!detached] run function switch:engine/voting_time/message

schedule function switch:engine/voting_time/tick 1t

