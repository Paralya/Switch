
#> switch:shop/infected
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#

# Sword
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 4 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 5 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 6 if score @s switch.money matches 350.. store success score #success switch.data run function switch:engine/spend_money {amount:350}
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 7 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 8 if score @s switch.money matches 450.. store success score #success switch.data run function switch:engine/spend_money {amount:450}
execute if score @s switch.trigger.shop matches 2001 if score @s switch.infected.sword matches 9 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}

execute if score @s switch.trigger.shop matches 2001 if score #success switch.data matches 1.. run scoreboard players add @s switch.infected.sword 1
execute if score @s switch.trigger.shop matches 2001 if score #success switch.data matches 1.. run function switch:sounds/shop/buy
execute if score @s switch.trigger.shop matches 2001 if score #success switch.data matches 0 run function switch:sounds/shop/refused
execute if score @s switch.trigger.shop matches 2001 if score #success switch.data matches 1.. if entity @s[team=switch.temp.human] run function switch:modes/infected/death/human_give

# Selling Sword
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 5 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 6 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 7 store success score #success switch.data run function switch:engine/refund_money {amount:280}
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 8 store success score #success switch.data run function switch:engine/refund_money {amount:320}
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 9 store success score #success switch.data run function switch:engine/refund_money {amount:360}
execute if score @s switch.trigger.shop matches 102001 if score @s switch.infected.sword matches 10.. store success score #success switch.data run function switch:engine/refund_money {amount:400}

execute if score @s switch.trigger.shop matches 102001 if score #success switch.data matches 1.. run scoreboard players remove @s switch.infected.sword 1
execute if score @s switch.trigger.shop matches 102001 if score #success switch.data matches 1.. run function switch:sounds/shop/sell
execute if score @s switch.trigger.shop matches 102001 if score #success switch.data matches 1.. if entity @s[team=switch.temp.human] run function switch:modes/infected/death/human_give

# Armor
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 4 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 5 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 6 if score @s switch.money matches 350.. store success score #success switch.data run function switch:engine/spend_money {amount:350}
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 7 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 8 if score @s switch.money matches 450.. store success score #success switch.data run function switch:engine/spend_money {amount:450}
execute if score @s switch.trigger.shop matches 2002 if score @s switch.infected.armor matches 9 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}

execute if score @s switch.trigger.shop matches 2002 if score #success switch.data matches 1.. run scoreboard players add @s switch.infected.armor 1
execute if score @s switch.trigger.shop matches 2002 if score #success switch.data matches 1.. run function switch:sounds/shop/buy
execute if score @s switch.trigger.shop matches 2002 if score #success switch.data matches 0 run function switch:sounds/shop/refused
execute if score @s switch.trigger.shop matches 2002 if score #success switch.data matches 1.. if entity @s[team=switch.temp.human] run function switch:modes/infected/death/human_give

# Selling Armor
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 5 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 6 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 7 store success score #success switch.data run function switch:engine/refund_money {amount:280}
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 8 store success score #success switch.data run function switch:engine/refund_money {amount:320}
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 9 store success score #success switch.data run function switch:engine/refund_money {amount:360}
execute if score @s switch.trigger.shop matches 102002 if score @s switch.infected.armor matches 10.. store success score #success switch.data run function switch:engine/refund_money {amount:400}

execute if score @s switch.trigger.shop matches 102002 if score #success switch.data matches 1.. run scoreboard players remove @s switch.infected.armor 1
execute if score @s switch.trigger.shop matches 102002 if score #success switch.data matches 1.. run function switch:sounds/shop/sell
execute if score @s switch.trigger.shop matches 102002 if score #success switch.data matches 1.. if entity @s[team=switch.temp.human] run function switch:modes/infected/death/human_give

# Zombie speed
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 4 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 5 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 6 if score @s switch.money matches 350.. store success score #success switch.data run function switch:engine/spend_money {amount:350}
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 7 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 8 if score @s switch.money matches 450.. store success score #success switch.data run function switch:engine/spend_money {amount:450}
execute if score @s switch.trigger.shop matches 2003 if score @s switch.infected.zombie_speed matches 9 if score @s switch.money matches 500.. store success score #success switch.data run function switch:engine/spend_money {amount:500}

execute if score @s switch.trigger.shop matches 2003 if score #success switch.data matches 1.. run scoreboard players add @s switch.infected.zombie_speed 1
execute if score @s switch.trigger.shop matches 2003 if score #success switch.data matches 1.. run function switch:sounds/shop/buy
execute if score @s switch.trigger.shop matches 2003 if score #success switch.data matches 0 run function switch:sounds/shop/refused
execute if score @s switch.trigger.shop matches 2003 if score #success switch.data matches 1.. if entity @s[team=switch.temp.zombie] run function switch:modes/infected/death/zombie_upgrades

# Selling Zombie speed
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 5 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 6 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 7 store success score #success switch.data run function switch:engine/refund_money {amount:280}
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 8 store success score #success switch.data run function switch:engine/refund_money {amount:320}
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 9 store success score #success switch.data run function switch:engine/refund_money {amount:360}
execute if score @s switch.trigger.shop matches 102003 if score @s switch.infected.zombie_speed matches 10.. store success score #success switch.data run function switch:engine/refund_money {amount:400}

execute if score @s switch.trigger.shop matches 102003 if score #success switch.data matches 1.. run scoreboard players remove @s switch.infected.zombie_speed 1
execute if score @s switch.trigger.shop matches 102003 if score #success switch.data matches 1.. run function switch:sounds/shop/sell
execute if score @s switch.trigger.shop matches 102003 if score #success switch.data matches 1.. if entity @s[team=switch.temp.zombie] run function switch:modes/infected/death/zombie_upgrades

