
#> switch:welcome/journey/world/368
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/367_370
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2068.85,125.81,2080.32],Rotation:[-90.14f,5.97f],OnGround:0b}
tp 5317c4-0-0-3-0 2078.919 123.524 2081.072 -91.365 11.708
tp 5317c4-0-0-3-1 2077.531 123.501 2079.668 -91.803 5.842
tp 5317c4-0-0-3-2 2076.163 123.797 2081.518 -89.056 39.601
tp 5317c4-0-0-3-3 2074.35 123.0 2080.667 -86.237 13.721
execute as 5317c4-0-0-3-3 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-3 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-4 2073.458 124.177 2080.923 -90.311 25.855
execute as 5317c4-0-0-3-4 at @s run item replace entity @s weapon.mainhand with iron_spear[item_model="air"]
execute as 5317c4-0-0-3-4 at @s run swing @s mainhand whack 72

