
#> switch:welcome/journey/world/489
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/486_489
#

tp 5317c4-0-0-4-0 10050.319 141.0 -11949.248 89.91 18.279
tp 5317c4-0-0-4-1 10041.184 141.0 -11954.297 -61.376 3.246
tp 5317c4-0-0-4-2 10046.298 141.0 -11945.565 89.544 78.112
tp 5317c4-0-0-4-3 10058.5 145.001 -11954.5 92.53 69.299
tp 5317c4-0-0-4-4 10050.588 141.121 -11956.492 280.188 -9.568
tp 5317c4-0-0-4-5 10056.037 141.0 -11945.046 -264.144 2.648
execute as 5317c4-0-0-4-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-4-5 at @s run item replace entity @s weapon.mainhand with air
execute as 5317c4-0-0-4-5 at @s run summon item_display 10055.6 142.4 -11945.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},teleport_duration:5,item:{id:"wind_charge"},billboard:"center",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.9f,0.9f,0.9f]}}

