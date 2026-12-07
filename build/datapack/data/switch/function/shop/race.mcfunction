
#> switch:shop/race
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#

# Kart
execute if score @s switch.trigger.shop matches 209001 store success score #success switch.data run scoreboard players set @s switch.race.kart 0
execute if score @s switch.trigger.shop matches 209002 store success score #success switch.data run scoreboard players set @s switch.race.kart 1
execute if score @s switch.trigger.shop matches 209003 store success score #success switch.data run scoreboard players set @s switch.race.kart 2
execute if score @s switch.trigger.shop matches 209004 store success score #success switch.data run scoreboard players set @s switch.race.kart 3
execute if score @s switch.trigger.shop matches 209005 store success score #success switch.data run scoreboard players set @s switch.race.kart 4

execute if score @s switch.trigger.shop matches 9006 unless score @s switch.race.kart.saddled_pig matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9006 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.saddled_pig 1
execute if score @s switch.trigger.shop matches 9006 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 5
execute if score @s switch.trigger.shop matches 209006 if score @s switch.race.kart.saddled_pig matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 5
execute if score @s switch.trigger.shop matches 109006 if score @s switch.race.kart.saddled_pig matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109006 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.saddled_pig 0
execute if score @s switch.trigger.shop matches 109006 if score #success switch.data matches 1.. if score @s switch.race.kart matches 5 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9007 unless score @s switch.race.kart.sheared_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9007 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.sheared_sheep 1
execute if score @s switch.trigger.shop matches 9007 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 6
execute if score @s switch.trigger.shop matches 209007 if score @s switch.race.kart.sheared_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 6
execute if score @s switch.trigger.shop matches 109007 if score @s switch.race.kart.sheared_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109007 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.sheared_sheep 0
execute if score @s switch.trigger.shop matches 109007 if score #success switch.data matches 1.. if score @s switch.race.kart matches 6 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9008 unless score @s switch.race.kart.orange_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9008 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.orange_sheep 1
execute if score @s switch.trigger.shop matches 9008 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 7
execute if score @s switch.trigger.shop matches 209008 if score @s switch.race.kart.orange_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 7
execute if score @s switch.trigger.shop matches 109008 if score @s switch.race.kart.orange_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109008 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.orange_sheep 0
execute if score @s switch.trigger.shop matches 109008 if score #success switch.data matches 1.. if score @s switch.race.kart matches 7 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9009 unless score @s switch.race.kart.magenta_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9009 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.magenta_sheep 1
execute if score @s switch.trigger.shop matches 9009 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 8
execute if score @s switch.trigger.shop matches 209009 if score @s switch.race.kart.magenta_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 8
execute if score @s switch.trigger.shop matches 109009 if score @s switch.race.kart.magenta_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109009 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.magenta_sheep 0
execute if score @s switch.trigger.shop matches 109009 if score #success switch.data matches 1.. if score @s switch.race.kart matches 8 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9010 unless score @s switch.race.kart.light_blue_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9010 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.light_blue_sheep 1
execute if score @s switch.trigger.shop matches 9010 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 9
execute if score @s switch.trigger.shop matches 209010 if score @s switch.race.kart.light_blue_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 9
execute if score @s switch.trigger.shop matches 109010 if score @s switch.race.kart.light_blue_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109010 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.light_blue_sheep 0
execute if score @s switch.trigger.shop matches 109010 if score #success switch.data matches 1.. if score @s switch.race.kart matches 9 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9011 unless score @s switch.race.kart.yellow_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9011 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.yellow_sheep 1
execute if score @s switch.trigger.shop matches 9011 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 10
execute if score @s switch.trigger.shop matches 209011 if score @s switch.race.kart.yellow_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 10
execute if score @s switch.trigger.shop matches 109011 if score @s switch.race.kart.yellow_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109011 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.yellow_sheep 0
execute if score @s switch.trigger.shop matches 109011 if score #success switch.data matches 1.. if score @s switch.race.kart matches 10 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9012 unless score @s switch.race.kart.lime_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9012 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.lime_sheep 1
execute if score @s switch.trigger.shop matches 9012 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 11
execute if score @s switch.trigger.shop matches 209012 if score @s switch.race.kart.lime_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 11
execute if score @s switch.trigger.shop matches 109012 if score @s switch.race.kart.lime_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109012 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.lime_sheep 0
execute if score @s switch.trigger.shop matches 109012 if score #success switch.data matches 1.. if score @s switch.race.kart matches 11 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9013 unless score @s switch.race.kart.pink_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9013 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.pink_sheep 1
execute if score @s switch.trigger.shop matches 9013 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 12
execute if score @s switch.trigger.shop matches 209013 if score @s switch.race.kart.pink_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 12
execute if score @s switch.trigger.shop matches 109013 if score @s switch.race.kart.pink_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109013 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.pink_sheep 0
execute if score @s switch.trigger.shop matches 109013 if score #success switch.data matches 1.. if score @s switch.race.kart matches 12 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9014 unless score @s switch.race.kart.gray_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9014 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.gray_sheep 1
execute if score @s switch.trigger.shop matches 9014 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 13
execute if score @s switch.trigger.shop matches 209014 if score @s switch.race.kart.gray_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 13
execute if score @s switch.trigger.shop matches 109014 if score @s switch.race.kart.gray_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109014 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.gray_sheep 0
execute if score @s switch.trigger.shop matches 109014 if score #success switch.data matches 1.. if score @s switch.race.kart matches 13 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9015 unless score @s switch.race.kart.light_gray_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9015 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.light_gray_sheep 1
execute if score @s switch.trigger.shop matches 9015 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 14
execute if score @s switch.trigger.shop matches 209015 if score @s switch.race.kart.light_gray_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 14
execute if score @s switch.trigger.shop matches 109015 if score @s switch.race.kart.light_gray_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109015 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.light_gray_sheep 0
execute if score @s switch.trigger.shop matches 109015 if score #success switch.data matches 1.. if score @s switch.race.kart matches 14 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9016 unless score @s switch.race.kart.cyan_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9016 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.cyan_sheep 1
execute if score @s switch.trigger.shop matches 9016 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 15
execute if score @s switch.trigger.shop matches 209016 if score @s switch.race.kart.cyan_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 15
execute if score @s switch.trigger.shop matches 109016 if score @s switch.race.kart.cyan_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109016 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.cyan_sheep 0
execute if score @s switch.trigger.shop matches 109016 if score #success switch.data matches 1.. if score @s switch.race.kart matches 15 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9017 unless score @s switch.race.kart.purple_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9017 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.purple_sheep 1
execute if score @s switch.trigger.shop matches 9017 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 16
execute if score @s switch.trigger.shop matches 209017 if score @s switch.race.kart.purple_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 16
execute if score @s switch.trigger.shop matches 109017 if score @s switch.race.kart.purple_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109017 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.purple_sheep 0
execute if score @s switch.trigger.shop matches 109017 if score #success switch.data matches 1.. if score @s switch.race.kart matches 16 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9018 unless score @s switch.race.kart.blue_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9018 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.blue_sheep 1
execute if score @s switch.trigger.shop matches 9018 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 17
execute if score @s switch.trigger.shop matches 209018 if score @s switch.race.kart.blue_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 17
execute if score @s switch.trigger.shop matches 109018 if score @s switch.race.kart.blue_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109018 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.blue_sheep 0
execute if score @s switch.trigger.shop matches 109018 if score #success switch.data matches 1.. if score @s switch.race.kart matches 17 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9019 unless score @s switch.race.kart.brown_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9019 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.brown_sheep 1
execute if score @s switch.trigger.shop matches 9019 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 18
execute if score @s switch.trigger.shop matches 209019 if score @s switch.race.kart.brown_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 18
execute if score @s switch.trigger.shop matches 109019 if score @s switch.race.kart.brown_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109019 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.brown_sheep 0
execute if score @s switch.trigger.shop matches 109019 if score #success switch.data matches 1.. if score @s switch.race.kart matches 18 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9020 unless score @s switch.race.kart.green_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9020 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.green_sheep 1
execute if score @s switch.trigger.shop matches 9020 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 19
execute if score @s switch.trigger.shop matches 209020 if score @s switch.race.kart.green_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 19
execute if score @s switch.trigger.shop matches 109020 if score @s switch.race.kart.green_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109020 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.green_sheep 0
execute if score @s switch.trigger.shop matches 109020 if score #success switch.data matches 1.. if score @s switch.race.kart matches 19 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9021 unless score @s switch.race.kart.red_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9021 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.red_sheep 1
execute if score @s switch.trigger.shop matches 9021 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 20
execute if score @s switch.trigger.shop matches 209021 if score @s switch.race.kart.red_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 20
execute if score @s switch.trigger.shop matches 109021 if score @s switch.race.kart.red_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109021 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.red_sheep 0
execute if score @s switch.trigger.shop matches 109021 if score #success switch.data matches 1.. if score @s switch.race.kart matches 20 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9022 unless score @s switch.race.kart.black_sheep matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9022 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.black_sheep 1
execute if score @s switch.trigger.shop matches 9022 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 21
execute if score @s switch.trigger.shop matches 209022 if score @s switch.race.kart.black_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 21
execute if score @s switch.trigger.shop matches 109022 if score @s switch.race.kart.black_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109022 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.black_sheep 0
execute if score @s switch.trigger.shop matches 109022 if score #success switch.data matches 1.. if score @s switch.race.kart matches 21 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9023 unless score @s switch.race.kart.white_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9023 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.white_cat 1
execute if score @s switch.trigger.shop matches 9023 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 22
execute if score @s switch.trigger.shop matches 209023 if score @s switch.race.kart.white_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 22
execute if score @s switch.trigger.shop matches 109023 if score @s switch.race.kart.white_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109023 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.white_cat 0
execute if score @s switch.trigger.shop matches 109023 if score #success switch.data matches 1.. if score @s switch.race.kart matches 22 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9024 unless score @s switch.race.kart.black_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9024 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.black_cat 1
execute if score @s switch.trigger.shop matches 9024 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 23
execute if score @s switch.trigger.shop matches 209024 if score @s switch.race.kart.black_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 23
execute if score @s switch.trigger.shop matches 109024 if score @s switch.race.kart.black_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109024 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.black_cat 0
execute if score @s switch.trigger.shop matches 109024 if score #success switch.data matches 1.. if score @s switch.race.kart matches 23 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9025 unless score @s switch.race.kart.red_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9025 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.red_cat 1
execute if score @s switch.trigger.shop matches 9025 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 24
execute if score @s switch.trigger.shop matches 209025 if score @s switch.race.kart.red_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 24
execute if score @s switch.trigger.shop matches 109025 if score @s switch.race.kart.red_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109025 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.red_cat 0
execute if score @s switch.trigger.shop matches 109025 if score #success switch.data matches 1.. if score @s switch.race.kart matches 24 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9026 unless score @s switch.race.kart.siamese_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9026 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.siamese_cat 1
execute if score @s switch.trigger.shop matches 9026 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 25
execute if score @s switch.trigger.shop matches 209026 if score @s switch.race.kart.siamese_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 25
execute if score @s switch.trigger.shop matches 109026 if score @s switch.race.kart.siamese_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109026 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.siamese_cat 0
execute if score @s switch.trigger.shop matches 109026 if score #success switch.data matches 1.. if score @s switch.race.kart matches 25 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9027 unless score @s switch.race.kart.british_shorthair_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9027 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.british_shorthair_cat 1
execute if score @s switch.trigger.shop matches 9027 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 26
execute if score @s switch.trigger.shop matches 209027 if score @s switch.race.kart.british_shorthair_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 26
execute if score @s switch.trigger.shop matches 109027 if score @s switch.race.kart.british_shorthair_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109027 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.british_shorthair_cat 0
execute if score @s switch.trigger.shop matches 109027 if score #success switch.data matches 1.. if score @s switch.race.kart matches 26 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9028 unless score @s switch.race.kart.calico_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9028 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.calico_cat 1
execute if score @s switch.trigger.shop matches 9028 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 27
execute if score @s switch.trigger.shop matches 209028 if score @s switch.race.kart.calico_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 27
execute if score @s switch.trigger.shop matches 109028 if score @s switch.race.kart.calico_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109028 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.calico_cat 0
execute if score @s switch.trigger.shop matches 109028 if score #success switch.data matches 1.. if score @s switch.race.kart matches 27 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9029 unless score @s switch.race.kart.persian_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9029 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.persian_cat 1
execute if score @s switch.trigger.shop matches 9029 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 28
execute if score @s switch.trigger.shop matches 209029 if score @s switch.race.kart.persian_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 28
execute if score @s switch.trigger.shop matches 109029 if score @s switch.race.kart.persian_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109029 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.persian_cat 0
execute if score @s switch.trigger.shop matches 109029 if score #success switch.data matches 1.. if score @s switch.race.kart matches 28 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9030 unless score @s switch.race.kart.ragdoll_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9030 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.ragdoll_cat 1
execute if score @s switch.trigger.shop matches 9030 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 29
execute if score @s switch.trigger.shop matches 209030 if score @s switch.race.kart.ragdoll_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 29
execute if score @s switch.trigger.shop matches 109030 if score @s switch.race.kart.ragdoll_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109030 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.ragdoll_cat 0
execute if score @s switch.trigger.shop matches 109030 if score #success switch.data matches 1.. if score @s switch.race.kart matches 29 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9031 unless score @s switch.race.kart.tabby_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9031 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.tabby_cat 1
execute if score @s switch.trigger.shop matches 9031 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 30
execute if score @s switch.trigger.shop matches 209031 if score @s switch.race.kart.tabby_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 30
execute if score @s switch.trigger.shop matches 109031 if score @s switch.race.kart.tabby_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109031 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.tabby_cat 0
execute if score @s switch.trigger.shop matches 109031 if score #success switch.data matches 1.. if score @s switch.race.kart matches 30 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9032 unless score @s switch.race.kart.all_black_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9032 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.all_black_cat 1
execute if score @s switch.trigger.shop matches 9032 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 31
execute if score @s switch.trigger.shop matches 209032 if score @s switch.race.kart.all_black_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 31
execute if score @s switch.trigger.shop matches 109032 if score @s switch.race.kart.all_black_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109032 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.all_black_cat 0
execute if score @s switch.trigger.shop matches 109032 if score #success switch.data matches 1.. if score @s switch.race.kart matches 31 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9033 unless score @s switch.race.kart.jellie_cat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9033 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.jellie_cat 1
execute if score @s switch.trigger.shop matches 9033 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 32
execute if score @s switch.trigger.shop matches 209033 if score @s switch.race.kart.jellie_cat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 32
execute if score @s switch.trigger.shop matches 109033 if score @s switch.race.kart.jellie_cat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109033 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.jellie_cat 0
execute if score @s switch.trigger.shop matches 109033 if score #success switch.data matches 1.. if score @s switch.race.kart matches 32 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9034 unless score @s switch.race.kart.goat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9034 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.goat 1
execute if score @s switch.trigger.shop matches 9034 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 33
execute if score @s switch.trigger.shop matches 209034 if score @s switch.race.kart.goat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 33
execute if score @s switch.trigger.shop matches 109034 if score @s switch.race.kart.goat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109034 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.goat 0
execute if score @s switch.trigger.shop matches 109034 if score #success switch.data matches 1.. if score @s switch.race.kart matches 33 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9035 unless score @s switch.race.kart.left_horned_goat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9035 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.left_horned_goat 1
execute if score @s switch.trigger.shop matches 9035 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 34
execute if score @s switch.trigger.shop matches 209035 if score @s switch.race.kart.left_horned_goat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 34
execute if score @s switch.trigger.shop matches 109035 if score @s switch.race.kart.left_horned_goat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109035 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.left_horned_goat 0
execute if score @s switch.trigger.shop matches 109035 if score #success switch.data matches 1.. if score @s switch.race.kart matches 34 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9036 unless score @s switch.race.kart.right_horned_goat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9036 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.right_horned_goat 1
execute if score @s switch.trigger.shop matches 9036 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 35
execute if score @s switch.trigger.shop matches 209036 if score @s switch.race.kart.right_horned_goat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 35
execute if score @s switch.trigger.shop matches 109036 if score @s switch.race.kart.right_horned_goat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109036 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.right_horned_goat 0
execute if score @s switch.trigger.shop matches 109036 if score #success switch.data matches 1.. if score @s switch.race.kart matches 35 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9037 unless score @s switch.race.kart.hornless_goat matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9037 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.hornless_goat 1
execute if score @s switch.trigger.shop matches 9037 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 36
execute if score @s switch.trigger.shop matches 209037 if score @s switch.race.kart.hornless_goat matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 36
execute if score @s switch.trigger.shop matches 109037 if score @s switch.race.kart.hornless_goat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109037 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.hornless_goat 0
execute if score @s switch.trigger.shop matches 109037 if score #success switch.data matches 1.. if score @s switch.race.kart matches 36 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9038 unless score @s switch.race.kart.wolf matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9038 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.wolf 1
execute if score @s switch.trigger.shop matches 9038 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 37
execute if score @s switch.trigger.shop matches 209038 if score @s switch.race.kart.wolf matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 37
execute if score @s switch.trigger.shop matches 109038 if score @s switch.race.kart.wolf matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109038 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.wolf 0
execute if score @s switch.trigger.shop matches 109038 if score #success switch.data matches 1.. if score @s switch.race.kart matches 37 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9039 unless score @s switch.race.kart.ocelot matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9039 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.ocelot 1
execute if score @s switch.trigger.shop matches 9039 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 38
execute if score @s switch.trigger.shop matches 209039 if score @s switch.race.kart.ocelot matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 38
execute if score @s switch.trigger.shop matches 109039 if score @s switch.race.kart.ocelot matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109039 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.ocelot 0
execute if score @s switch.trigger.shop matches 109039 if score #success switch.data matches 1.. if score @s switch.race.kart matches 38 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9040 unless score @s switch.race.kart.fox matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9040 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.fox 1
execute if score @s switch.trigger.shop matches 9040 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 39
execute if score @s switch.trigger.shop matches 209040 if score @s switch.race.kart.fox matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 39
execute if score @s switch.trigger.shop matches 109040 if score @s switch.race.kart.fox matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109040 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.fox 0
execute if score @s switch.trigger.shop matches 109040 if score #success switch.data matches 1.. if score @s switch.race.kart matches 39 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9041 unless score @s switch.race.kart.snow_fox matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9041 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.snow_fox 1
execute if score @s switch.trigger.shop matches 9041 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 40
execute if score @s switch.trigger.shop matches 209041 if score @s switch.race.kart.snow_fox matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 40
execute if score @s switch.trigger.shop matches 109041 if score @s switch.race.kart.snow_fox matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109041 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.snow_fox 0
execute if score @s switch.trigger.shop matches 109041 if score #success switch.data matches 1.. if score @s switch.race.kart matches 40 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9042 unless score @s switch.race.kart.red_mooshroom matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9042 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.red_mooshroom 1
execute if score @s switch.trigger.shop matches 9042 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 41
execute if score @s switch.trigger.shop matches 209042 if score @s switch.race.kart.red_mooshroom matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 41
execute if score @s switch.trigger.shop matches 109042 if score @s switch.race.kart.red_mooshroom matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109042 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.red_mooshroom 0
execute if score @s switch.trigger.shop matches 109042 if score #success switch.data matches 1.. if score @s switch.race.kart matches 41 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9043 unless score @s switch.race.kart.brown_mooshroom matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9043 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.brown_mooshroom 1
execute if score @s switch.trigger.shop matches 9043 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 42
execute if score @s switch.trigger.shop matches 209043 if score @s switch.race.kart.brown_mooshroom matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 42
execute if score @s switch.trigger.shop matches 109043 if score @s switch.race.kart.brown_mooshroom matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109043 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.brown_mooshroom 0
execute if score @s switch.trigger.shop matches 109043 if score #success switch.data matches 1.. if score @s switch.race.kart matches 42 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9044 unless score @s switch.race.kart.panda matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9044 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.panda 1
execute if score @s switch.trigger.shop matches 9044 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 43
execute if score @s switch.trigger.shop matches 209044 if score @s switch.race.kart.panda matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 43
execute if score @s switch.trigger.shop matches 109044 if score @s switch.race.kart.panda matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109044 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.panda 0
execute if score @s switch.trigger.shop matches 109044 if score #success switch.data matches 1.. if score @s switch.race.kart matches 43 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9045 unless score @s switch.race.kart.armadillo matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9045 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.armadillo 1
execute if score @s switch.trigger.shop matches 9045 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 44
execute if score @s switch.trigger.shop matches 209045 if score @s switch.race.kart.armadillo matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 44
execute if score @s switch.trigger.shop matches 109045 if score @s switch.race.kart.armadillo matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109045 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.armadillo 0
execute if score @s switch.trigger.shop matches 109045 if score #success switch.data matches 1.. if score @s switch.race.kart matches 44 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9046 unless score @s switch.race.kart.jeb_sheep matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 9046 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.jeb_sheep 1
execute if score @s switch.trigger.shop matches 9046 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 45
execute if score @s switch.trigger.shop matches 209046 if score @s switch.race.kart.jeb_sheep matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 45
execute if score @s switch.trigger.shop matches 109046 if score @s switch.race.kart.jeb_sheep matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 109046 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.jeb_sheep 0
execute if score @s switch.trigger.shop matches 109046 if score #success switch.data matches 1.. if score @s switch.race.kart matches 45 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9047 unless score @s switch.race.kart.sniffer matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 9047 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.sniffer 1
execute if score @s switch.trigger.shop matches 9047 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 46
execute if score @s switch.trigger.shop matches 209047 if score @s switch.race.kart.sniffer matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 46
execute if score @s switch.trigger.shop matches 109047 if score @s switch.race.kart.sniffer matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 109047 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.sniffer 0
execute if score @s switch.trigger.shop matches 109047 if score #success switch.data matches 1.. if score @s switch.race.kart matches 46 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9048 unless score @s switch.race.kart.baby_sniffer matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 9048 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.baby_sniffer 1
execute if score @s switch.trigger.shop matches 9048 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 47
execute if score @s switch.trigger.shop matches 209048 if score @s switch.race.kart.baby_sniffer matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 47
execute if score @s switch.trigger.shop matches 109048 if score @s switch.race.kart.baby_sniffer matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 109048 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.baby_sniffer 0
execute if score @s switch.trigger.shop matches 109048 if score #success switch.data matches 1.. if score @s switch.race.kart matches 47 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9049 unless score @s switch.race.kart.strider matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 9049 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.strider 1
execute if score @s switch.trigger.shop matches 9049 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 48
execute if score @s switch.trigger.shop matches 209049 if score @s switch.race.kart.strider matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 48
execute if score @s switch.trigger.shop matches 109049 if score @s switch.race.kart.strider matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 109049 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.strider 0
execute if score @s switch.trigger.shop matches 109049 if score #success switch.data matches 1.. if score @s switch.race.kart matches 48 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9050 unless score @s switch.race.kart.turtle matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 9050 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.turtle 1
execute if score @s switch.trigger.shop matches 9050 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart 49
execute if score @s switch.trigger.shop matches 209050 if score @s switch.race.kart.turtle matches 1 store success score #success switch.data run scoreboard players set @s switch.race.kart 49
execute if score @s switch.trigger.shop matches 109050 if score @s switch.race.kart.turtle matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 109050 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.kart.turtle 0
execute if score @s switch.trigger.shop matches 109050 if score #success switch.data matches 1.. if score @s switch.race.kart matches 49 run scoreboard players set @s switch.race.kart 0

