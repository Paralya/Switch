
#> switch:advancements/community/250
#
# @executed	as the player & at current position
#
# @within	advancement switch:community/games_6
#			advancement switch:community/kills_6
#			advancement switch:community/deaths_6
#			advancement switch:community/wins_6
#			advancement switch:community/hours_6
#			advancement switch:community/advancements_6
#			advancement switch:community/ratings_6
#			advancement switch:community/players_6
#			advancement switch:community/online_record_6
#			advancement switch:community/winners_6
#			advancement switch:community/jumpers_6
#			advancement switch:community/world_tour_6
#			advancement switch:community/sapphires_spent_6
#

scoreboard players set #add_override switch.money 250
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

