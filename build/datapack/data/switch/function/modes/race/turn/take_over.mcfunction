
#> switch:modes/race/turn/take_over
#
# @executed	as @a[tag=!...,scores={switch.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}]
#
# @within	switch:competitive/squads/turns/replace
#

scoreboard players set @s switch.alive 1
gamemode adventure @s
execute if score #map_type switch.data matches 0 at @s run function switch:modes/race/summon_kart
execute if score #map_type switch.data matches 0 run tag @e[tag=shopping_kart.kart] add switch.vehicle
execute if score #map_type switch.data matches 1 at @s run function switch:modes/race/summon_boat
execute at @s run ride @s mount @n[tag=switch.vehicle,predicate=!switch:has_player_passenger,distance=..100]
function switch:modes/race/checkpoints/respawn/hard
function switch:modes/race/advancements/inventory_changed_confirm
function switch:competitive/squads/turns/welcome {fr:"À vous de conduire !",en:"Your turn to drive!"}

