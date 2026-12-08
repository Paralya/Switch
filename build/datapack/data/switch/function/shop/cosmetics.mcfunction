
#> switch:shop/cosmetics
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#

# Hat
execute if score @s switch.trigger.shop matches 210001 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10002 unless score @s switch.cosmetics.hat.horns matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 10002 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.horns 1
execute if score @s switch.trigger.shop matches 10002 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat 1
execute if score @s switch.trigger.shop matches 210002 if score @s switch.cosmetics.hat.horns matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 1
execute if score @s switch.trigger.shop matches 110002 if score @s switch.cosmetics.hat.horns matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 110002 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.horns 0
execute if score @s switch.trigger.shop matches 110002 if score #success switch.data matches 1.. if score @s switch.cosmetics.hat matches 1 run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10003 unless score @s switch.cosmetics.hat.small_horns matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 10003 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.small_horns 1
execute if score @s switch.trigger.shop matches 10003 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat 2
execute if score @s switch.trigger.shop matches 210003 if score @s switch.cosmetics.hat.small_horns matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 2
execute if score @s switch.trigger.shop matches 110003 if score @s switch.cosmetics.hat.small_horns matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 110003 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.small_horns 0
execute if score @s switch.trigger.shop matches 110003 if score #success switch.data matches 1.. if score @s switch.cosmetics.hat matches 2 run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10004 unless score @s switch.cosmetics.hat.sombrero matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 10004 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.sombrero 1
execute if score @s switch.trigger.shop matches 10004 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat 3
execute if score @s switch.trigger.shop matches 210004 if score @s switch.cosmetics.hat.sombrero matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 3
execute if score @s switch.trigger.shop matches 110004 if score @s switch.cosmetics.hat.sombrero matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 110004 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.sombrero 0
execute if score @s switch.trigger.shop matches 110004 if score #success switch.data matches 1.. if score @s switch.cosmetics.hat matches 3 run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10005 unless score @s switch.cosmetics.hat.toque matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 10005 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.toque 1
execute if score @s switch.trigger.shop matches 10005 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat 4
execute if score @s switch.trigger.shop matches 210005 if score @s switch.cosmetics.hat.toque matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 4
execute if score @s switch.trigger.shop matches 110005 if score @s switch.cosmetics.hat.toque matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 110005 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.toque 0
execute if score @s switch.trigger.shop matches 110005 if score #success switch.data matches 1.. if score @s switch.cosmetics.hat matches 4 run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10006 unless score @s switch.cosmetics.hat.visiere matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 10006 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.visiere 1
execute if score @s switch.trigger.shop matches 10006 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat 5
execute if score @s switch.trigger.shop matches 210006 if score @s switch.cosmetics.hat.visiere matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 5
execute if score @s switch.trigger.shop matches 110006 if score @s switch.cosmetics.hat.visiere matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 110006 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.visiere 0
execute if score @s switch.trigger.shop matches 110006 if score #success switch.data matches 1.. if score @s switch.cosmetics.hat matches 5 run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10007 unless score @s switch.cosmetics.hat.mask_re2 matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 10007 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.mask_re2 1
execute if score @s switch.trigger.shop matches 10007 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat 6
execute if score @s switch.trigger.shop matches 210007 if score @s switch.cosmetics.hat.mask_re2 matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 6
execute if score @s switch.trigger.shop matches 110007 if score @s switch.cosmetics.hat.mask_re2 matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 110007 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.mask_re2 0
execute if score @s switch.trigger.shop matches 110007 if score #success switch.data matches 1.. if score @s switch.cosmetics.hat matches 6 run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10008 unless score @s switch.cosmetics.hat.abyssion_crown matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 10008 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.abyssion_crown 1
execute if score @s switch.trigger.shop matches 10008 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat 7
execute if score @s switch.trigger.shop matches 210008 if score @s switch.cosmetics.hat.abyssion_crown matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 7
execute if score @s switch.trigger.shop matches 110008 if score @s switch.cosmetics.hat.abyssion_crown matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 110008 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.abyssion_crown 0
execute if score @s switch.trigger.shop matches 110008 if score #success switch.data matches 1.. if score @s switch.cosmetics.hat matches 7 run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10009 unless score @s switch.cosmetics.hat.rat matches 1 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 10009 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.rat 1
execute if score @s switch.trigger.shop matches 10009 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat 8
execute if score @s switch.trigger.shop matches 210009 if score @s switch.cosmetics.hat.rat matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 8
execute if score @s switch.trigger.shop matches 110009 if score @s switch.cosmetics.hat.rat matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 110009 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.rat 0
execute if score @s switch.trigger.shop matches 110009 if score #success switch.data matches 1.. if score @s switch.cosmetics.hat matches 8 run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10010 unless score @s switch.cosmetics.hat.rat_chef matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 10010 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.rat_chef 1
execute if score @s switch.trigger.shop matches 10010 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat 9
execute if score @s switch.trigger.shop matches 210010 if score @s switch.cosmetics.hat.rat_chef matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.hat 9
execute if score @s switch.trigger.shop matches 110010 if score @s switch.cosmetics.hat.rat_chef matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 110010 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.hat.rat_chef 0
execute if score @s switch.trigger.shop matches 110010 if score #success switch.data matches 1.. if score @s switch.cosmetics.hat matches 9 run scoreboard players set @s switch.cosmetics.hat 0