execute if score @s switch.trigger.shop matches 9001..9050 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 9001..9050 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s
execute if score @s switch.trigger.shop matches 209001..209050 if score #success switch.data matches 1.. run playsound item.armor.equip_generic ambient @s
execute if score @s switch.trigger.shop matches 109001..109050 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s

# Boat
execute if score @s switch.trigger.shop matches 209051 store success score #success switch.data run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9052 unless score @s switch.race.boat.oak matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9052 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.oak 1
execute if score @s switch.trigger.shop matches 9052 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat 1
execute if score @s switch.trigger.shop matches 209052 if score @s switch.race.boat.oak matches 1 store success score #success switch.data run scoreboard players set @s switch.race.boat 1
execute if score @s switch.trigger.shop matches 109052 if score @s switch.race.boat.oak matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109052 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.oak 0
execute if score @s switch.trigger.shop matches 109052 if score #success switch.data matches 1.. if score @s switch.race.boat matches 1 run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9053 unless score @s switch.race.boat.spruce matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9053 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.spruce 1
execute if score @s switch.trigger.shop matches 9053 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat 2
execute if score @s switch.trigger.shop matches 209053 if score @s switch.race.boat.spruce matches 1 store success score #success switch.data run scoreboard players set @s switch.race.boat 2
execute if score @s switch.trigger.shop matches 109053 if score @s switch.race.boat.spruce matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109053 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.spruce 0
execute if score @s switch.trigger.shop matches 109053 if score #success switch.data matches 1.. if score @s switch.race.boat matches 2 run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9054 unless score @s switch.race.boat.birch matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9054 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.birch 1
execute if score @s switch.trigger.shop matches 9054 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat 3
execute if score @s switch.trigger.shop matches 209054 if score @s switch.race.boat.birch matches 1 store success score #success switch.data run scoreboard players set @s switch.race.boat 3
execute if score @s switch.trigger.shop matches 109054 if score @s switch.race.boat.birch matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109054 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.birch 0
execute if score @s switch.trigger.shop matches 109054 if score #success switch.data matches 1.. if score @s switch.race.boat matches 3 run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9055 unless score @s switch.race.boat.jungle matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9055 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.jungle 1
execute if score @s switch.trigger.shop matches 9055 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat 4
execute if score @s switch.trigger.shop matches 209055 if score @s switch.race.boat.jungle matches 1 store success score #success switch.data run scoreboard players set @s switch.race.boat 4
execute if score @s switch.trigger.shop matches 109055 if score @s switch.race.boat.jungle matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109055 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.jungle 0
execute if score @s switch.trigger.shop matches 109055 if score #success switch.data matches 1.. if score @s switch.race.boat matches 4 run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9056 unless score @s switch.race.boat.acacia matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9056 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.acacia 1
execute if score @s switch.trigger.shop matches 9056 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat 5
execute if score @s switch.trigger.shop matches 209056 if score @s switch.race.boat.acacia matches 1 store success score #success switch.data run scoreboard players set @s switch.race.boat 5
execute if score @s switch.trigger.shop matches 109056 if score @s switch.race.boat.acacia matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109056 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.acacia 0
execute if score @s switch.trigger.shop matches 109056 if score #success switch.data matches 1.. if score @s switch.race.boat matches 5 run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9057 unless score @s switch.race.boat.dark_oak matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 9057 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.dark_oak 1
execute if score @s switch.trigger.shop matches 9057 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat 6
execute if score @s switch.trigger.shop matches 209057 if score @s switch.race.boat.dark_oak matches 1 store success score #success switch.data run scoreboard players set @s switch.race.boat 6
execute if score @s switch.trigger.shop matches 109057 if score @s switch.race.boat.dark_oak matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 109057 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.dark_oak 0
execute if score @s switch.trigger.shop matches 109057 if score #success switch.data matches 1.. if score @s switch.race.boat matches 6 run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9058 unless score @s switch.race.boat.mangrove matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9058 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.mangrove 1
execute if score @s switch.trigger.shop matches 9058 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat 7
execute if score @s switch.trigger.shop matches 209058 if score @s switch.race.boat.mangrove matches 1 store success score #success switch.data run scoreboard players set @s switch.race.boat 7
execute if score @s switch.trigger.shop matches 109058 if score @s switch.race.boat.mangrove matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109058 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.mangrove 0
execute if score @s switch.trigger.shop matches 109058 if score #success switch.data matches 1.. if score @s switch.race.boat matches 7 run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9059 unless score @s switch.race.boat.cherry matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 9059 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.cherry 1
execute if score @s switch.trigger.shop matches 9059 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat 8
execute if score @s switch.trigger.shop matches 209059 if score @s switch.race.boat.cherry matches 1 store success score #success switch.data run scoreboard players set @s switch.race.boat 8
execute if score @s switch.trigger.shop matches 109059 if score @s switch.race.boat.cherry matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 109059 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.cherry 0
execute if score @s switch.trigger.shop matches 109059 if score #success switch.data matches 1.. if score @s switch.race.boat matches 8 run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9060 unless score @s switch.race.boat.pale_oak matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 9060 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.pale_oak 1
execute if score @s switch.trigger.shop matches 9060 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat 9
execute if score @s switch.trigger.shop matches 209060 if score @s switch.race.boat.pale_oak matches 1 store success score #success switch.data run scoreboard players set @s switch.race.boat 9
execute if score @s switch.trigger.shop matches 109060 if score @s switch.race.boat.pale_oak matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 109060 if score #success switch.data matches 1.. run scoreboard players set @s switch.race.boat.pale_oak 0
execute if score @s switch.trigger.shop matches 109060 if score #success switch.data matches 1.. if score @s switch.race.boat matches 9 run scoreboard players set @s switch.race.boat 0

execute if score @s switch.trigger.shop matches 9051..9060 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 9051..9060 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s
execute if score @s switch.trigger.shop matches 209051..209060 if score #success switch.data matches 1.. run playsound item.armor.equip_generic ambient @s
execute if score @s switch.trigger.shop matches 109051..109060 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s

# Messages
execute if score @s switch.trigger.shop matches 9000 run playsound block.note_block.bell ambient @s
function switch:shop/translations/race

