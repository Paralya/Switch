
#> switch:welcome/journey/moment/1001
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1000_1001
#

execute as @e[type=mannequin,tag=switch.welcome.camera,distance=..1,limit=1] at @s positioned ^ ^ ^-1 positioned ~0 ~0.3137 ~-0.9495 facing entity @s feet run rotate @s ~ ~
execute as @s at @s run playsound block.wooden_button.click_on ambient @s ~ ~ ~ 1 1
execute at @s run playsound block.barrel.open ambient @s ^0 ^480000 ^ 100000 0.5
execute at @s run playsound block.note_block.harp ambient @s ^213354 ^603391 ^ 100000 0.5612
execute at @s run playsound block.note_block.harp ambient @s ^149344 ^622331 ^ 100000 0.6674
execute at @s run playsound block.note_block.harp ambient @s ^42666 ^638576 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1