# Zombie strength
execute if score @s switch.trigger.shop matches 2004 if score @s switch.infected.zombie_strength matches 0 if score @s switch.money matches 50.. store success score #success switch.data run function switch:engine/spend_money {amount:50}
execute if score @s switch.trigger.shop matches 2004 if score @s switch.infected.zombie_strength matches 1 if score @s switch.money matches 100.. store success score #success switch.data run function switch:engine/spend_money {amount:100}
execute if score @s switch.trigger.shop matches 2004 if score @s switch.infected.zombie_strength matches 2 if score @s switch.money matches 150.. store success score #success switch.data run function switch:engine/spend_money {amount:150}
execute if score @s switch.trigger.shop matches 2004 if score @s switch.infected.zombie_strength matches 3 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}
execute if score @s switch.trigger.shop matches 2004 if score @s switch.infected.zombie_strength matches 4 if score @s switch.money matches 250.. store success score #success switch.data run function switch:engine/spend_money {amount:250}
execute if score @s switch.trigger.shop matches 2004 if score @s switch.infected.zombie_strength matches 5 if score @s switch.money matches 300.. store success score #success switch.data run function switch:engine/spend_money {amount:300}
execute if score @s switch.trigger.shop matches 2004 if score @s switch.infected.zombie_strength matches 6 if score @s switch.money matches 350.. store success score #success switch.data run function switch:engine/spend_money {amount:350}
execute if score @s switch.trigger.shop matches 2004 if score @s switch.infected.zombie_strength matches 7 if score @s switch.money matches 400.. store success score #success switch.data run function switch:engine/spend_money {amount:400}

execute if score @s switch.trigger.shop matches 2004 if score #success switch.data matches 1.. run scoreboard players add @s switch.infected.zombie_strength 1
execute if score @s switch.trigger.shop matches 2004 if score #success switch.data matches 1.. run function switch:sounds/shop/buy
execute if score @s switch.trigger.shop matches 2004 if score #success switch.data matches 0 run function switch:sounds/shop/refused


# Selling Zombie strength
execute if score @s switch.trigger.shop matches 102004 if score @s switch.infected.zombie_strength matches 1 store success score #success switch.data run function switch:engine/refund_money {amount:40}
execute if score @s switch.trigger.shop matches 102004 if score @s switch.infected.zombie_strength matches 2 store success score #success switch.data run function switch:engine/refund_money {amount:80}
execute if score @s switch.trigger.shop matches 102004 if score @s switch.infected.zombie_strength matches 3 store success score #success switch.data run function switch:engine/refund_money {amount:120}
execute if score @s switch.trigger.shop matches 102004 if score @s switch.infected.zombie_strength matches 4 store success score #success switch.data run function switch:engine/refund_money {amount:160}
execute if score @s switch.trigger.shop matches 102004 if score @s switch.infected.zombie_strength matches 5 store success score #success switch.data run function switch:engine/refund_money {amount:200}
execute if score @s switch.trigger.shop matches 102004 if score @s switch.infected.zombie_strength matches 6 store success score #success switch.data run function switch:engine/refund_money {amount:240}
execute if score @s switch.trigger.shop matches 102004 if score @s switch.infected.zombie_strength matches 7 store success score #success switch.data run function switch:engine/refund_money {amount:280}
execute if score @s switch.trigger.shop matches 102004 if score @s switch.infected.zombie_strength matches 8.. store success score #success switch.data run function switch:engine/refund_money {amount:320}

execute if score @s switch.trigger.shop matches 102004 if score #success switch.data matches 1.. run scoreboard players remove @s switch.infected.zombie_strength 1
execute if score @s switch.trigger.shop matches 102004 if score #success switch.data matches 1.. run function switch:sounds/shop/sell


# Zombie jump height
execute if score @s switch.trigger.shop matches 2005 if score @s switch.infected.zombie_jump matches 0 if score @s switch.money matches 200.. store success score #success switch.data run function switch:engine/spend_money {amount:200}

execute if score @s switch.trigger.shop matches 2005 if score #success switch.data matches 1.. run scoreboard players add @s switch.infected.zombie_jump 1
execute if score @s switch.trigger.shop matches 2005 if score #success switch.data matches 1.. run function switch:sounds/shop/buy
execute if score @s switch.trigger.shop matches 2005 if score #success switch.data matches 0 run function switch:sounds/shop/refused
execute if score @s switch.trigger.shop matches 2005 if score #success switch.data matches 1.. if entity @s[team=switch.temp.zombie] run function switch:modes/infected/death/zombie_upgrades

# Selling Zombie jump height
execute if score @s switch.trigger.shop matches 102005 if score @s switch.infected.zombie_jump matches 1.. store success score #success switch.data run function switch:engine/refund_money {amount:160}

execute if score @s switch.trigger.shop matches 102005 if score #success switch.data matches 1.. run scoreboard players remove @s switch.infected.zombie_jump 1
execute if score @s switch.trigger.shop matches 102005 if score #success switch.data matches 1.. run function switch:sounds/shop/sell
execute if score @s switch.trigger.shop matches 102005 if score #success switch.data matches 1.. if entity @s[team=switch.temp.zombie] run function switch:modes/infected/death/zombie_upgrades

# Messages
execute if score @s switch.trigger.shop matches 2000 run function switch:sounds/shop/page
function switch:shop/translations/infected

