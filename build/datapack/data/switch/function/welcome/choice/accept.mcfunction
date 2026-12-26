
#> switch:welcome/choice/accept
#
# @executed	as the player & at current position
#
# @within	switch:welcome/choice/click
#

scoreboard players operation @s switch.welcome.language = @s switch.welcome.side
execute if score @s switch.welcome.language matches 10 run data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:8,transformation:{left_rotation:[0.1589f,0.0000f,0.0000f,0.9873f]}}
execute if score @s switch.welcome.language matches 11 run data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:8,transformation:{left_rotation:[0.1123f,-0.6981f,-0.1123f,0.6981f]}}
function switch:welcome/choice/count
execute if score #welcome_wait switch.data matches 2..113 run execute as @s at @s run playsound block.wooden_button.click_on ambient @s ~ ~ ~ 1 1

