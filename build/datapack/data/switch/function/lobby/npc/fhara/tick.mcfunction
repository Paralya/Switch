
#> switch:lobby/npc/fhara/tick
#
# @executed	positioned 2.49 70.26 23.07
#
# @within	switch:lobby/tick [ positioned 2.49 70.26 23.07 ]
#

# No selector finds the interaction in a chunk still loading, and the clicks would never be registered
execute if loaded ~ ~ ~ unless entity 20180612-2024-2025-2026-300000000022 run function switch:lobby/npc/fhara/summon

# Tick function
execute as 20180612-2024-2025-2026-300000000022 at @s run function switch:lobby/npc/tick {facing:"@p[gamemode=!spectator,distance=..5]"}

