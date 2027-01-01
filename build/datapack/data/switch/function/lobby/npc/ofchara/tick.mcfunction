
#> switch:lobby/npc/ofchara/tick
#
# @executed	positioned -22 69.8 3
#
# @within	switch:lobby/tick [ positioned -22 69.8 3 ]
#

# No selector finds the interaction in a chunk still loading, and the clicks would never be registered
execute if loaded ~ ~ ~ unless entity 20180612-2024-2025-2026-300000000012 run function switch:lobby/npc/ofchara/summon

# Tick function
execute as 20180612-2024-2025-2026-300000000012 at @s run function switch:lobby/npc/tick {facing:"@p[gamemode=!spectator,distance=..5]"}

