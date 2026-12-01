
#> switch:community/game_started
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:engine/signals/start
#

data modify storage switch:community ready append from storage switch:community pending[]
data modify storage switch:community pending set value []

execute if score #test_mode switch.data matches 1.. run return 0
scoreboard players add #games switch.community 1
function switch:community/count_mode with storage switch:main

# The world tour moves with the least played minigame of the vote
scoreboard players set #world_tour switch.community 2147483647
scoreboard players operation #world_tour switch.community < #played_pitch_creep switch.community
scoreboard players operation #world_tour switch.community < #played_laser_game switch.community
scoreboard players operation #world_tour switch.community < #played_warden_escape switch.community
scoreboard players operation #world_tour switch.community < #played_pitchout switch.community
scoreboard players operation #world_tour switch.community < #played_creeper_apocalypse switch.community
scoreboard players operation #world_tour switch.community < #played_traitors_game switch.community
scoreboard players operation #world_tour switch.community < #played_spectres_game switch.community
scoreboard players operation #world_tour switch.community < #played_race switch.community
scoreboard players operation #world_tour switch.community < #played_rush_the_point switch.community
scoreboard players operation #world_tour switch.community < #played_rush_the_flag switch.community
scoreboard players operation #world_tour switch.community < #played_spleef switch.community
scoreboard players operation #world_tour switch.community < #played_de_a_coudre switch.community
scoreboard players operation #world_tour switch.community < #played_feed_fast switch.community
scoreboard players operation #world_tour switch.community < #played_mlg_a_coudre switch.community
scoreboard players operation #world_tour switch.community < #played_protect_the_king switch.community
scoreboard players operation #world_tour switch.community < #played_castagne switch.community
scoreboard players operation #world_tour switch.community < #played_layers_2_teams switch.community
scoreboard players operation #world_tour switch.community < #played_layers_4_teams switch.community
scoreboard players operation #world_tour switch.community < #played_thunder_spear switch.community
scoreboard players operation #world_tour switch.community < #played_tnt_run switch.community
scoreboard players operation #world_tour switch.community < #played_sheepwars switch.community
scoreboard players operation #world_tour switch.community < #played_block_party switch.community
scoreboard players operation #world_tour switch.community < #played_moutron switch.community
scoreboard players operation #world_tour switch.community < #played_snowball_painter switch.community
scoreboard players operation #world_tour switch.community < #played_gay_shooter switch.community
scoreboard players operation #world_tour switch.community < #played_build_battle switch.community
scoreboard players operation #world_tour switch.community < #played_beat_the_kings switch.community
scoreboard players operation #world_tour switch.community < #played_coin_chaser switch.community
scoreboard players operation #world_tour switch.community < #played_murder_mystery switch.community
scoreboard players operation #world_tour switch.community < #played_panic_chase switch.community
scoreboard players operation #world_tour switch.community < #played_simultaneous_jump switch.community
scoreboard players operation #world_tour switch.community < #played_bombardement switch.community
scoreboard players operation #world_tour switch.community < #played_shoot_da_sheep switch.community
scoreboard players operation #world_tour switch.community < #played_minigolf switch.community
scoreboard players operation #world_tour switch.community < #played_cigogne switch.community
scoreboard players operation #world_tour switch.community < #played_infected switch.community
scoreboard players operation #world_tour switch.community < #played_glassrunner switch.community
scoreboard players operation #world_tour switch.community < #played_capture_the_flag switch.community
scoreboard players operation #world_tour switch.community < #played_memory_mine switch.community
scoreboard players operation #world_tour switch.community < #played_fish_fight switch.community
scoreboard players operation #world_tour switch.community < #played_one_shot switch.community
scoreboard players operation #world_tour switch.community < #played_pillars_of_fortune switch.community
scoreboard players operation #world_tour switch.community < #played_fireblast switch.community

