
#> switch:player/joined
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/tick
#			switch:prestige/ceremony/viewer/rejoin [ at @s ]
#			switch:welcome/arrive
#

execute unless score #squads switch.competitive matches 1 run tag @s remove switch.watcher
# engine/stop only reaches the players online: a winner who had left would take the title of a later game
tag @s remove switch.end_winner
# A player who left during a prestige ceremony comes back in the middle of its stage: the rest runs from where they were before it
execute if entity @s[tag=switch.prestige.viewer] run return run function switch:prestige/ceremony/viewer/rejoin

# Before the effects are taken off, which also takes off the tag
execute if entity @s[tag=switch.in_map_intro] if score #engine_state switch.data matches 3 if score @s switch.last_total_games = total_games switch.last_total_games run function switch:maps/intro_spot/rejoin

# A post effect is saved with the player, so leaving during a card or a game would bring it back
function switch:engine/launch_game/intro/remove
function switch:engine/role_card/remove
function switch:engine/ambiance/remove
posteffect remove @s switch:welcome/wake
execute if entity @s[tag=switch.competitive.viewer] run function switch:competitive/ceremony/leave
execute if entity @s[tag=switch.competitive.in_shop] run function switch:competitive/stalls/leave

# Add 0 to every shop score
function switch:shop/initialize_shop_scores

# Check if new username
function switch:player/username_change/check

# Update advancements just in case
function switch:modes/infected/advancements/maxed_upgrades
function switch:modes/sheepwars/advancements/maxed_upgrades
execute if entity @s[advancements={switch:tutorial=true,switch:a_switch=false}] run function switch:player/tutorial/grant_root
function switch:advancements/update_percentages
function switch:community/grant

# Update player storage
function switch:player/update_stats_storage/main
function switch:stats/async/sort_player_stats

# On détecte si c'est une reconnexion ou non
scoreboard players set #reconnect switch.data 0
execute if score @s switch.last_total_games = total_games switch.last_total_games run scoreboard players set #reconnect switch.data 1

# Si ce n'est pas une reconnexion, on reset ses attributs
execute if score #reconnect switch.data matches 0 run function switch:utils/reset_attributes

# A match of MC Guns System that ended without this player, whose reset would undo what the running game gives them
execute if score @s mgs.mp.in_game matches 1 unless score #cod_playing switch.data matches 1 run function #mgs:multiplayer/host/leave

# Si le joueur n'a pas joué depuis plus de 600 secondes, on le détache
scoreboard players operation @s switch.reconnect -= #score switch.reconnect
execute if score #state switch.competitive matches 1.. if score @s switch.competitive.group matches 1.. run scoreboard players set @s switch.reconnect 0
execute if score @s[tag=!detached] switch.reconnect matches -600.. run function switch:player/make_join
function switch:player/translations/joined
execute unless score @s switch.reconnect matches -600.. run function switch:player/trigger/detach/main

# A lobby inventory saved by another datapack version gets the current jump items
execute if items entity @s[tag=detached] inventory.* *[custom_data~{"switch":{"jump":true}}] run function switch:player/setup_lobby_jumps

# Prevent calling this function again
scoreboard players operation @s switch.reconnect = #score switch.reconnect

