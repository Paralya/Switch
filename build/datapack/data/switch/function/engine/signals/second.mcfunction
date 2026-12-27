
#> switch:engine/signals/second
#
# @within	switch:second
#

# Hold the countdown while the intro cinematic still holds the players: the wall clock that drives
# this signal keeps counting under lag while the cinematic (map title, then travel) only advances
# per tick, so without this gate a mode's negative "seconds" countdown could arm its end-detection
# while every player is still riding the cinematic in spectator (game ends on start). Gating on the
# live cameras of the games' dimension (capped to the intro window in GAME ticks) releases the very
# second players land, and never delays the maps that have no intro cinematic (kart_racer_relai, build_battle)
execute if score #game_ticks switch.data matches ..264 if score #entities cinemalya.data matches 1.. in switch:game if entity @e[type=item_display,tag=cinemalya.cinematic,distance=0..] run return 1
execute if score #landing switch.data matches 1.. if score #game_ticks switch.data matches 5.. run function switch:engine/landing/second

# Once the game is over the mode's second no longer runs, see process_end/stage
execute if score #end_staged switch.data matches 1 run return 1

# Launch second signal
data modify storage switch:main input set value {id:""}
data modify storage switch:main input.id set from storage switch:main current_game
function switch:engine/signals/macro_second with storage switch:main input

# The last ten seconds, in the modes whose clock runs
execute if score #remaining_time switch.data matches 1..10 unless score #remaining_time switch.data = #last_time switch.data run function switch:sounds/time_up/second
scoreboard players operation #last_time switch.data = #remaining_time switch.data

