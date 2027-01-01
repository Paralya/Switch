
#> switch:player/kill_out_of_map
#
# @executed	as @a[tag=!detached,gamemode=!spectator] & at @s
#
# @within	switch:tick [ as @a[tag=!detached,gamemode=!spectator] & at @s ]
#			switch:tick [ at @s ]
#

# The maps of MC Guns System have barriers under their floors, and it watches their bounds itself
execute if dimension mgs:multiplayer run return 0

function switch:player/translations/kill_out_of_map
tp @s ~ ~1 ~
kill @s

