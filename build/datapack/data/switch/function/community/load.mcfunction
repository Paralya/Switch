
#> switch:community/load
#
# @within	switch:load
#

scoreboard objectives add switch.community dummy
execute unless data storage switch:community pending run data modify storage switch:community pending set value []
execute unless data storage switch:community ready run data modify storage switch:community ready set value []
data modify storage switch:community tiers set value {games_1:{id:"games_1",fr:"a joué 50 parties",en:"played 50 games",reward:50,frozen:0},games_2:{id:"games_2",fr:"a joué 100 parties",en:"played 100 games",reward:75,frozen:0},games_3:{id:"games_3",fr:"a joué 250 parties",en:"played 250 games",reward:100,frozen:0},games_4:{id:"games_4",fr:"a joué 500 parties",en:"played 500 games",reward:150,frozen:0},games_5:{id:"games_5",fr:"a joué 1 000 parties",en:"played 1 000 games",reward:200,frozen:0},games_6:{id:"games_6",fr:"a joué 2 500 parties",en:"played 2 500 games",reward:250,frozen:0},games_7:{id:"games_7",fr:"a joué 5 000 parties",en:"played 5 000 games",reward:350,frozen:0},games_8:{id:"games_8",fr:"a joué 10 000 parties",en:"played 10 000 games",reward:500,frozen:0},kills_1:{id:"kills_1",fr:"a atteint 250 kills",en:"reached 250 kills",reward:50,frozen:0},kills_2:{id:"kills_2",fr:"a atteint 500 kills",en:"reached 500 kills",reward:75,frozen:0},kills_3:{id:"kills_3",fr:"a atteint 1 000 kills",en:"reached 1 000 kills",reward:100,frozen:0},kills_4:{id:"kills_4",fr:"a atteint 2 500 kills",en:"reached 2 500 kills",reward:150,frozen:0},kills_5:{id:"kills_5",fr:"a atteint 5 000 kills",en:"reached 5 000 kills",reward:200,frozen:0},kills_6:{id:"kills_6",fr:"a atteint 10 000 kills",en:"reached 10 000 kills",reward:250,frozen:0},kills_7:{id:"kills_7",fr:"a atteint 25 000 kills",en:"reached 25 000 kills",reward:350,frozen:0},kills_8:{id:"kills_8",fr:"a atteint 50 000 kills",en:"reached 50 000 kills",reward:500,frozen:0},kills_9:{id:"kills_9",fr:"a atteint 100 000 kills",en:"reached 100 000 kills",reward:750,frozen:0},deaths_1:{id:"deaths_1",fr:"a atteint 500 morts",en:"reached 500 deaths",reward:50,frozen:0},deaths_2:{id:"deaths_2",fr:"a atteint 1 000 morts",en:"reached 1 000 deaths",reward:75,frozen:0},deaths_3:{id:"deaths_3",fr:"a atteint 2 500 morts",en:"reached 2 500 deaths",reward:100,frozen:0},deaths_4:{id:"deaths_4",fr:"a atteint 5 000 morts",en:"reached 5 000 deaths",reward:150,frozen:0},deaths_5:{id:"deaths_5",fr:"a atteint 10 000 morts",en:"reached 10 000 deaths",reward:200,frozen:0},deaths_6:{id:"deaths_6",fr:"a atteint 25 000 morts",en:"reached 25 000 deaths",reward:250,frozen:0},deaths_7:{id:"deaths_7",fr:"a atteint 50 000 morts",en:"reached 50 000 deaths",reward:350,frozen:0},deaths_8:{id:"deaths_8",fr:"a atteint 100 000 morts",en:"reached 100 000 deaths",reward:500,frozen:0},wins_1:{id:"wins_1",fr:"a remporté 100 victoires",en:"won 100 games",reward:50,frozen:0},wins_2:{id:"wins_2",fr:"a remporté 250 victoires",en:"won 250 games",reward:75,frozen:0},wins_3:{id:"wins_3",fr:"a remporté 500 victoires",en:"won 500 games",reward:100,frozen:0},wins_4:{id:"wins_4",fr:"a remporté 1 000 victoires",en:"won 1 000 games",reward:150,frozen:0},wins_5:{id:"wins_5",fr:"a remporté 2 500 victoires",en:"won 2 500 games",reward:200,frozen:0},wins_6:{id:"wins_6",fr:"a remporté 5 000 victoires",en:"won 5 000 games",reward:250,frozen:0},wins_7:{id:"wins_7",fr:"a remporté 10 000 victoires",en:"won 10 000 games",reward:350,frozen:0},wins_8:{id:"wins_8",fr:"a remporté 25 000 victoires",en:"won 25 000 games",reward:500,frozen:0},hours_1:{id:"hours_1",fr:"a cumulé 24 heures de jeu",en:"played 24 hours together",reward:50,frozen:0},hours_2:{id:"hours_2",fr:"a cumulé 100 heures de jeu",en:"played 100 hours together",reward:75,frozen:0},hours_3:{id:"hours_3",fr:"a cumulé 250 heures de jeu",en:"played 250 hours together",reward:100,frozen:0},hours_4:{id:"hours_4",fr:"a cumulé 500 heures de jeu",en:"played 500 hours together",reward:150,frozen:0},hours_5:{id:"hours_5",fr:"a cumulé 1 000 heures de jeu",en:"played 1 000 hours together",reward:200,frozen:0},hours_6:{id:"hours_6",fr:"a cumulé 2 500 heures de jeu",en:"played 2 500 hours together",reward:250,frozen:0},hours_7:{id:"hours_7",fr:"a cumulé 5 000 heures de jeu",en:"played 5 000 hours together",reward:350,frozen:0},hours_8:{id:"hours_8",fr:"a cumulé 10 000 heures de jeu",en:"played 10 000 hours together",reward:500,frozen:0},advancements_1:{id:"advancements_1",fr:"a débloqué 50 succès",en:"unlocked 50 advancements",reward:50,frozen:0},advancements_2:{id:"advancements_2",fr:"a débloqué 100 succès",en:"unlocked 100 advancements",reward:75,frozen:0},advancements_3:{id:"advancements_3",fr:"a débloqué 250 succès",en:"unlocked 250 advancements",reward:100,frozen:0},advancements_4:{id:"advancements_4",fr:"a débloqué 500 succès",en:"unlocked 500 advancements",reward:150,frozen:0},advancements_5:{id:"advancements_5",fr:"a débloqué 1 000 succès",en:"unlocked 1 000 advancements",reward:200,frozen:0},advancements_6:{id:"advancements_6",fr:"a débloqué 2 500 succès",en:"unlocked 2 500 advancements",reward:250,frozen:0},advancements_7:{id:"advancements_7",fr:"a débloqué 5 000 succès",en:"unlocked 5 000 advancements",reward:350,frozen:0},advancements_8:{id:"advancements_8",fr:"a débloqué 10 000 succès",en:"unlocked 10 000 advancements",reward:500,frozen:0},ratings_1:{id:"ratings_1",fr:"a donné 25 notes aux mini-jeux",en:"rated minigames 25 times",reward:50,frozen:0},ratings_2:{id:"ratings_2",fr:"a donné 50 notes aux mini-jeux",en:"rated minigames 50 times",reward:75,frozen:0},ratings_3:{id:"ratings_3",fr:"a donné 100 notes aux mini-jeux",en:"rated minigames 100 times",reward:100,frozen:0},ratings_4:{id:"ratings_4",fr:"a donné 250 notes aux mini-jeux",en:"rated minigames 250 times",reward:150,frozen:0},ratings_5:{id:"ratings_5",fr:"a donné 500 notes aux mini-jeux",en:"rated minigames 500 times",reward:200,frozen:0},ratings_6:{id:"ratings_6",fr:"a donné 1 000 notes aux mini-jeux",en:"rated minigames 1 000 times",reward:250,frozen:0},ratings_7:{id:"ratings_7",fr:"a donné 2 500 notes aux mini-jeux",en:"rated minigames 2 500 times",reward:350,frozen:0},ratings_8:{id:"ratings_8",fr:"a donné 5 000 notes aux mini-jeux",en:"rated minigames 5 000 times",reward:500,frozen:0},players_1:{id:"players_1",fr:"compte 10 joueurs inscrits",en:"counts 10 registered players",reward:50,frozen:0},players_2:{id:"players_2",fr:"compte 25 joueurs inscrits",en:"counts 25 registered players",reward:75,frozen:0},players_3:{id:"players_3",fr:"compte 50 joueurs inscrits",en:"counts 50 registered players",reward:100,frozen:0},players_4:{id:"players_4",fr:"compte 100 joueurs inscrits",en:"counts 100 registered players",reward:150,frozen:0},players_5:{id:"players_5",fr:"compte 250 joueurs inscrits",en:"counts 250 registered players",reward:200,frozen:0},players_6:{id:"players_6",fr:"compte 350 joueurs inscrits",en:"counts 350 registered players",reward:250,frozen:0},players_7:{id:"players_7",fr:"compte 500 joueurs inscrits",en:"counts 500 registered players",reward:350,frozen:0},players_8:{id:"players_8",fr:"compte 1 000 joueurs inscrits",en:"counts 1 000 registered players",reward:500,frozen:0},online_record_1:{id:"online_record_1",fr:"a réuni 5 joueurs connectés en même temps",en:"gathered 5 players online at once",reward:50,frozen:0},online_record_2:{id:"online_record_2",fr:"a réuni 10 joueurs connectés en même temps",en:"gathered 10 players online at once",reward:75,frozen:0},online_record_3:{id:"online_record_3",fr:"a réuni 15 joueurs connectés en même temps",en:"gathered 15 players online at once",reward:100,frozen:0},online_record_4:{id:"online_record_4",fr:"a réuni 20 joueurs connectés en même temps",en:"gathered 20 players online at once",reward:150,frozen:0},online_record_5:{id:"online_record_5",fr:"a réuni 30 joueurs connectés en même temps",en:"gathered 30 players online at once",reward:200,frozen:0},online_record_6:{id:"online_record_6",fr:"a réuni 40 joueurs connectés en même temps",en:"gathered 40 players online at once",reward:250,frozen:0},online_record_7:{id:"online_record_7",fr:"a réuni 50 joueurs connectés en même temps",en:"gathered 50 players online at once",reward:350,frozen:0},online_record_8:{id:"online_record_8",fr:"a réuni 75 joueurs connectés en même temps",en:"gathered 75 players online at once",reward:500,frozen:0},online_record_9:{id:"online_record_9",fr:"a réuni 100 joueurs connectés en même temps",en:"gathered 100 players online at once",reward:750,frozen:0},winners_1:{id:"winners_1",fr:"compte 5 gagnants différents",en:"counts 5 different winners",reward:50,frozen:0},winners_2:{id:"winners_2",fr:"compte 10 gagnants différents",en:"counts 10 different winners",reward:75,frozen:0},winners_3:{id:"winners_3",fr:"compte 25 gagnants différents",en:"counts 25 different winners",reward:100,frozen:0},winners_4:{id:"winners_4",fr:"compte 50 gagnants différents",en:"counts 50 different winners",reward:150,frozen:0},winners_5:{id:"winners_5",fr:"compte 100 gagnants différents",en:"counts 100 different winners",reward:200,frozen:0},winners_6:{id:"winners_6",fr:"compte 150 gagnants différents",en:"counts 150 different winners",reward:250,frozen:0},winners_7:{id:"winners_7",fr:"compte 250 gagnants différents",en:"counts 250 different winners",reward:350,frozen:0},winners_8:{id:"winners_8",fr:"compte 500 gagnants différents",en:"counts 500 different winners",reward:500,frozen:0},jumpers_1:{id:"jumpers_1",fr:"compte un premier joueur ayant fini 5 jumps",en:"counts a first player who finished 5 jumps",reward:50,frozen:0},jumpers_2:{id:"jumpers_2",fr:"compte 3 joueurs ayant fini 5 jumps",en:"counts 3 players who finished 5 jumps",reward:75,frozen:0},jumpers_3:{id:"jumpers_3",fr:"compte 5 joueurs ayant fini 5 jumps",en:"counts 5 players who finished 5 jumps",reward:100,frozen:0},jumpers_4:{id:"jumpers_4",fr:"compte 10 joueurs ayant fini 5 jumps",en:"counts 10 players who finished 5 jumps",reward:150,frozen:0},jumpers_5:{id:"jumpers_5",fr:"compte 15 joueurs ayant fini 5 jumps",en:"counts 15 players who finished 5 jumps",reward:200,frozen:0},jumpers_6:{id:"jumpers_6",fr:"compte 25 joueurs ayant fini 5 jumps",en:"counts 25 players who finished 5 jumps",reward:250,frozen:0},jumpers_7:{id:"jumpers_7",fr:"compte 40 joueurs ayant fini 5 jumps",en:"counts 40 players who finished 5 jumps",reward:350,frozen:0},jumpers_8:{id:"jumpers_8",fr:"compte 60 joueurs ayant fini 5 jumps",en:"counts 60 players who finished 5 jumps",reward:500,frozen:0},jumpers_9:{id:"jumpers_9",fr:"compte 100 joueurs ayant fini 5 jumps",en:"counts 100 players who finished 5 jumps",reward:750,frozen:0},world_tour_1:{id:"world_tour_1",fr:"a joué chaque mini-jeu au moins une fois",en:"played every minigame at least once",reward:50,frozen:0},world_tour_2:{id:"world_tour_2",fr:"a joué chaque mini-jeu 3 fois",en:"played every minigame 3 times",reward:75,frozen:0},world_tour_3:{id:"world_tour_3",fr:"a joué chaque mini-jeu 5 fois",en:"played every minigame 5 times",reward:100,frozen:0},world_tour_4:{id:"world_tour_4",fr:"a joué chaque mini-jeu 10 fois",en:"played every minigame 10 times",reward:150,frozen:0},world_tour_5:{id:"world_tour_5",fr:"a joué chaque mini-jeu 25 fois",en:"played every minigame 25 times",reward:200,frozen:0},world_tour_6:{id:"world_tour_6",fr:"a joué chaque mini-jeu 50 fois",en:"played every minigame 50 times",reward:250,frozen:0},sapphires_spent_1:{id:"sapphires_spent_1",fr:"a dépensé 500 Saphirs",en:"spent 500 Sapphires",reward:50,frozen:0},sapphires_spent_2:{id:"sapphires_spent_2",fr:"a dépensé 1 000 Saphirs",en:"spent 1 000 Sapphires",reward:75,frozen:0},sapphires_spent_3:{id:"sapphires_spent_3",fr:"a dépensé 2 500 Saphirs",en:"spent 2 500 Sapphires",reward:100,frozen:0},sapphires_spent_4:{id:"sapphires_spent_4",fr:"a dépensé 5 000 Saphirs",en:"spent 5 000 Sapphires",reward:150,frozen:0},sapphires_spent_5:{id:"sapphires_spent_5",fr:"a dépensé 10 000 Saphirs",en:"spent 10 000 Sapphires",reward:200,frozen:0},sapphires_spent_6:{id:"sapphires_spent_6",fr:"a dépensé 25 000 Saphirs",en:"spent 25 000 Sapphires",reward:250,frozen:0},sapphires_spent_7:{id:"sapphires_spent_7",fr:"a dépensé 50 000 Saphirs",en:"spent 50 000 Sapphires",reward:350,frozen:0},sapphires_spent_8:{id:"sapphires_spent_8",fr:"a dépensé 100 000 Saphirs",en:"spent 100 000 Sapphires",reward:500,frozen:0},sapphires_spent_9:{id:"sapphires_spent_9",fr:"a dépensé 200 000 Saphirs",en:"spent 200 000 Sapphires",reward:750,frozen:0},sapphires_spent_10:{id:"sapphires_spent_10",fr:"a dépensé 300 000 Saphirs",en:"spent 300 000 Sapphires",reward:750,frozen:0},sapphires_spent_11:{id:"sapphires_spent_11",fr:"a dépensé 400 000 Saphirs",en:"spent 400 000 Sapphires",reward:750,frozen:0},sapphires_spent_12:{id:"sapphires_spent_12",fr:"a dépensé 500 000 Saphirs",en:"spent 500 000 Sapphires",reward:750,frozen:0},sapphires_spent_13:{id:"sapphires_spent_13",fr:"a dépensé 750 000 Saphirs",en:"spent 750 000 Sapphires",reward:750,frozen:0},sapphires_spent_14:{id:"sapphires_spent_14",fr:"a dépensé 1 000 000 Saphirs",en:"spent 1 000 000 Sapphires",reward:750,frozen:0}}

