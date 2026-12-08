
#> switch:cosmetics/hats/second
#
# @within	switch:second
#

execute if score #engine_state switch.data matches 3 if function switch:cosmetics/hats/hidden run return run function switch:cosmetics/hats/take_off

# A head holding anything but a hat, such as a mode's helmet, keeps it
execute as @a[gamemode=!spectator] unless items entity @s armor.head *[!custom_data~{switch:{hat:true}}] run function switch:cosmetics/hats/wear

