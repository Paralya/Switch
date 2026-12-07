
#> switch:shop/spectres_game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#

# Number of arrows (spectre)
execute if score @s switch.trigger.shop matches 5001 if score @s switch.spectres_game.sp_arrows matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 5001 if score @s switch.spectres_game.sp_arrows matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 5001 if score @s switch.spectres_game.sp_arrows matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 5001 if score @s switch.spectres_game.sp_arrows matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 5001 if score @s switch.spectres_game.sp_arrows matches 4 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 5001 if score @s switch.spectres_game.sp_arrows matches 5 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 5001 if score @s switch.spectres_game.sp_arrows matches 6 if score @s switch.money matches 350.. store success score #success switch.data run function switch:engine/spend_money {amount:350}
execute if score @s switch.trigger.shop matches 5001 if score @s switch.spectres_game.sp_arrows matches 7 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}
execute if score @s switch.trigger.shop matches 5001 if score @s switch.spectres_game.sp_arrows matches 8 if score @s switch.money matches 450.. store success score #success switch.data run function switch:engine/spend_money {amount:450}

execute if score @s switch.trigger.shop matches 5001 if score #success switch.data matches 1.. run scoreboard players add @s switch.spectres_game.sp_arrows 1
execute if score @s switch.trigger.shop matches 5001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 5001 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Number of arrows (spectre)
execute if score @s switch.trigger.shop matches 105001 if score @s switch.spectres_game.sp_arrows matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 105001 if score @s switch.spectres_game.sp_arrows matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 105001 if score @s switch.spectres_game.sp_arrows matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 105001 if score @s switch.spectres_game.sp_arrows matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 105001 if score @s switch.spectres_game.sp_arrows matches 5 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 105001 if score @s switch.spectres_game.sp_arrows matches 6 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 105001 if score @s switch.spectres_game.sp_arrows matches 7 store success score #success switch.data run function switch:engine/refund_money {amount:280}
execute if score @s switch.trigger.shop matches 105001 if score @s switch.spectres_game.sp_arrows matches 8 store success score #success switch.data run function switch:engine/refund_money {amount:320}
execute if score @s switch.trigger.shop matches 105001 if score @s switch.spectres_game.sp_arrows matches 9.. store success score #success switch.data run function switch:engine/refund_money {amount:360}

execute if score @s switch.trigger.shop matches 105001 if score #success switch.data matches 1.. run scoreboard players remove @s switch.spectres_game.sp_arrows 1
execute if score @s switch.trigger.shop matches 105001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Number of TNT (spectre)
execute if score @s switch.trigger.shop matches 5002 if score @s switch.spectres_game.sp_tnt matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 5002 if score @s switch.spectres_game.sp_tnt matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 5002 if score @s switch.spectres_game.sp_tnt matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}

execute if score @s switch.trigger.shop matches 5002 if score #success switch.data matches 1.. run scoreboard players add @s switch.spectres_game.sp_tnt 1
execute if score @s switch.trigger.shop matches 5002 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 5002 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Number of TNT (spectre)
execute if score @s switch.trigger.shop matches 105002 if score @s switch.spectres_game.sp_tnt matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 105002 if score @s switch.spectres_game.sp_tnt matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 105002 if score @s switch.spectres_game.sp_tnt matches 3.. store success score #success switch.data run function switch:engine/refund_money {amount:120}

execute if score @s switch.trigger.shop matches 105002 if score #success switch.data matches 1.. run scoreboard players remove @s switch.spectres_game.sp_tnt 1
execute if score @s switch.trigger.shop matches 105002 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Number of arrows (visible)
execute if score @s switch.trigger.shop matches 5003 if score @s switch.spectres_game.vi_arrows matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 5003 if score @s switch.spectres_game.vi_arrows matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 5003 if score @s switch.spectres_game.vi_arrows matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 5003 if score @s switch.spectres_game.vi_arrows matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 5003 if score @s switch.spectres_game.vi_arrows matches 4 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 5003 if score @s switch.spectres_game.vi_arrows matches 5 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 5003 if score @s switch.spectres_game.vi_arrows matches 6 if score @s switch.money matches 350.. store success score #success switch.data run function switch:engine/spend_money {amount:350}
execute if score @s switch.trigger.shop matches 5003 if score @s switch.spectres_game.vi_arrows matches 7 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}

execute if score @s switch.trigger.shop matches 5003 if score #success switch.data matches 1.. run scoreboard players add @s switch.spectres_game.vi_arrows 1
execute if score @s switch.trigger.shop matches 5003 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 5003 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Number of arrows (visible)
execute if score @s switch.trigger.shop matches 105003 if score @s switch.spectres_game.vi_arrows matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 105003 if score @s switch.spectres_game.vi_arrows matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 105003 if score @s switch.spectres_game.vi_arrows matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 105003 if score @s switch.spectres_game.vi_arrows matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 105003 if score @s switch.spectres_game.vi_arrows matches 5 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 105003 if score @s switch.spectres_game.vi_arrows matches 6 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 105003 if score @s switch.spectres_game.vi_arrows matches 7 store success score #success switch.data run function switch:engine/refund_money {amount:280}
execute if score @s switch.trigger.shop matches 105003 if score @s switch.spectres_game.vi_arrows matches 8.. store success score #success switch.data run function switch:engine/refund_money {amount:320}

execute if score @s switch.trigger.shop matches 105003 if score #success switch.data matches 1.. run scoreboard players remove @s switch.spectres_game.vi_arrows 1
execute if score @s switch.trigger.shop matches 105003 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Number of TNT (visible)
execute if score @s switch.trigger.shop matches 5004 if score @s switch.spectres_game.vi_tnt matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 5004 if score @s switch.spectres_game.vi_tnt matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 5004 if score @s switch.spectres_game.vi_tnt matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}

execute if score @s switch.trigger.shop matches 5004 if score #success switch.data matches 1.. run scoreboard players add @s switch.spectres_game.vi_tnt 1
execute if score @s switch.trigger.shop matches 5004 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 5004 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Number of TNT (visible)
execute if score @s switch.trigger.shop matches 105004 if score @s switch.spectres_game.vi_tnt matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 105004 if score @s switch.spectres_game.vi_tnt matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 105004 if score @s switch.spectres_game.vi_tnt matches 3.. store success score #success switch.data run function switch:engine/refund_money {amount:120}

execute if score @s switch.trigger.shop matches 105004 if score #success switch.data matches 1.. run scoreboard players remove @s switch.spectres_game.vi_tnt 1
execute if score @s switch.trigger.shop matches 105004 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Messages
execute if score @s switch.trigger.shop matches 5000 run playsound block.note_block.bell ambient @s
function switch:shop/translations/spectres_game

