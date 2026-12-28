
#> switch:engine/signals/second
#
# @within	switch:second
#

# No second passes for the mode until the map intro has set its players down.
# Never read the cameras for it: no selector finds them until their chunk is loaded, which takes a while on a map nobody played yet
execute if entity @a[tag=!detached,tag=switch.in_map_intro] run return 1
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

