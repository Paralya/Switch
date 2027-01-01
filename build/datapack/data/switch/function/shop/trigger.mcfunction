
#> switch:shop/trigger
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/main
#

# A shop added since the player joined has no scores yet, and its lines test them
function switch:shop/initialize_shop_scores

# Global shop trigger
scoreboard players set #success switch.data 0
scoreboard players operation #money_before switch.data = @s switch.money
execute if score @s switch.trigger.shop matches 1..99 run function switch:shop/global
execute if score @s switch.trigger.shop matches 500..502 run function switch:prestige/menu

# Minigames shops

execute if score @s switch.trigger.shop matches 1000..1999 run function switch:shop/pitchout
execute if score @s switch.trigger.shop matches 101000..101999 run function switch:shop/pitchout
execute if score @s switch.trigger.shop matches 2000..2999 run function switch:shop/infected
execute if score @s switch.trigger.shop matches 102000..102999 run function switch:shop/infected
execute if score @s switch.trigger.shop matches 3000..3999 run function switch:shop/spleef
execute if score @s switch.trigger.shop matches 103000..103999 run function switch:shop/spleef
execute if score @s switch.trigger.shop matches 4000..4999 run function switch:shop/sheepwars
execute if score @s switch.trigger.shop matches 104000..104999 run function switch:shop/sheepwars
execute if score @s switch.trigger.shop matches 5000..5999 run function switch:shop/spectres_game
execute if score @s switch.trigger.shop matches 105000..105999 run function switch:shop/spectres_game
execute if score @s switch.trigger.shop matches 6000..6999 run function switch:shop/de_a_coudre
execute if score @s switch.trigger.shop matches 106000..106999 run function switch:shop/de_a_coudre
execute if score @s switch.trigger.shop matches 206000..206999 run function switch:shop/de_a_coudre
execute if score @s switch.trigger.shop matches 306000..306999 run function switch:shop/de_a_coudre
execute if score @s switch.trigger.shop matches 7000..7999 run function switch:shop/fish_fight
execute if score @s switch.trigger.shop matches 107000..107999 run function switch:shop/fish_fight
execute if score @s switch.trigger.shop matches 8000..8999 run function switch:shop/murder_mystery
execute if score @s switch.trigger.shop matches 108000..108999 run function switch:shop/murder_mystery
execute if score @s switch.trigger.shop matches 208000..208999 run function switch:shop/murder_mystery
execute if score @s switch.trigger.shop matches 308000..308999 run function switch:shop/murder_mystery
execute if score @s switch.trigger.shop matches 9000..9999 run function switch:shop/race
execute if score @s switch.trigger.shop matches 109000..109999 run function switch:shop/race
execute if score @s switch.trigger.shop matches 209000..209999 run function switch:shop/race
execute if score @s switch.trigger.shop matches 309000..309999 run function switch:shop/race
execute if score @s switch.trigger.shop matches 10000..10999 run function switch:shop/cosmetics
execute if score @s switch.trigger.shop matches 110000..110999 run function switch:shop/cosmetics
execute if score @s switch.trigger.shop matches 210000..210999 run function switch:shop/cosmetics
execute if score @s switch.trigger.shop matches 310000..310999 run function switch:shop/cosmetics

# What was bought counts toward the next prestige, and what was sold back is taken off
scoreboard players operation @s switch.prestige.spent += #money_before switch.data
scoreboard players operation @s switch.prestige.spent -= @s switch.money
execute if entity @s[tag=switch.prestige.pending] unless score @s switch.prestige.spent matches 5000.. run function switch:prestige/cancel

# Buying anything ends the shop step of the tutorial, however rich the player is
execute if score @s switch.tutorial matches 4 if score @s switch.money < #money_before switch.data run scoreboard players set @s switch.tutorial 5

# If the player bought something, update the stats
execute if score #success switch.data matches 1.. run function switch:stats/util_update_player
execute if score #success switch.data matches 1.. run function switch:modes/infected/advancements/maxed_upgrades
execute if score #success switch.data matches 1.. run function switch:modes/sheepwars/advancements/maxed_upgrades

# Reset the shop trigger score to 0
scoreboard players set @s switch.trigger.shop 0

