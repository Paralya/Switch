
#> switch:shop/de_a_coudre
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#

# Firework colour
execute if score @s switch.trigger.shop matches 206001 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6002 unless score @s switch.de_a_coudre.firework_color.red matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6002 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.red 1
execute if score @s switch.trigger.shop matches 6002 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 1
execute if score @s switch.trigger.shop matches 206002 if score @s switch.de_a_coudre.firework_color.red matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 1
execute if score @s switch.trigger.shop matches 106002 if score @s switch.de_a_coudre.firework_color.red matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106002 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.red 0
execute if score @s switch.trigger.shop matches 106002 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 1 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6003 unless score @s switch.de_a_coudre.firework_color.orange matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6003 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.orange 1
execute if score @s switch.trigger.shop matches 6003 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 2
execute if score @s switch.trigger.shop matches 206003 if score @s switch.de_a_coudre.firework_color.orange matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 2
execute if score @s switch.trigger.shop matches 106003 if score @s switch.de_a_coudre.firework_color.orange matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106003 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.orange 0
execute if score @s switch.trigger.shop matches 106003 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 2 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6004 unless score @s switch.de_a_coudre.firework_color.yellow matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6004 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.yellow 1
execute if score @s switch.trigger.shop matches 6004 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 3
execute if score @s switch.trigger.shop matches 206004 if score @s switch.de_a_coudre.firework_color.yellow matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 3
execute if score @s switch.trigger.shop matches 106004 if score @s switch.de_a_coudre.firework_color.yellow matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106004 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.yellow 0
execute if score @s switch.trigger.shop matches 106004 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 3 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6005 unless score @s switch.de_a_coudre.firework_color.lime matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6005 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.lime 1
execute if score @s switch.trigger.shop matches 6005 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 4
execute if score @s switch.trigger.shop matches 206005 if score @s switch.de_a_coudre.firework_color.lime matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 4
execute if score @s switch.trigger.shop matches 106005 if score @s switch.de_a_coudre.firework_color.lime matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106005 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.lime 0
execute if score @s switch.trigger.shop matches 106005 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 4 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6006 unless score @s switch.de_a_coudre.firework_color.cyan matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6006 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.cyan 1
execute if score @s switch.trigger.shop matches 6006 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 5
execute if score @s switch.trigger.shop matches 206006 if score @s switch.de_a_coudre.firework_color.cyan matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 5
execute if score @s switch.trigger.shop matches 106006 if score @s switch.de_a_coudre.firework_color.cyan matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106006 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.cyan 0
execute if score @s switch.trigger.shop matches 106006 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 5 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6007 unless score @s switch.de_a_coudre.firework_color.light_blue matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6007 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.light_blue 1
execute if score @s switch.trigger.shop matches 6007 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 6
execute if score @s switch.trigger.shop matches 206007 if score @s switch.de_a_coudre.firework_color.light_blue matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 6
execute if score @s switch.trigger.shop matches 106007 if score @s switch.de_a_coudre.firework_color.light_blue matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106007 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.light_blue 0
execute if score @s switch.trigger.shop matches 106007 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 6 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6008 unless score @s switch.de_a_coudre.firework_color.purple matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6008 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.purple 1
execute if score @s switch.trigger.shop matches 6008 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 7
execute if score @s switch.trigger.shop matches 206008 if score @s switch.de_a_coudre.firework_color.purple matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 7
execute if score @s switch.trigger.shop matches 106008 if score @s switch.de_a_coudre.firework_color.purple matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106008 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.purple 0
execute if score @s switch.trigger.shop matches 106008 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 7 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6009 unless score @s switch.de_a_coudre.firework_color.magenta matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6009 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.magenta 1
execute if score @s switch.trigger.shop matches 6009 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 8
execute if score @s switch.trigger.shop matches 206009 if score @s switch.de_a_coudre.firework_color.magenta matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 8
execute if score @s switch.trigger.shop matches 106009 if score @s switch.de_a_coudre.firework_color.magenta matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106009 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.magenta 0
execute if score @s switch.trigger.shop matches 106009 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 8 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6010 unless score @s switch.de_a_coudre.firework_color.pink matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6010 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.pink 1
execute if score @s switch.trigger.shop matches 6010 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 9
execute if score @s switch.trigger.shop matches 206010 if score @s switch.de_a_coudre.firework_color.pink matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 9
execute if score @s switch.trigger.shop matches 106010 if score @s switch.de_a_coudre.firework_color.pink matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106010 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.pink 0
execute if score @s switch.trigger.shop matches 106010 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 9 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6011 unless score @s switch.de_a_coudre.firework_color.white matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6011 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.white 1
execute if score @s switch.trigger.shop matches 6011 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 10
execute if score @s switch.trigger.shop matches 206011 if score @s switch.de_a_coudre.firework_color.white matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 10
execute if score @s switch.trigger.shop matches 106011 if score @s switch.de_a_coudre.firework_color.white matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106011 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.white 0
execute if score @s switch.trigger.shop matches 106011 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 10 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6012 unless score @s switch.de_a_coudre.firework_color.tricolour matches 1 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 6012 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.tricolour 1
execute if score @s switch.trigger.shop matches 6012 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 11
execute if score @s switch.trigger.shop matches 206012 if score @s switch.de_a_coudre.firework_color.tricolour matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 11
execute if score @s switch.trigger.shop matches 106012 if score @s switch.de_a_coudre.firework_color.tricolour matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 106012 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.tricolour 0
execute if score @s switch.trigger.shop matches 106012 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 11 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6013 unless score @s switch.de_a_coudre.firework_color.rainbow matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 6013 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.rainbow 1
execute if score @s switch.trigger.shop matches 6013 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color 12
execute if score @s switch.trigger.shop matches 206013 if score @s switch.de_a_coudre.firework_color.rainbow matches 1 store success score #success switch.data run scoreboard players set @s switch.de_a_coudre.firework_color 12
execute if score @s switch.trigger.shop matches 106013 if score @s switch.de_a_coudre.firework_color.rainbow matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 106013 if score #success switch.data matches 1.. run scoreboard players set @s switch.de_a_coudre.firework_color.rainbow 0
execute if score @s switch.trigger.shop matches 106013 if score #success switch.data matches 1.. if score @s switch.de_a_coudre.firework_color matches 12 run scoreboard players set @s switch.de_a_coudre.firework_color 0

