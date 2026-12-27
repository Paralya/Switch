
#> switch:welcome/journey/world/561
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/560_563
#

function switch:utils/read_profile
function switch:welcome/scenes/survive with storage switch:temp
tp 5317c4-0-0-5-0 6060.399 120.0 10062.58 -2.641 2.761
tp 5317c4-0-0-5-0 6060.394 120.0 10062.551 -12.756 2.232
tp 5317c4-0-0-5-1 6062.2 120.0 10061.4 -3.538 3.018
tp 5317c4-0-0-5-1 6062.2 120.0 10061.4 -13.319 2.892
tp 5317c4-0-0-5-2 6065.5 120.0 10072.2 93.538 2.307
execute as 5317c4-0-0-5-2 at @s run item replace entity @s weapon.mainhand with air
execute as 5317c4-0-0-5-2 at @s run item replace entity @s armor.chest with rotten_flesh[equippable={slot:"chest",asset_id:"switch:zombie_armor"}]
execute as 5317c4-0-0-5-2 at @s run item replace entity @s armor.legs with rotten_flesh[equippable={slot:"legs",asset_id:"switch:zombie_armor"}]
execute as 5317c4-0-0-5-2 at @s run item replace entity @s armor.feet with rotten_flesh[equippable={slot:"feet",asset_id:"switch:zombie_armor"}]
tp 5317c4-0-0-5-2 6065.5 120.0 10072.2 109.389 -0.235
tp 5317c4-0-0-5-3 6072.0 120.0 10060.5 87.893 2.945
execute as 5317c4-0-0-5-3 at @s run item replace entity @s weapon.mainhand with air
execute as 5317c4-0-0-5-3 at @s run item replace entity @s armor.chest with rotten_flesh[equippable={slot:"chest",asset_id:"switch:zombie_armor"}]
execute as 5317c4-0-0-5-3 at @s run item replace entity @s armor.legs with rotten_flesh[equippable={slot:"legs",asset_id:"switch:zombie_armor"}]
execute as 5317c4-0-0-5-3 at @s run item replace entity @s armor.feet with rotten_flesh[equippable={slot:"feet",asset_id:"switch:zombie_armor"}]
tp 5317c4-0-0-5-3 6072.0 120.0 10060.5 86.506 2.814
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -89.179 2.656
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -89.609 2.61
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 89.514 3.123
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 88.55 3.264
execute at @s run playsound block.barrel.open ambient @s ^0 ^480000 ^ 100000 0.5

