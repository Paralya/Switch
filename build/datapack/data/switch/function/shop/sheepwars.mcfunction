
#> switch:shop/sheepwars
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#

# Kit Chosen
scoreboard players add @s switch.sheepwars.chosen_kit 0

execute if score @s switch.trigger.shop matches 4051 run scoreboard players set @s switch.sheepwars.chosen_kit 1
execute if score @s switch.trigger.shop matches 4052 run scoreboard players set @s switch.sheepwars.chosen_kit 2
execute if score @s switch.trigger.shop matches 4053 run scoreboard players set @s switch.sheepwars.chosen_kit 3
execute if score @s switch.trigger.shop matches 4054 run scoreboard players set @s switch.sheepwars.chosen_kit 4
execute if score @s switch.trigger.shop matches 4055 run scoreboard players set @s switch.sheepwars.chosen_kit 5
execute if score @s switch.trigger.shop matches 4056 run scoreboard players set @s switch.sheepwars.chosen_kit 6
execute if score @s switch.trigger.shop matches 4057 run scoreboard players set @s switch.sheepwars.chosen_kit 7

# Kit 'More health'
execute if score @s switch.trigger.shop matches 4001 if score @s switch.sheepwars.kit_health matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 4001 if score @s switch.sheepwars.kit_health matches 1 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 4001 if score @s switch.sheepwars.kit_health matches 2 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 4001 if score @s switch.sheepwars.kit_health matches 3 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}

execute if score @s switch.trigger.shop matches 4001 if score #success switch.data matches 1.. run scoreboard players add @s switch.sheepwars.kit_health 1
execute if score @s switch.trigger.shop matches 4001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 4001 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Kit 'More health'
execute if score @s switch.trigger.shop matches 104001 if score @s switch.sheepwars.kit_health matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 104001 if score @s switch.sheepwars.kit_health matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 104001 if score @s switch.sheepwars.kit_health matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 104001 if score @s switch.sheepwars.kit_health matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:200}

execute if score @s switch.trigger.shop matches 104001 if score #success switch.data matches 1.. run scoreboard players remove @s switch.sheepwars.kit_health 1
execute if score @s switch.trigger.shop matches 104001 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Kit 'Better Bow'
execute if score @s switch.trigger.shop matches 4002 if score @s switch.sheepwars.kit_bow matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 4002 if score @s switch.sheepwars.kit_bow matches 1 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 4002 if score @s switch.sheepwars.kit_bow matches 2 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 4002 if score @s switch.sheepwars.kit_bow matches 3 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}

execute if score @s switch.trigger.shop matches 4002 if score #success switch.data matches 1.. run scoreboard players add @s switch.sheepwars.kit_bow 1
execute if score @s switch.trigger.shop matches 4002 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 4002 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Kit 'Better Bow'
execute if score @s switch.trigger.shop matches 104002 if score @s switch.sheepwars.kit_bow matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 104002 if score @s switch.sheepwars.kit_bow matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 104002 if score @s switch.sheepwars.kit_bow matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 104002 if score @s switch.sheepwars.kit_bow matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:200}

execute if score @s switch.trigger.shop matches 104002 if score #success switch.data matches 1.. run scoreboard players remove @s switch.sheepwars.kit_bow 1
execute if score @s switch.trigger.shop matches 104002 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Kit 'Better Sword'
execute if score @s switch.trigger.shop matches 4003 if score @s switch.sheepwars.kit_sword matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 4003 if score @s switch.sheepwars.kit_sword matches 1 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 4003 if score @s switch.sheepwars.kit_sword matches 2 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 4003 if score @s switch.sheepwars.kit_sword matches 3 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}

execute if score @s switch.trigger.shop matches 4003 if score #success switch.data matches 1.. run scoreboard players add @s switch.sheepwars.kit_sword 1
execute if score @s switch.trigger.shop matches 4003 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 4003 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Kit 'Better Sword'
execute if score @s switch.trigger.shop matches 104003 if score @s switch.sheepwars.kit_sword matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 104003 if score @s switch.sheepwars.kit_sword matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 104003 if score @s switch.sheepwars.kit_sword matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 104003 if score @s switch.sheepwars.kit_sword matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:200}

execute if score @s switch.trigger.shop matches 104003 if score #success switch.data matches 1.. run scoreboard players remove @s switch.sheepwars.kit_sword 1
execute if score @s switch.trigger.shop matches 104003 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Kit 'More sheep'
execute if score @s switch.trigger.shop matches 4004 if score @s switch.sheepwars.kit_more_sheep matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 4004 if score @s switch.sheepwars.kit_more_sheep matches 1 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 4004 if score @s switch.sheepwars.kit_more_sheep matches 2 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 4004 if score @s switch.sheepwars.kit_more_sheep matches 3 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}

