
#> switch:welcome/choice/moment/35
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/33_42
#

data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{scale:[1.7f,1.7f,1.7f],translation:[0f,-1.0936f,3.3105f],left_rotation:[-0.0651f,-0.3622f,0.0254f,0.9295f]}}
execute as @s at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.42 0.8909

