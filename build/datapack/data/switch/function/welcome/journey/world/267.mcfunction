
#> switch:welcome/journey/world/267
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/266_269
#

tp 5317c4-0-0-2-0 10037.315 133.252 -9974.769 -2.825 -1.383
tp 5317c4-0-0-2-1 10032.023 132.0 -9974.405 -23.941 -3.587
execute as 5317c4-0-0-2-1 at @s run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-2 10040.568 132.0 -9975.485 34.944 6.985
execute as 5317c4-0-0-2-2 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-2-2 at @s run summon arrow 10040.568119855641 133.5 -9975.485184753186 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-0.957d,-0.266d,2.831d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-2-2 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
tp 5317c4-0-0-2-3 10037.591 134.0 -9958.939 175.031 6.321
tp 5317c4-0-0-2-4 10041.935 134.432 -9958.943 89.836 19.722
tp 5317c4-0-0-2-5 10028.552 128.333 -9954.649 -235.344 67.957
tp 5317c4-0-0-2-6 10031.187 131.001 -9959.428 -86.01 9.838
tp 5317c4-0-0-2-7 10047.49 126.966 -9958.642 88.782 11.168
tp 5317c4-0-0-2-8 10028.237 122.0 -9958.441 -87.841 7.761
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

