
#> switch:cosmetics/hats/take_off
#
# @within	switch:cosmetics/hats/second
#

execute as @a if items entity @s armor.head *[custom_data~{switch:{hat:true}}] run item replace entity @s armor.head with air

