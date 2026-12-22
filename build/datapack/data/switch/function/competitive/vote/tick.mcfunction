
#> switch:competitive/vote/tick
#
# @within	switch:competitive/tick
#

# The winner is known: the reveal goes on until the intro card launches the game
execute if score #voting_timer switch.data matches ..-1 run return run function switch:competitive/reveal/tick

scoreboard players set #success switch.data 0
execute if entity @a[tag=!detached,scores={switch.trigger.game_vote=1..}] run function switch:engine/voting_time/update_votes

# Five seconds are left once everyone has voted
execute store result score #player_count switch.data if entity @a[tag=!detached]
execute store result score #vote_count switch.data if entity @a[tag=!detached,scores={switch.trigger.game_vote=..-1}]
execute if score #voting_timer switch.data matches 100.. if score #vote_count switch.data matches 1.. if score #player_count switch.data = #vote_count switch.data run function switch:engine/voting_time/speed_up

scoreboard players remove #voting_timer switch.data 1
scoreboard players operation #remaining switch.data = #voting_timer switch.data
scoreboard players operation #remaining switch.data /= #20 switch.data
scoreboard players add #remaining switch.data 1
scoreboard players operation #bar switch.competitive = #voting_timer switch.data
scoreboard players operation #bar switch.competitive %= #10 switch.data
execute if score #success switch.data matches 1 run scoreboard players set #bar switch.competitive 0
execute if score #bar switch.competitive matches 0 if score #vote_slots switch.data matches 1.. as @a[tag=!detached] run function switch:competitive/vote/bar
execute if score #vote_slots switch.data matches 0 run title @a[scores={switch.lang=0},tag=!detached] actionbar ["", {"text": "Aucun jeu activé n'accepte ce nombre de joueurs", "color": "#FF3347"}]
execute if score #vote_slots switch.data matches 0 run title @a[scores={switch.lang=1},tag=!detached] actionbar ["", {"text": "No game switched on accepts this number of players", "color": "#FF3347"}]

execute if score #voting_timer switch.data matches 0 if score #vote_slots switch.data matches 0 run return run function switch:competitive/vote/start
execute if score #voting_timer switch.data matches 0 run function switch:competitive/vote/close

