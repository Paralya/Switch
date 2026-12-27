
#> switch:modes/pillars_of_fortune/swap/player_2
#
# @executed	as @r[tag=switch.to_swap] & at @s
#
# @within	switch:modes/pillars_of_fortune/swap/player_1 [ as @r[tag=switch.to_swap] & at @s ]
#

# Mounts stay where they are, both riders leave them first
execute on vehicle run tag @s add switch.swap_mount_2
ride @s dismount
ride @p[tag=switch.player_1] dismount

# Teleport player 1 to self
tp @p[tag=switch.player_1] ~ ~ ~ ~ ~

# Teleport self to marker
tp @s @e[type=marker,tag=switch.swap_marker,limit=1]

# Each one takes the mount of the other
ride @p[tag=switch.player_1] mount @e[tag=switch.swap_mount_2,limit=1]
ride @s mount @e[tag=switch.swap_mount_1,limit=1]

# Remove to_swap
tag @s remove switch.to_swap

