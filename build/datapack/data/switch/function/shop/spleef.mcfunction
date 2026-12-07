
#> switch:shop/spleef
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#

# Snow blocks
execute if score @s switch.trigger.shop matches 3001 if score @s switch.spleef.snow_block matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 3001 if score @s switch.spleef.snow_block matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 3001 if score @s switch.spleef.snow_block matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 3001 if score @s switch.spleef.snow_block matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 3001 if score @s switch.spleef.snow_block matches 4 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 3001 if score @s switch.spleef.snow_block matches 5 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}

execute if score @s switch.trigger.shop matches 3001 if score #success switch.data matches 1.. run scoreboard players add @s switch.spleef.snow_block 1
execute if score @s switch.trigger.shop matches 3001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 3001 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Snow blocks
execute if score @s switch.trigger.shop matches 103001 if score @s switch.spleef.snow_block matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 103001 if score @s switch.spleef.snow_block matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 103001 if score @s switch.spleef.snow_block matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 103001 if score @s switch.spleef.snow_block matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 103001 if score @s switch.spleef.snow_block matches 5 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 103001 if score @s switch.spleef.snow_block matches 6.. store success score #success switch.data run function switch:engine/refund_money {amount:240}

execute if score @s switch.trigger.shop matches 103001 if score #success switch.data matches 1.. run scoreboard players remove @s switch.spleef.snow_block 1
execute if score @s switch.trigger.shop matches 103001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Powder snow
execute if score @s switch.trigger.shop matches 3002 if score @s switch.spleef.powder_snow matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 3002 if score @s switch.spleef.powder_snow matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 3002 if score @s switch.spleef.powder_snow matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 3002 if score @s switch.spleef.powder_snow matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}

execute if score @s switch.trigger.shop matches 3002 if score #success switch.data matches 1.. run scoreboard players add @s switch.spleef.powder_snow 1
execute if score @s switch.trigger.shop matches 3002 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 3002 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Powder snow
execute if score @s switch.trigger.shop matches 103002 if score @s switch.spleef.powder_snow matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 103002 if score @s switch.spleef.powder_snow matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 103002 if score @s switch.spleef.powder_snow matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 103002 if score @s switch.spleef.powder_snow matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:160}

execute if score @s switch.trigger.shop matches 103002 if score #success switch.data matches 1.. run scoreboard players remove @s switch.spleef.powder_snow 1
execute if score @s switch.trigger.shop matches 103002 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Shovel
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 4 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 5 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 6 if score @s switch.money matches 350.. store success score #success switch.data run function switch:engine/spend_money {amount:350}
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 7 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 8 if score @s switch.money matches 450.. store success score #success switch.data run function switch:engine/spend_money {amount:450}
execute if score @s switch.trigger.shop matches 3003 if score @s switch.spleef.shovel matches 9 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}

execute if score @s switch.trigger.shop matches 3003 if score #success switch.data matches 1.. run scoreboard players add @s switch.spleef.shovel 1
execute if score @s switch.trigger.shop matches 3003 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 3003 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Shovel
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 5 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 6 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 7 store success score #success switch.data run function switch:engine/refund_money {amount:280}
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 8 store success score #success switch.data run function switch:engine/refund_money {amount:320}
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 9 store success score #success switch.data run function switch:engine/refund_money {amount:360}
execute if score @s switch.trigger.shop matches 103003 if score @s switch.spleef.shovel matches 10.. store success score #success switch.data run function switch:engine/refund_money {amount:400}

execute if score @s switch.trigger.shop matches 103003 if score #success switch.data matches 1.. run scoreboard players remove @s switch.spleef.shovel 1
execute if score @s switch.trigger.shop matches 103003 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Messages
execute if score @s switch.trigger.shop matches 3000 run playsound block.note_block.bell ambient @s
function switch:shop/translations/spleef

