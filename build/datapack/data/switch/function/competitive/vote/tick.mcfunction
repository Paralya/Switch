
#> switch:competitive/vote/tick
#
# @within	switch:competitive/tick
#

# The winner is known and its intro card is running
execute if score #voting_timer switch.data matches ..-1 run return 0

scoreboard players set #success switch.data 0
execute if entity @a[tag=!detached,scores={switch.trigger.game_vote=1..}] run function switch:engine/voting_time/update_votes
execute if score #success switch.data matches 1 run schedule function switch:engine/voting_time/schedule_message 1s replace

# Five seconds are left once everyone has voted
execute store result score #player_count switch.data if entity @a[tag=!detached]
execute store result score #vote_count switch.data if entity @a[tag=!detached,scores={switch.trigger.game_vote=..-1}]
execute if score #voting_timer switch.data matches 100.. if score #vote_count switch.data matches 1.. if score #player_count switch.data = #vote_count switch.data run function switch:engine/voting_time/speed_up

scoreboard players remove #voting_timer switch.data 1
scoreboard players operation #remaining switch.data = #voting_timer switch.data
scoreboard players operation #remaining switch.data /= #20 switch.data
scoreboard players add #remaining switch.data 1
execute if score #vote_slots switch.data matches 1.. run title @a[scores={switch.lang=0},tag=!detached] actionbar ["", {"text": "Fin du vote dans ", "color": "#00E5FF"}, {"score": {"name": "#remaining", "objective": "switch.data"}, "color": "#FFE60A"}, " s"]
execute if score #vote_slots switch.data matches 1.. run title @a[scores={switch.lang=1},tag=!detached] actionbar ["", {"text": "The vote ends in ", "color": "#00E5FF"}, {"score": {"name": "#remaining", "objective": "switch.data"}, "color": "#FFE60A"}, " s"]
execute if score #vote_slots switch.data matches 0 run title @a[scores={switch.lang=0},tag=!detached] actionbar ["", {"text": "Aucun jeu activé n'accepte ce nombre de joueurs", "color": "#FF3347"}]
execute if score #vote_slots switch.data matches 0 run title @a[scores={switch.lang=1},tag=!detached] actionbar ["", {"text": "No game switched on accepts this number of players", "color": "#FF3347"}]

execute if score #voting_timer switch.data matches 0 if score #vote_slots switch.data matches 0 run return run function switch:competitive/vote/start
execute if score #voting_timer switch.data matches 0 run function switch:competitive/vote/close