execute if score @s switch.trigger.shop matches 6001..6013 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 6001..6013 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s
execute if score @s switch.trigger.shop matches 206001..206013 if score #success switch.data matches 1.. run playsound item.armor.equip_generic ambient @s
execute if score @s switch.trigger.shop matches 106001..106013 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s

# Firework shape
execute if score @s switch.trigger.shop matches 6014 if score @s switch.de_a_coudre.firework_shape matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 6014 if score @s switch.de_a_coudre.firework_shape matches 1 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 6014 if score @s switch.de_a_coudre.firework_shape matches 2 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 6014 if score @s switch.de_a_coudre.firework_shape matches 3 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}

execute if score @s switch.trigger.shop matches 6014 if score #success switch.data matches 1.. run scoreboard players add @s switch.de_a_coudre.firework_shape 1
execute if score @s switch.trigger.shop matches 6014 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 6014 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Firework shape
execute if score @s switch.trigger.shop matches 106014 if score @s switch.de_a_coudre.firework_shape matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 106014 if score @s switch.de_a_coudre.firework_shape matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 106014 if score @s switch.de_a_coudre.firework_shape matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 106014 if score @s switch.de_a_coudre.firework_shape matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:320}

execute if score @s switch.trigger.shop matches 106014 if score #success switch.data matches 1.. run scoreboard players remove @s switch.de_a_coudre.firework_shape 1
execute if score @s switch.trigger.shop matches 106014 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Messages
execute if score @s switch.trigger.shop matches 6000 run playsound block.note_block.bell ambient @s
function switch:shop/translations/de_a_coudre