execute if score @s switch.trigger.shop matches 10001..10010 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 10001..10010 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s
execute if score @s switch.trigger.shop matches 210001..210010 if score #success switch.data matches 1.. run playsound item.armor.equip_generic ambient @s
execute if score @s switch.trigger.shop matches 110001..110010 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s

# Victory firework colour
execute if score @s switch.trigger.shop matches 210011 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10012 unless score @s switch.cosmetics.victory_color.red matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10012 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.red 1
execute if score @s switch.trigger.shop matches 10012 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 1
execute if score @s switch.trigger.shop matches 210012 if score @s switch.cosmetics.victory_color.red matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 1
execute if score @s switch.trigger.shop matches 110012 if score @s switch.cosmetics.victory_color.red matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110012 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.red 0
execute if score @s switch.trigger.shop matches 110012 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 1 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10013 unless score @s switch.cosmetics.victory_color.orange matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10013 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.orange 1
execute if score @s switch.trigger.shop matches 10013 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 2
execute if score @s switch.trigger.shop matches 210013 if score @s switch.cosmetics.victory_color.orange matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 2
execute if score @s switch.trigger.shop matches 110013 if score @s switch.cosmetics.victory_color.orange matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110013 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.orange 0
execute if score @s switch.trigger.shop matches 110013 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 2 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10014 unless score @s switch.cosmetics.victory_color.yellow matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10014 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.yellow 1
execute if score @s switch.trigger.shop matches 10014 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 3
execute if score @s switch.trigger.shop matches 210014 if score @s switch.cosmetics.victory_color.yellow matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 3
execute if score @s switch.trigger.shop matches 110014 if score @s switch.cosmetics.victory_color.yellow matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110014 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.yellow 0
execute if score @s switch.trigger.shop matches 110014 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 3 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10015 unless score @s switch.cosmetics.victory_color.lime matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10015 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.lime 1
execute if score @s switch.trigger.shop matches 10015 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 4
execute if score @s switch.trigger.shop matches 210015 if score @s switch.cosmetics.victory_color.lime matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 4
execute if score @s switch.trigger.shop matches 110015 if score @s switch.cosmetics.victory_color.lime matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110015 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.lime 0
execute if score @s switch.trigger.shop matches 110015 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 4 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10016 unless score @s switch.cosmetics.victory_color.cyan matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10016 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.cyan 1
execute if score @s switch.trigger.shop matches 10016 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 5
execute if score @s switch.trigger.shop matches 210016 if score @s switch.cosmetics.victory_color.cyan matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 5
execute if score @s switch.trigger.shop matches 110016 if score @s switch.cosmetics.victory_color.cyan matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110016 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.cyan 0
execute if score @s switch.trigger.shop matches 110016 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 5 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10017 unless score @s switch.cosmetics.victory_color.light_blue matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10017 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.light_blue 1
execute if score @s switch.trigger.shop matches 10017 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 6
execute if score @s switch.trigger.shop matches 210017 if score @s switch.cosmetics.victory_color.light_blue matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 6
execute if score @s switch.trigger.shop matches 110017 if score @s switch.cosmetics.victory_color.light_blue matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110017 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.light_blue 0
execute if score @s switch.trigger.shop matches 110017 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 6 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10018 unless score @s switch.cosmetics.victory_color.purple matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10018 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.purple 1
execute if score @s switch.trigger.shop matches 10018 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 7
execute if score @s switch.trigger.shop matches 210018 if score @s switch.cosmetics.victory_color.purple matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 7
execute if score @s switch.trigger.shop matches 110018 if score @s switch.cosmetics.victory_color.purple matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110018 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.purple 0
execute if score @s switch.trigger.shop matches 110018 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 7 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10019 unless score @s switch.cosmetics.victory_color.magenta matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10019 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.magenta 1
execute if score @s switch.trigger.shop matches 10019 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 8
execute if score @s switch.trigger.shop matches 210019 if score @s switch.cosmetics.victory_color.magenta matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 8
execute if score @s switch.trigger.shop matches 110019 if score @s switch.cosmetics.victory_color.magenta matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110019 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.magenta 0
execute if score @s switch.trigger.shop matches 110019 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 8 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10020 unless score @s switch.cosmetics.victory_color.pink matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10020 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.pink 1
execute if score @s switch.trigger.shop matches 10020 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 9
execute if score @s switch.trigger.shop matches 210020 if score @s switch.cosmetics.victory_color.pink matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 9
execute if score @s switch.trigger.shop matches 110020 if score @s switch.cosmetics.victory_color.pink matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110020 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.pink 0
execute if score @s switch.trigger.shop matches 110020 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 9 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10021 unless score @s switch.cosmetics.victory_color.white matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10021 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.white 1
execute if score @s switch.trigger.shop matches 10021 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 10
execute if score @s switch.trigger.shop matches 210021 if score @s switch.cosmetics.victory_color.white matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 10
execute if score @s switch.trigger.shop matches 110021 if score @s switch.cosmetics.victory_color.white matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110021 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.white 0
execute if score @s switch.trigger.shop matches 110021 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 10 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10022 unless score @s switch.cosmetics.victory_color.tricolour matches 1 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 10022 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.tricolour 1
execute if score @s switch.trigger.shop matches 10022 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 11
execute if score @s switch.trigger.shop matches 210022 if score @s switch.cosmetics.victory_color.tricolour matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 11
execute if score @s switch.trigger.shop matches 110022 if score @s switch.cosmetics.victory_color.tricolour matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 110022 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.tricolour 0
execute if score @s switch.trigger.shop matches 110022 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 11 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10023 unless score @s switch.cosmetics.victory_color.rainbow matches 1 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}
execute if score @s switch.trigger.shop matches 10023 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.rainbow 1
execute if score @s switch.trigger.shop matches 10023 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color 12
execute if score @s switch.trigger.shop matches 210023 if score @s switch.cosmetics.victory_color.rainbow matches 1 store success score #success switch.data run scoreboard players set @s switch.cosmetics.victory_color 12
execute if score @s switch.trigger.shop matches 110023 if score @s switch.cosmetics.victory_color.rainbow matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:400}
execute if score @s switch.trigger.shop matches 110023 if score #success switch.data matches 1.. run scoreboard players set @s switch.cosmetics.victory_color.rainbow 0
execute if score @s switch.trigger.shop matches 110023 if score #success switch.data matches 1.. if score @s switch.cosmetics.victory_color matches 12 run scoreboard players set @s switch.cosmetics.victory_color 0