scoreboard players add #games switch.community 0
scoreboard players add #tier_games switch.community 0
function switch:community/games/tiers
bossbar add switch:community/games/fr ""
bossbar add switch:community/games/en ""
bossbar set switch:community/games/fr color purple
bossbar set switch:community/games/en color purple

scoreboard players add #kills switch.community 0
scoreboard players add #tier_kills switch.community 0
function switch:community/kills/tiers
bossbar add switch:community/kills/fr ""
bossbar add switch:community/kills/en ""
bossbar set switch:community/kills/fr color purple
bossbar set switch:community/kills/en color purple

scoreboard players add #deaths switch.community 0
scoreboard players add #tier_deaths switch.community 0
function switch:community/deaths/tiers
bossbar add switch:community/deaths/fr ""
bossbar add switch:community/deaths/en ""
bossbar set switch:community/deaths/fr color purple
bossbar set switch:community/deaths/en color purple

scoreboard players add #wins switch.community 0
scoreboard players add #tier_wins switch.community 0
function switch:community/wins/tiers
bossbar add switch:community/wins/fr ""
bossbar add switch:community/wins/en ""
bossbar set switch:community/wins/fr color purple
bossbar set switch:community/wins/en color purple

scoreboard players add #hours switch.community 0
scoreboard players add #tier_hours switch.community 0
function switch:community/hours/tiers
bossbar add switch:community/hours/fr ""
bossbar add switch:community/hours/en ""
bossbar set switch:community/hours/fr color purple
bossbar set switch:community/hours/en color purple

