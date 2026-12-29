
#> switch:modes/build_battle/rating_time/choose_player
#
# @executed	as @r[scores={switch.temp.to_rate=1}]
#
# @within	switch:modes/build_battle/rating_time/find_player [ as @r[scores={switch.temp.to_rate=1}] ]
#

# Change the player state (1 = waiting, 2 = being rated or rated), and keep their name for the sign in case they leave
scoreboard players set @s switch.temp.to_rate 2
function switch:utils/read_profile
data modify storage switch:main build_battle_builder set from storage switch:temp profile.name

# Execute a function at the linked marker
scoreboard players operation #player_id switch.temp.id = @s switch.temp.id
execute as @e[tag=switch.build_battle_marker,predicate=switch:has_same_temp_id] at @s run function switch:modes/build_battle/rating_time/as_at_marker

# Set remaining rating time and set everyone to half score
function switch:modes/build_battle/translations/rating_time/choose_player
scoreboard players set #remaining_time switch.data 11
scoreboard players set @a[tag=!detached] switch.temp.rating_vote 6

