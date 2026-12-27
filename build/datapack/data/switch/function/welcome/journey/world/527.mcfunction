
#> switch:welcome/journey/world/527
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/524_527
#

tp 5317c4-0-0-4-0 10047.717 111.0 -11951.761 37.972 90.0
execute as 5317c4-0-0-4-0 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-4-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-4-0 at @s run summon item_display 10047.5 111.5 -11951.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/water"}}}
execute as 5317c4-0-0-4-0 at @s run item replace entity @s weapon.mainhand with bucket
tp 5317c4-0-0-4-1 10041.184 141.0 -11954.297 -68.771 73.353
tp 5317c4-0-0-4-2 10047.299 141.0 -11945.575 90.516 77.857
tp 5317c4-0-0-4-3 10058.5 145.0 -11954.5 75.862 69.029
tp 5317c4-0-0-4-4 10050.496 141.0 -11955.856 393.719 79.002
tp 5317c4-0-0-4-5 10058.177 141.0 -11945.383 -238.724 63.213
execute at @s run playsound block.note_block.harp ambient @s ^119475 ^497865 ^ 100000 0.6674
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1