scoreboard players add #advancements switch.community 0
scoreboard players add #tier_advancements switch.community 0
function switch:community/advancements/tiers
bossbar add switch:community/advancements/fr ""
bossbar add switch:community/advancements/en ""
bossbar set switch:community/advancements/fr color purple
bossbar set switch:community/advancements/en color purple

scoreboard players add #ratings switch.community 0
scoreboard players add #tier_ratings switch.community 0
function switch:community/ratings/tiers
bossbar add switch:community/ratings/fr ""
bossbar add switch:community/ratings/en ""
bossbar set switch:community/ratings/fr color purple
bossbar set switch:community/ratings/en color purple

scoreboard players add #players switch.community 0
scoreboard players add #tier_players switch.community 0
function switch:community/players/tiers
bossbar add switch:community/players/fr ""
bossbar add switch:community/players/en ""
bossbar set switch:community/players/fr color purple
bossbar set switch:community/players/en color purple

scoreboard players add #online_record switch.community 0
scoreboard players add #tier_online_record switch.community 0
function switch:community/online_record/tiers
bossbar add switch:community/online_record/fr ""
bossbar add switch:community/online_record/en ""
bossbar set switch:community/online_record/fr color purple
bossbar set switch:community/online_record/en color purple

scoreboard players add #winners switch.community 0
scoreboard players add #tier_winners switch.community 0
function switch:community/winners/tiers
bossbar add switch:community/winners/fr ""
bossbar add switch:community/winners/en ""
bossbar set switch:community/winners/fr color purple
bossbar set switch:community/winners/en color purple