execute if score @s switch.trigger.shop matches 4004 if score #success switch.data matches 1.. run scoreboard players add @s switch.sheepwars.kit_more_sheep 1
execute if score @s switch.trigger.shop matches 4004 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 4004 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Kit 'More sheep'
execute if score @s switch.trigger.shop matches 104004 if score @s switch.sheepwars.kit_more_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 104004 if score @s switch.sheepwars.kit_more_sheep matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 104004 if score @s switch.sheepwars.kit_more_sheep matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 104004 if score @s switch.sheepwars.kit_more_sheep matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:200}

execute if score @s switch.trigger.shop matches 104004 if score #success switch.data matches 1.. run scoreboard players remove @s switch.sheepwars.kit_more_sheep 1
execute if score @s switch.trigger.shop matches 104004 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Kit 'Builder'
execute if score @s switch.trigger.shop matches 4005 if score @s switch.sheepwars.kit_builder matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 4005 if score @s switch.sheepwars.kit_builder matches 1 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 4005 if score @s switch.sheepwars.kit_builder matches 2 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 4005 if score @s switch.sheepwars.kit_builder matches 3 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}

execute if score @s switch.trigger.shop matches 4005 if score #success switch.data matches 1.. run scoreboard players add @s switch.sheepwars.kit_builder 1
execute if score @s switch.trigger.shop matches 4005 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 4005 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Kit 'Builder'
execute if score @s switch.trigger.shop matches 104005 if score @s switch.sheepwars.kit_builder matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 104005 if score @s switch.sheepwars.kit_builder matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 104005 if score @s switch.sheepwars.kit_builder matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 104005 if score @s switch.sheepwars.kit_builder matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:200}

execute if score @s switch.trigger.shop matches 104005 if score #success switch.data matches 1.. run scoreboard players remove @s switch.sheepwars.kit_builder 1
execute if score @s switch.trigger.shop matches 104005 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Kit 'Mobility'
execute if score @s switch.trigger.shop matches 4006 if score @s switch.sheepwars.kit_mobility matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 4006 if score @s switch.sheepwars.kit_mobility matches 1 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 4006 if score @s switch.sheepwars.kit_mobility matches 2 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 4006 if score @s switch.sheepwars.kit_mobility matches 3 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}

execute if score @s switch.trigger.shop matches 4006 if score #success switch.data matches 1.. run scoreboard players add @s switch.sheepwars.kit_mobility 1
execute if score @s switch.trigger.shop matches 4006 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 4006 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Kit 'Mobility'
execute if score @s switch.trigger.shop matches 104006 if score @s switch.sheepwars.kit_mobility matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 104006 if score @s switch.sheepwars.kit_mobility matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 104006 if score @s switch.sheepwars.kit_mobility matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 104006 if score @s switch.sheepwars.kit_mobility matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:200}

execute if score @s switch.trigger.shop matches 104006 if score #success switch.data matches 1.. run scoreboard players remove @s switch.sheepwars.kit_mobility 1
execute if score @s switch.trigger.shop matches 104006 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Kit 'Armored sheep'
execute if score @s switch.trigger.shop matches 4007 if score @s switch.sheepwars.kit_armored_sheep matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 4007 if score @s switch.sheepwars.kit_armored_sheep matches 1 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 4007 if score @s switch.sheepwars.kit_armored_sheep matches 2 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 4007 if score @s switch.sheepwars.kit_armored_sheep matches 3 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}

execute if score @s switch.trigger.shop matches 4007 if score #success switch.data matches 1.. run scoreboard players add @s switch.sheepwars.kit_armored_sheep 1
execute if score @s switch.trigger.shop matches 4007 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 4007 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Kit 'Armored sheep'
execute if score @s switch.trigger.shop matches 104007 if score @s switch.sheepwars.kit_armored_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 104007 if score @s switch.sheepwars.kit_armored_sheep matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 104007 if score @s switch.sheepwars.kit_armored_sheep matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 104007 if score @s switch.sheepwars.kit_armored_sheep matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:200}

execute if score @s switch.trigger.shop matches 104007 if score #success switch.data matches 1.. run scoreboard players remove @s switch.sheepwars.kit_armored_sheep 1
execute if score @s switch.trigger.shop matches 104007 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Messages
execute if score @s switch.trigger.shop matches 4000 run playsound block.note_block.bell ambient @s
function switch:shop/translations/sheepwars

