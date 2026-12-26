
#> switch:sounds/floor/fall
#
# @within	switch:modes/block_party/core/remove_blocks
#

execute as @a[tag=!detached] at @s run playsound entity.breeze.wind_burst ambient @s ~ ~ ~ 1 0.7
execute as @a[tag=!detached] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 1 0.5
schedule function switch:sounds/floor/fall/30 30t
schedule function switch:sounds/floor/fall/32 32t
schedule function switch:sounds/floor/fall/34 34t

