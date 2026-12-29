
#> switch:modes/spleef/powder_mark
#
# @executed	positioned ^ ^ ^.05
#
# @within	switch:modes/spleef/powder_mark [ positioned ^ ^ ^.05 ]
#			switch:modes/spleef/tick [ as @a[tag=!detached,gamemode=survival,scores={switch.temp.placed_shulker=1..}] & at @s & anchored eyes & positioned ^ ^ ^ ]
#

execute if block ~ ~ ~ white_shulker_box run scoreboard players operation #owner_id switch.id = @s switch.id
execute if block ~ ~ ~ white_shulker_box align xyz positioned ~.5 ~.5 ~.5 summon marker run return run function switch:modes/spleef/powder_marker
execute positioned ^ ^ ^.05 if entity @s[distance=..8] run function switch:modes/spleef/powder_mark

