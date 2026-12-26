
#> switch:community/second
#
# @within	switch:second
#

# Counters measured rather than counted
execute store result score #online switch.community if entity @a
scoreboard players operation #online_record switch.community > #online switch.community
scoreboard players operation #seconds switch.community += #online switch.community
scoreboard players operation #hours switch.community = #seconds switch.community
scoreboard players operation #hours switch.community /= #3600 switch.data

# A counter past its next tier reaches it, one tier per second
execute if score #games switch.community >= #next_games switch.community run function switch:community/reach {o:"games"}
execute if score #kills switch.community >= #next_kills switch.community run function switch:community/reach {o:"kills"}
execute if score #deaths switch.community >= #next_deaths switch.community run function switch:community/reach {o:"deaths"}
execute if score #wins switch.community >= #next_wins switch.community run function switch:community/reach {o:"wins"}
execute if score #hours switch.community >= #next_hours switch.community run function switch:community/reach {o:"hours"}
execute if score #advancements switch.community >= #next_advancements switch.community run function switch:community/reach {o:"advancements"}
execute if score #ratings switch.community >= #next_ratings switch.community run function switch:community/reach {o:"ratings"}
execute if score #players switch.community >= #next_players switch.community run function switch:community/reach {o:"players"}
execute if score #online_record switch.community >= #next_online_record switch.community run function switch:community/reach {o:"online_record"}
execute if score #winners switch.community >= #next_winners switch.community run function switch:community/reach {o:"winners"}
execute if score #jumpers switch.community >= #next_jumpers switch.community run function switch:community/reach {o:"jumpers"}
execute if score #world_tour switch.community >= #next_world_tour switch.community run function switch:community/reach {o:"world_tour"}
execute if score #sapphires_spent switch.community >= #next_sapphires_spent switch.community run function switch:community/reach {o:"sapphires_spent"}

execute if score #games switch.community >= #warn_games switch.community run function switch:community/games/bossbar
execute if score #kills switch.community >= #warn_kills switch.community run function switch:community/kills/bossbar
execute if score #deaths switch.community >= #warn_deaths switch.community run function switch:community/deaths/bossbar
execute if score #wins switch.community >= #warn_wins switch.community run function switch:community/wins/bossbar
execute if score #hours switch.community >= #warn_hours switch.community run function switch:community/hours/bossbar
execute if score #advancements switch.community >= #warn_advancements switch.community run function switch:community/advancements/bossbar
execute if score #ratings switch.community >= #warn_ratings switch.community run function switch:community/ratings/bossbar
execute if score #players switch.community >= #warn_players switch.community run function switch:community/players/bossbar
execute if score #online_record switch.community >= #warn_online_record switch.community run function switch:community/online_record/bossbar
execute if score #winners switch.community >= #warn_winners switch.community run function switch:community/winners/bossbar
execute if score #jumpers switch.community >= #warn_jumpers switch.community run function switch:community/jumpers/bossbar
execute if score #world_tour switch.community >= #warn_world_tour switch.community run function switch:community/world_tour/bossbar
execute if score #sapphires_spent switch.community >= #warn_sapphires_spent switch.community run function switch:community/sapphires_spent/bossbar

# Tiers reached before this game started
execute if score #engine_state switch.data matches 3 if score #game_ticks switch.data matches 600.. if data storage switch:community ready[0] run function switch:community/announce_ready

# No game to wait for: the tiers reached are announced to whoever is in the lobby and reads a language
execute unless score #engine_state switch.data matches 3 if data storage switch:community pending[0] in minecraft:overworld if entity @a[x=0,y=69,z=0,distance=..200,scores={switch.lang=0..}] run function switch:community/announce_in_lobby