scoreboard players add #jumpers switch.community 0
scoreboard players add #tier_jumpers switch.community 0
function switch:community/jumpers/tiers
bossbar add switch:community/jumpers/fr ""
bossbar add switch:community/jumpers/en ""
bossbar set switch:community/jumpers/fr color purple
bossbar set switch:community/jumpers/en color purple

scoreboard players add #world_tour switch.community 0
scoreboard players add #tier_world_tour switch.community 0
function switch:community/world_tour/tiers
bossbar add switch:community/world_tour/fr ""
bossbar add switch:community/world_tour/en ""
bossbar set switch:community/world_tour/fr color purple
bossbar set switch:community/world_tour/en color purple

scoreboard players add #sapphires_spent switch.community 0
scoreboard players add #tier_sapphires_spent switch.community 0
function switch:community/sapphires_spent/tiers
bossbar add switch:community/sapphires_spent/fr ""
bossbar add switch:community/sapphires_spent/en ""
bossbar set switch:community/sapphires_spent/fr color purple
bossbar set switch:community/sapphires_spent/en color purple

scoreboard players add #played_pitch_creep switch.community 0
scoreboard players add #played_laser_game switch.community 0
scoreboard players add #played_warden_escape switch.community 0
scoreboard players add #played_pitchout switch.community 0
scoreboard players add #played_creeper_apocalypse switch.community 0
scoreboard players add #played_traitors_game switch.community 0
scoreboard players add #played_spectres_game switch.community 0
scoreboard players add #played_race switch.community 0
scoreboard players add #played_rush_the_point switch.community 0
scoreboard players add #played_rush_the_flag switch.community 0
scoreboard players add #played_spleef switch.community 0
scoreboard players add #played_de_a_coudre switch.community 0
scoreboard players add #played_feed_fast switch.community 0
scoreboard players add #played_mlg_a_coudre switch.community 0
scoreboard players add #played_protect_the_king switch.community 0
scoreboard players add #played_castagne switch.community 0
scoreboard players add #played_layers_2_teams switch.community 0
scoreboard players add #played_layers_4_teams switch.community 0
scoreboard players add #played_thunder_spear switch.community 0
scoreboard players add #played_tnt_run switch.community 0
scoreboard players add #played_sheepwars switch.community 0
scoreboard players add #played_block_party switch.community 0
scoreboard players add #played_moutron switch.community 0
scoreboard players add #played_snowball_painter switch.community 0
scoreboard players add #played_gay_shooter switch.community 0
scoreboard players add #played_build_battle switch.community 0
scoreboard players add #played_beat_the_kings switch.community 0
scoreboard players add #played_sus_ouistiti switch.community 0
scoreboard players add #played_murder_mystery switch.community 0
scoreboard players add #played_panic_chase switch.community 0
scoreboard players add #played_simultaneous_jump switch.community 0
scoreboard players add #played_bombardement switch.community 0
scoreboard players add #played_shoot_da_sheep switch.community 0
scoreboard players add #played_minigolf switch.community 0
scoreboard players add #played_cigogne switch.community 0
scoreboard players add #played_infected switch.community 0
scoreboard players add #played_glassrunner switch.community 0
scoreboard players add #played_capture_the_flag switch.community 0
scoreboard players add #played_memory_mine switch.community 0
scoreboard players add #played_fish_fight switch.community 0
scoreboard players add #played_one_shot switch.community 0
scoreboard players add #played_pillars_of_fortune switch.community 0
scoreboard players add #played_fireblast switch.community 0
scoreboard players add #played_call_of_duty switch.community 0

