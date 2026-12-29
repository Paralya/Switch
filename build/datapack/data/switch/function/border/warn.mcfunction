
#> switch:border/warn
#
# @within	switch:border/second
#

tellraw @a[scores={switch.lang=0},tag=!detached] [{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" La zone se referme dans 30 secondes, rapprochez-vous du centre !","color":"#FFE60A"}]
tellraw @a[scores={switch.lang=1},tag=!detached] [{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" The zone closes in 30 seconds, head for the center!","color":"#FFE60A"}]
execute as @a[tag=!detached] at @s run playsound minecraft:block.beacon.activate ambient @s ~ ~ ~ 1 0.6

