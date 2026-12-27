
#> switch:engine/signals/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:engine/start_state
#			switch:engine/launch_game/launch [ in switch:game ]
#

execute if score #state switch.competitive matches 2 unless data storage switch:main {current_game:"_coupdetat"} run function switch:competitive/points/begin

# Reset the game tick counter (drives the intro grace of the per-second signal, see signals/second)
scoreboard players set #game_ticks switch.data 0
scoreboard players set #remaining_players switch.data 0

# Log message
function switch:engine/log_message/game_started with storage switch:main

# Clear voting message
schedule clear switch:engine/voting_time/schedule_message

# Repair dependencies libraries
function #switch:dependencies

# Launch start signal
data modify storage switch:main input set value {id:""}
data modify storage switch:main input.id set from storage switch:main current_game
function switch:engine/signals/macro_start with storage switch:main input
function switch:engine/landing/start

# Start map intro explicitly in the game dimension: start_state can be reached from a server context (force start, coup d'état),
# and the cinematic drops players in the execution dimension
execute in switch:game run function switch:maps/intro_spread

function switch:community/game_started

# Increment total games played
execute if score #test_mode switch.data matches 1.. run return 1
data modify storage switch:main input set value {id:""}
data modify storage switch:main input.id set from storage switch:main current_game
function switch:stats/increment_minigame_played with storage switch:main input

