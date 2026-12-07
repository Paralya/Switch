
#> switch:shop/murder_mystery
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#

# Knife
execute if score @s switch.trigger.shop matches 8001 if score @s switch.murder_mystery.knife matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 8001 if score @s switch.murder_mystery.knife matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 8001 if score @s switch.murder_mystery.knife matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 8001 if score @s switch.murder_mystery.knife matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 8001 if score @s switch.murder_mystery.knife matches 4 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 8001 if score @s switch.murder_mystery.knife matches 5 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 8001 if score @s switch.murder_mystery.knife matches 6 if score @s switch.money matches 350.. store success score #success switch.data run function switch:engine/spend_money {amount:350}
execute if score @s switch.trigger.shop matches 8001 if score @s switch.murder_mystery.knife matches 7 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}
execute if score @s switch.trigger.shop matches 8001 if score @s switch.murder_mystery.knife matches 8 if score @s switch.money matches 450.. store success score #success switch.data run function switch:engine/spend_money {amount:450}

execute if score @s switch.trigger.shop matches 8001 if score #success switch.data matches 1.. run scoreboard players add @s switch.murder_mystery.knife 1
execute if score @s switch.trigger.shop matches 8001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 8001 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Knife
execute if score @s switch.trigger.shop matches 108001 if score @s switch.murder_mystery.knife matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 108001 if score @s switch.murder_mystery.knife matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 108001 if score @s switch.murder_mystery.knife matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 108001 if score @s switch.murder_mystery.knife matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 108001 if score @s switch.murder_mystery.knife matches 5 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 108001 if score @s switch.murder_mystery.knife matches 6 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 108001 if score @s switch.murder_mystery.knife matches 7 store success score #success switch.data run function switch:engine/refund_money {amount:280}
execute if score @s switch.trigger.shop matches 108001 if score @s switch.murder_mystery.knife matches 8 store success score #success switch.data run function switch:engine/refund_money {amount:320}
execute if score @s switch.trigger.shop matches 108001 if score @s switch.murder_mystery.knife matches 9.. store success score #success switch.data run function switch:engine/refund_money {amount:360}

execute if score @s switch.trigger.shop matches 108001 if score #success switch.data matches 1.. run scoreboard players remove @s switch.murder_mystery.knife 1
execute if score @s switch.trigger.shop matches 108001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Bow
execute if score @s switch.trigger.shop matches 208002 store success score #success switch.data run scoreboard players set @s switch.murder_mystery.bow 0

execute if score @s switch.trigger.shop matches 8003 unless score @s switch.murder_mystery.bow.stardust matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 8003 if score #success switch.data matches 1.. run scoreboard players set @s switch.murder_mystery.bow.stardust 1
execute if score @s switch.trigger.shop matches 8003 if score #success switch.data matches 1.. run scoreboard players set @s switch.murder_mystery.bow 1
execute if score @s switch.trigger.shop matches 208003 if score @s switch.murder_mystery.bow.stardust matches 1 store success score #success switch.data run scoreboard players set @s switch.murder_mystery.bow 1
execute if score @s switch.trigger.shop matches 108003 if score @s switch.murder_mystery.bow.stardust matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 108003 if score #success switch.data matches 1.. run scoreboard players set @s switch.murder_mystery.bow.stardust 0
execute if score @s switch.trigger.shop matches 108003 if score #success switch.data matches 1.. if score @s switch.murder_mystery.bow matches 1 run scoreboard players set @s switch.murder_mystery.bow 0

execute if score @s switch.trigger.shop matches 8004 unless score @s switch.murder_mystery.bow.awakened_stardust matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 8004 if score #success switch.data matches 1.. run scoreboard players set @s switch.murder_mystery.bow.awakened_stardust 1
execute if score @s switch.trigger.shop matches 8004 if score #success switch.data matches 1.. run scoreboard players set @s switch.murder_mystery.bow 2
execute if score @s switch.trigger.shop matches 208004 if score @s switch.murder_mystery.bow.awakened_stardust matches 1 store success score #success switch.data run scoreboard players set @s switch.murder_mystery.bow 2
execute if score @s switch.trigger.shop matches 108004 if score @s switch.murder_mystery.bow.awakened_stardust matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 108004 if score #success switch.data matches 1.. run scoreboard players set @s switch.murder_mystery.bow.awakened_stardust 0
execute if score @s switch.trigger.shop matches 108004 if score #success switch.data matches 1.. if score @s switch.murder_mystery.bow matches 2 run scoreboard players set @s switch.murder_mystery.bow 0

execute if score @s switch.trigger.shop matches 8005 unless score @s switch.murder_mystery.bow.ultimate matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 8005 if score #success switch.data matches 1.. run scoreboard players set @s switch.murder_mystery.bow.ultimate 1
execute if score @s switch.trigger.shop matches 8005 if score #success switch.data matches 1.. run scoreboard players set @s switch.murder_mystery.bow 3
execute if score @s switch.trigger.shop matches 208005 if score @s switch.murder_mystery.bow.ultimate matches 1 store success score #success switch.data run scoreboard players set @s switch.murder_mystery.bow 3
execute if score @s switch.trigger.shop matches 108005 if score @s switch.murder_mystery.bow.ultimate matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 108005 if score #success switch.data matches 1.. run scoreboard players set @s switch.murder_mystery.bow.ultimate 0
execute if score @s switch.trigger.shop matches 108005 if score #success switch.data matches 1.. if score @s switch.murder_mystery.bow matches 3 run scoreboard players set @s switch.murder_mystery.bow 0

execute if score @s switch.trigger.shop matches 8002..8005 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 8002..8005 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s
execute if score @s switch.trigger.shop matches 208002..208005 if score #success switch.data matches 1.. run playsound item.armor.equip_generic ambient @s
execute if score @s switch.trigger.shop matches 108002..108005 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s

# Messages
execute if score @s switch.trigger.shop matches 8000 run playsound block.note_block.bell ambient @s
function switch:shop/translations/murder_mystery

