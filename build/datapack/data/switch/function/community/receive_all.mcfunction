
#> switch:community/receive_all
#
# @executed	as @a[sort=random] & at @s
#
# @within	string in switch:community/announce
#			switch:community/grant
#

data modify storage switch:community told set value []
scoreboard players set #add switch.money 0
execute if score @s switch.id <= #frozen_games_1 switch.community unless entity @s[advancements={switch:community/games_1=true}] run function switch:community/receive with storage switch:community tiers.games_1
execute if score @s switch.id <= #frozen_games_2 switch.community unless entity @s[advancements={switch:community/games_2=true}] run function switch:community/receive with storage switch:community tiers.games_2
execute if score @s switch.id <= #frozen_games_3 switch.community unless entity @s[advancements={switch:community/games_3=true}] run function switch:community/receive with storage switch:community tiers.games_3
execute if score @s switch.id <= #frozen_games_4 switch.community unless entity @s[advancements={switch:community/games_4=true}] run function switch:community/receive with storage switch:community tiers.games_4
execute if score @s switch.id <= #frozen_games_5 switch.community unless entity @s[advancements={switch:community/games_5=true}] run function switch:community/receive with storage switch:community tiers.games_5
execute if score @s switch.id <= #frozen_games_6 switch.community unless entity @s[advancements={switch:community/games_6=true}] run function switch:community/receive with storage switch:community tiers.games_6
execute if score @s switch.id <= #frozen_games_7 switch.community unless entity @s[advancements={switch:community/games_7=true}] run function switch:community/receive with storage switch:community tiers.games_7
execute if score @s switch.id <= #frozen_games_8 switch.community unless entity @s[advancements={switch:community/games_8=true}] run function switch:community/receive with storage switch:community tiers.games_8
execute if score @s switch.id <= #frozen_kills_1 switch.community unless entity @s[advancements={switch:community/kills_1=true}] run function switch:community/receive with storage switch:community tiers.kills_1
execute if score @s switch.id <= #frozen_kills_2 switch.community unless entity @s[advancements={switch:community/kills_2=true}] run function switch:community/receive with storage switch:community tiers.kills_2
execute if score @s switch.id <= #frozen_kills_3 switch.community unless entity @s[advancements={switch:community/kills_3=true}] run function switch:community/receive with storage switch:community tiers.kills_3
execute if score @s switch.id <= #frozen_kills_4 switch.community unless entity @s[advancements={switch:community/kills_4=true}] run function switch:community/receive with storage switch:community tiers.kills_4
execute if score @s switch.id <= #frozen_kills_5 switch.community unless entity @s[advancements={switch:community/kills_5=true}] run function switch:community/receive with storage switch:community tiers.kills_5
execute if score @s switch.id <= #frozen_kills_6 switch.community unless entity @s[advancements={switch:community/kills_6=true}] run function switch:community/receive with storage switch:community tiers.kills_6
execute if score @s switch.id <= #frozen_kills_7 switch.community unless entity @s[advancements={switch:community/kills_7=true}] run function switch:community/receive with storage switch:community tiers.kills_7
execute if score @s switch.id <= #frozen_kills_8 switch.community unless entity @s[advancements={switch:community/kills_8=true}] run function switch:community/receive with storage switch:community tiers.kills_8
execute if score @s switch.id <= #frozen_kills_9 switch.community unless entity @s[advancements={switch:community/kills_9=true}] run function switch:community/receive with storage switch:community tiers.kills_9
execute if score @s switch.id <= #frozen_deaths_1 switch.community unless entity @s[advancements={switch:community/deaths_1=true}] run function switch:community/receive with storage switch:community tiers.deaths_1
execute if score @s switch.id <= #frozen_deaths_2 switch.community unless entity @s[advancements={switch:community/deaths_2=true}] run function switch:community/receive with storage switch:community tiers.deaths_2
execute if score @s switch.id <= #frozen_deaths_3 switch.community unless entity @s[advancements={switch:community/deaths_3=true}] run function switch:community/receive with storage switch:community tiers.deaths_3
execute if score @s switch.id <= #frozen_deaths_4 switch.community unless entity @s[advancements={switch:community/deaths_4=true}] run function switch:community/receive with storage switch:community tiers.deaths_4
execute if score @s switch.id <= #frozen_deaths_5 switch.community unless entity @s[advancements={switch:community/deaths_5=true}] run function switch:community/receive with storage switch:community tiers.deaths_5
execute if score @s switch.id <= #frozen_deaths_6 switch.community unless entity @s[advancements={switch:community/deaths_6=true}] run function switch:community/receive with storage switch:community tiers.deaths_6
execute if score @s switch.id <= #frozen_deaths_7 switch.community unless entity @s[advancements={switch:community/deaths_7=true}] run function switch:community/receive with storage switch:community tiers.deaths_7
execute if score @s switch.id <= #frozen_deaths_8 switch.community unless entity @s[advancements={switch:community/deaths_8=true}] run function switch:community/receive with storage switch:community tiers.deaths_8
execute if score @s switch.id <= #frozen_wins_1 switch.community unless entity @s[advancements={switch:community/wins_1=true}] run function switch:community/receive with storage switch:community tiers.wins_1
execute if score @s switch.id <= #frozen_wins_2 switch.community unless entity @s[advancements={switch:community/wins_2=true}] run function switch:community/receive with storage switch:community tiers.wins_2
execute if score @s switch.id <= #frozen_wins_3 switch.community unless entity @s[advancements={switch:community/wins_3=true}] run function switch:community/receive with storage switch:community tiers.wins_3
execute if score @s switch.id <= #frozen_wins_4 switch.community unless entity @s[advancements={switch:community/wins_4=true}] run function switch:community/receive with storage switch:community tiers.wins_4
execute if score @s switch.id <= #frozen_wins_5 switch.community unless entity @s[advancements={switch:community/wins_5=true}] run function switch:community/receive with storage switch:community tiers.wins_5
execute if score @s switch.id <= #frozen_wins_6 switch.community unless entity @s[advancements={switch:community/wins_6=true}] run function switch:community/receive with storage switch:community tiers.wins_6
execute if score @s switch.id <= #frozen_wins_7 switch.community unless entity @s[advancements={switch:community/wins_7=true}] run function switch:community/receive with storage switch:community tiers.wins_7
execute if score @s switch.id <= #frozen_wins_8 switch.community unless entity @s[advancements={switch:community/wins_8=true}] run function switch:community/receive with storage switch:community tiers.wins_8
execute if score @s switch.id <= #frozen_hours_1 switch.community unless entity @s[advancements={switch:community/hours_1=true}] run function switch:community/receive with storage switch:community tiers.hours_1
execute if score @s switch.id <= #frozen_hours_2 switch.community unless entity @s[advancements={switch:community/hours_2=true}] run function switch:community/receive with storage switch:community tiers.hours_2
execute if score @s switch.id <= #frozen_hours_3 switch.community unless entity @s[advancements={switch:community/hours_3=true}] run function switch:community/receive with storage switch:community tiers.hours_3
execute if score @s switch.id <= #frozen_hours_4 switch.community unless entity @s[advancements={switch:community/hours_4=true}] run function switch:community/receive with storage switch:community tiers.hours_4
execute if score @s switch.id <= #frozen_hours_5 switch.community unless entity @s[advancements={switch:community/hours_5=true}] run function switch:community/receive with storage switch:community tiers.hours_5
execute if score @s switch.id <= #frozen_hours_6 switch.community unless entity @s[advancements={switch:community/hours_6=true}] run function switch:community/receive with storage switch:community tiers.hours_6
execute if score @s switch.id <= #frozen_hours_7 switch.community unless entity @s[advancements={switch:community/hours_7=true}] run function switch:community/receive with storage switch:community tiers.hours_7
execute if score @s switch.id <= #frozen_hours_8 switch.community unless entity @s[advancements={switch:community/hours_8=true}] run function switch:community/receive with storage switch:community tiers.hours_8
execute if score @s switch.id <= #frozen_advancements_1 switch.community unless entity @s[advancements={switch:community/advancements_1=true}] run function switch:community/receive with storage switch:community tiers.advancements_1
execute if score @s switch.id <= #frozen_advancements_2 switch.community unless entity @s[advancements={switch:community/advancements_2=true}] run function switch:community/receive with storage switch:community tiers.advancements_2
execute if score @s switch.id <= #frozen_advancements_3 switch.community unless entity @s[advancements={switch:community/advancements_3=true}] run function switch:community/receive with storage switch:community tiers.advancements_3
execute if score @s switch.id <= #frozen_advancements_4 switch.community unless entity @s[advancements={switch:community/advancements_4=true}] run function switch:community/receive with storage switch:community tiers.advancements_4
execute if score @s switch.id <= #frozen_advancements_5 switch.community unless entity @s[advancements={switch:community/advancements_5=true}] run function switch:community/receive with storage switch:community tiers.advancements_5
execute if score @s switch.id <= #frozen_advancements_6 switch.community unless entity @s[advancements={switch:community/advancements_6=true}] run function switch:community/receive with storage switch:community tiers.advancements_6
execute if score @s switch.id <= #frozen_advancements_7 switch.community unless entity @s[advancements={switch:community/advancements_7=true}] run function switch:community/receive with storage switch:community tiers.advancements_7
execute if score @s switch.id <= #frozen_advancements_8 switch.community unless entity @s[advancements={switch:community/advancements_8=true}] run function switch:community/receive with storage switch:community tiers.advancements_8
execute if score @s switch.id <= #frozen_ratings_1 switch.community unless entity @s[advancements={switch:community/ratings_1=true}] run function switch:community/receive with storage switch:community tiers.ratings_1
execute if score @s switch.id <= #frozen_ratings_2 switch.community unless entity @s[advancements={switch:community/ratings_2=true}] run function switch:community/receive with storage switch:community tiers.ratings_2
execute if score @s switch.id <= #frozen_ratings_3 switch.community unless entity @s[advancements={switch:community/ratings_3=true}] run function switch:community/receive with storage switch:community tiers.ratings_3
execute if score @s switch.id <= #frozen_ratings_4 switch.community unless entity @s[advancements={switch:community/ratings_4=true}] run function switch:community/receive with storage switch:community tiers.ratings_4
execute if score @s switch.id <= #frozen_ratings_5 switch.community unless entity @s[advancements={switch:community/ratings_5=true}] run function switch:community/receive with storage switch:community tiers.ratings_5
execute if score @s switch.id <= #frozen_ratings_6 switch.community unless entity @s[advancements={switch:community/ratings_6=true}] run function switch:community/receive with storage switch:community tiers.ratings_6
execute if score @s switch.id <= #frozen_ratings_7 switch.community unless entity @s[advancements={switch:community/ratings_7=true}] run function switch:community/receive with storage switch:community tiers.ratings_7
execute if score @s switch.id <= #frozen_ratings_8 switch.community unless entity @s[advancements={switch:community/ratings_8=true}] run function switch:community/receive with storage switch:community tiers.ratings_8
execute if score @s switch.id <= #frozen_players_1 switch.community unless entity @s[advancements={switch:community/players_1=true}] run function switch:community/receive with storage switch:community tiers.players_1
execute if score @s switch.id <= #frozen_players_2 switch.community unless entity @s[advancements={switch:community/players_2=true}] run function switch:community/receive with storage switch:community tiers.players_2
execute if score @s switch.id <= #frozen_players_3 switch.community unless entity @s[advancements={switch:community/players_3=true}] run function switch:community/receive with storage switch:community tiers.players_3
execute if score @s switch.id <= #frozen_players_4 switch.community unless entity @s[advancements={switch:community/players_4=true}] run function switch:community/receive with storage switch:community tiers.players_4
execute if score @s switch.id <= #frozen_players_5 switch.community unless entity @s[advancements={switch:community/players_5=true}] run function switch:community/receive with storage switch:community tiers.players_5
execute if score @s switch.id <= #frozen_players_6 switch.community unless entity @s[advancements={switch:community/players_6=true}] run function switch:community/receive with storage switch:community tiers.players_6
execute if score @s switch.id <= #frozen_players_7 switch.community unless entity @s[advancements={switch:community/players_7=true}] run function switch:community/receive with storage switch:community tiers.players_7
execute if score @s switch.id <= #frozen_players_8 switch.community unless entity @s[advancements={switch:community/players_8=true}] run function switch:community/receive with storage switch:community tiers.players_8
execute if score @s switch.id <= #frozen_online_record_1 switch.community unless entity @s[advancements={switch:community/online_record_1=true}] run function switch:community/receive with storage switch:community tiers.online_record_1
execute if score @s switch.id <= #frozen_online_record_2 switch.community unless entity @s[advancements={switch:community/online_record_2=true}] run function switch:community/receive with storage switch:community tiers.online_record_2
execute if score @s switch.id <= #frozen_online_record_3 switch.community unless entity @s[advancements={switch:community/online_record_3=true}] run function switch:community/receive with storage switch:community tiers.online_record_3
execute if score @s switch.id <= #frozen_online_record_4 switch.community unless entity @s[advancements={switch:community/online_record_4=true}] run function switch:community/receive with storage switch:community tiers.online_record_4
execute if score @s switch.id <= #frozen_online_record_5 switch.community unless entity @s[advancements={switch:community/online_record_5=true}] run function switch:community/receive with storage switch:community tiers.online_record_5
execute if score @s switch.id <= #frozen_online_record_6 switch.community unless entity @s[advancements={switch:community/online_record_6=true}] run function switch:community/receive with storage switch:community tiers.online_record_6
execute if score @s switch.id <= #frozen_online_record_7 switch.community unless entity @s[advancements={switch:community/online_record_7=true}] run function switch:community/receive with storage switch:community tiers.online_record_7
execute if score @s switch.id <= #frozen_online_record_8 switch.community unless entity @s[advancements={switch:community/online_record_8=true}] run function switch:community/receive with storage switch:community tiers.online_record_8
execute if score @s switch.id <= #frozen_online_record_9 switch.community unless entity @s[advancements={switch:community/online_record_9=true}] run function switch:community/receive with storage switch:community tiers.online_record_9
execute if score @s switch.id <= #frozen_winners_1 switch.community unless entity @s[advancements={switch:community/winners_1=true}] run function switch:community/receive with storage switch:community tiers.winners_1
execute if score @s switch.id <= #frozen_winners_2 switch.community unless entity @s[advancements={switch:community/winners_2=true}] run function switch:community/receive with storage switch:community tiers.winners_2
execute if score @s switch.id <= #frozen_winners_3 switch.community unless entity @s[advancements={switch:community/winners_3=true}] run function switch:community/receive with storage switch:community tiers.winners_3
execute if score @s switch.id <= #frozen_winners_4 switch.community unless entity @s[advancements={switch:community/winners_4=true}] run function switch:community/receive with storage switch:community tiers.winners_4
execute if score @s switch.id <= #frozen_winners_5 switch.community unless entity @s[advancements={switch:community/winners_5=true}] run function switch:community/receive with storage switch:community tiers.winners_5
execute if score @s switch.id <= #frozen_winners_6 switch.community unless entity @s[advancements={switch:community/winners_6=true}] run function switch:community/receive with storage switch:community tiers.winners_6
execute if score @s switch.id <= #frozen_winners_7 switch.community unless entity @s[advancements={switch:community/winners_7=true}] run function switch:community/receive with storage switch:community tiers.winners_7
execute if score @s switch.id <= #frozen_winners_8 switch.community unless entity @s[advancements={switch:community/winners_8=true}] run function switch:community/receive with storage switch:community tiers.winners_8
execute if score @s switch.id <= #frozen_jumpers_1 switch.community unless entity @s[advancements={switch:community/jumpers_1=true}] run function switch:community/receive with storage switch:community tiers.jumpers_1
execute if score @s switch.id <= #frozen_jumpers_2 switch.community unless entity @s[advancements={switch:community/jumpers_2=true}] run function switch:community/receive with storage switch:community tiers.jumpers_2
execute if score @s switch.id <= #frozen_jumpers_3 switch.community unless entity @s[advancements={switch:community/jumpers_3=true}] run function switch:community/receive with storage switch:community tiers.jumpers_3
execute if score @s switch.id <= #frozen_jumpers_4 switch.community unless entity @s[advancements={switch:community/jumpers_4=true}] run function switch:community/receive with storage switch:community tiers.jumpers_4
execute if score @s switch.id <= #frozen_jumpers_5 switch.community unless entity @s[advancements={switch:community/jumpers_5=true}] run function switch:community/receive with storage switch:community tiers.jumpers_5
execute if score @s switch.id <= #frozen_jumpers_6 switch.community unless entity @s[advancements={switch:community/jumpers_6=true}] run function switch:community/receive with storage switch:community tiers.jumpers_6
execute if score @s switch.id <= #frozen_jumpers_7 switch.community unless entity @s[advancements={switch:community/jumpers_7=true}] run function switch:community/receive with storage switch:community tiers.jumpers_7
execute if score @s switch.id <= #frozen_jumpers_8 switch.community unless entity @s[advancements={switch:community/jumpers_8=true}] run function switch:community/receive with storage switch:community tiers.jumpers_8
execute if score @s switch.id <= #frozen_jumpers_9 switch.community unless entity @s[advancements={switch:community/jumpers_9=true}] run function switch:community/receive with storage switch:community tiers.jumpers_9
execute if score @s switch.id <= #frozen_world_tour_1 switch.community unless entity @s[advancements={switch:community/world_tour_1=true}] run function switch:community/receive with storage switch:community tiers.world_tour_1
execute if score @s switch.id <= #frozen_world_tour_2 switch.community unless entity @s[advancements={switch:community/world_tour_2=true}] run function switch:community/receive with storage switch:community tiers.world_tour_2
execute if score @s switch.id <= #frozen_world_tour_3 switch.community unless entity @s[advancements={switch:community/world_tour_3=true}] run function switch:community/receive with storage switch:community tiers.world_tour_3
execute if score @s switch.id <= #frozen_world_tour_4 switch.community unless entity @s[advancements={switch:community/world_tour_4=true}] run function switch:community/receive with storage switch:community tiers.world_tour_4
execute if score @s switch.id <= #frozen_world_tour_5 switch.community unless entity @s[advancements={switch:community/world_tour_5=true}] run function switch:community/receive with storage switch:community tiers.world_tour_5
execute if score @s switch.id <= #frozen_world_tour_6 switch.community unless entity @s[advancements={switch:community/world_tour_6=true}] run function switch:community/receive with storage switch:community tiers.world_tour_6
execute if score @s switch.id <= #frozen_sapphires_spent_1 switch.community unless entity @s[advancements={switch:community/sapphires_spent_1=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_1
execute if score @s switch.id <= #frozen_sapphires_spent_2 switch.community unless entity @s[advancements={switch:community/sapphires_spent_2=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_2
execute if score @s switch.id <= #frozen_sapphires_spent_3 switch.community unless entity @s[advancements={switch:community/sapphires_spent_3=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_3
execute if score @s switch.id <= #frozen_sapphires_spent_4 switch.community unless entity @s[advancements={switch:community/sapphires_spent_4=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_4
execute if score @s switch.id <= #frozen_sapphires_spent_5 switch.community unless entity @s[advancements={switch:community/sapphires_spent_5=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_5
execute if score @s switch.id <= #frozen_sapphires_spent_6 switch.community unless entity @s[advancements={switch:community/sapphires_spent_6=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_6
execute if score @s switch.id <= #frozen_sapphires_spent_7 switch.community unless entity @s[advancements={switch:community/sapphires_spent_7=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_7
execute if score @s switch.id <= #frozen_sapphires_spent_8 switch.community unless entity @s[advancements={switch:community/sapphires_spent_8=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_8
execute if score @s switch.id <= #frozen_sapphires_spent_9 switch.community unless entity @s[advancements={switch:community/sapphires_spent_9=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_9
execute if score @s switch.id <= #frozen_sapphires_spent_10 switch.community unless entity @s[advancements={switch:community/sapphires_spent_10=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_10
execute if score @s switch.id <= #frozen_sapphires_spent_11 switch.community unless entity @s[advancements={switch:community/sapphires_spent_11=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_11
execute if score @s switch.id <= #frozen_sapphires_spent_12 switch.community unless entity @s[advancements={switch:community/sapphires_spent_12=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_12
execute if score @s switch.id <= #frozen_sapphires_spent_13 switch.community unless entity @s[advancements={switch:community/sapphires_spent_13=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_13
execute if score @s switch.id <= #frozen_sapphires_spent_14 switch.community unless entity @s[advancements={switch:community/sapphires_spent_14=true}] run function switch:community/receive with storage switch:community tiers.sapphires_spent_14
execute unless data storage switch:community told[0] run return fail

function switch:engine/gain_money
function switch:community/tell
playsound entity.player.levelup ambient @s ^ ^ ^ .2
function switch:stats/util_update_player
execute if score @s switch.money matches 400.. run advancement grant @s only switch:visible/3
return 1

