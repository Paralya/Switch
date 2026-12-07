
#> switch:shop/fish_fight
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#

# Fish
execute if score @s switch.trigger.shop matches 7001 if score @s switch.fish_fight.fish matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 7001 if score @s switch.fish_fight.fish matches 1 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 7001 if score @s switch.fish_fight.fish matches 2 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 7001 if score @s switch.fish_fight.fish matches 3 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}
execute if score @s switch.trigger.shop matches 7001 if score @s switch.fish_fight.fish matches 4 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}

execute if score @s switch.trigger.shop matches 7001 if score #success switch.data matches 1.. run scoreboard players add @s switch.fish_fight.fish 1
execute if score @s switch.trigger.shop matches 7001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 7001 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Fish
execute if score @s switch.trigger.shop matches 107001 if score @s switch.fish_fight.fish matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 107001 if score @s switch.fish_fight.fish matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 107001 if score @s switch.fish_fight.fish matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 107001 if score @s switch.fish_fight.fish matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:320}
execute if score @s switch.trigger.shop matches 107001 if score @s switch.fish_fight.fish matches 5.. store success score #success switch.data run function switch:engine/refund_money {amount:400}

execute if score @s switch.trigger.shop matches 107001 if score #success switch.data matches 1.. run scoreboard players remove @s switch.fish_fight.fish 1
execute if score @s switch.trigger.shop matches 107001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Messages
execute if score @s switch.trigger.shop matches 7000 run playsound block.note_block.bell ambient @s
function switch:shop/translations/fish_fight