execute if score @s switch.trigger.shop matches 10011..10023 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 10011..10023 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s
execute if score @s switch.trigger.shop matches 210011..210023 if score #success switch.data matches 1.. run playsound item.armor.equip_generic ambient @s
execute if score @s switch.trigger.shop matches 110011..110023 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s

# Victory firework shape
execute if score @s switch.trigger.shop matches 10024 if score @s switch.cosmetics.victory_shape matches 0 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 10024 if score @s switch.cosmetics.victory_shape matches 1 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 10024 if score @s switch.cosmetics.victory_shape matches 2 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 10024 if score @s switch.cosmetics.victory_shape matches 3 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}

execute if score @s switch.trigger.shop matches 10024 if score #success switch.data matches 1.. run scoreboard players add @s switch.cosmetics.victory_shape 1
execute if score @s switch.trigger.shop matches 10024 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s
execute if score @s switch.trigger.shop matches 10024 if score #success switch.data matches 0 run playsound entity.zombie.attack_iron_door ambient @s


# Selling Victory firework shape
execute if score @s switch.trigger.shop matches 110024 if score @s switch.cosmetics.victory_shape matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 110024 if score @s switch.cosmetics.victory_shape matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 110024 if score @s switch.cosmetics.victory_shape matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 110024 if score @s switch.cosmetics.victory_shape matches 4.. store success score #success switch.data run function switch:engine/refund_money {amount:320}

execute if score @s switch.trigger.shop matches 110024 if score #success switch.data matches 1.. run scoreboard players remove @s switch.cosmetics.victory_shape 1
execute if score @s switch.trigger.shop matches 110024 if score #success switch.data matches 1.. run playsound entity.player.levelup ambient @s


# Messages
execute if score @s switch.trigger.shop matches 10000 run playsound block.note_block.bell ambient @s
function switch:shop/translations/cosmetics

