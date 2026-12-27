
#> switch:welcome/journey/world/474
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/471_474
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10035.0,147.3,-11950.4],Rotation:[-86.0f,11.0f],OnGround:1b}
tp 5317c4-0-0-4-0 10050.447 141.0 -11948.284 -0.917 79.138
tp 5317c4-0-0-4-1 10041.611 141.0 -11954.364 -51.546 2.664
tp 5317c4-0-0-4-2 10045.293 141.0 -11945.528 89.201 78.986
tp 5317c4-0-0-4-3 10058.5 144.166 -11954.5 75.23 63.38
execute as 5317c4-0-0-4-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-4-3 at @s run summon block_display 10058.0 143.0 -11955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:chiseled_bookshelf"}
tp 5317c4-0-0-4-4 10050.532 141.0 -11955.703 179.104 78.884
tp 5317c4-0-0-4-5 10055.712 141.0 -11945.484 -90.555 79.108
execute at @s run playsound block.grass.place ambient @s ^0 ^0 ^ 100000 1
execute at @s run playsound entity.item.pickup ambient @s ^0 ^480000 ^ 100000 1
execute at @s run playsound block.note_block.harp ambient @s ^-53333 ^150849 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^297603 ^946307 ^ 100000 0.5946
execute at @s run playsound block.note_block.bass ambient @s ^0 ^960000 ^ 100000 0.9439
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

