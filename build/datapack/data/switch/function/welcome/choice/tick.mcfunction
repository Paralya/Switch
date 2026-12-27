
#> switch:welcome/choice/tick
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/player
#

execute if score @s switch.welcome matches ..-41 positioned ~ 97.5 ~ unless entity @s[distance=..0.02] run function switch:welcome/choice/fell
execute if score @s switch.welcome matches -39.. unless score @s switch.welcome matches 0 positioned ~ 97 ~ unless entity @s[distance=..0.02] run ride @s mount @e[type=item_display,tag=switch.welcome.seat,distance=..2,limit=1]
execute if score @s switch.welcome matches -40 positioned ~ 97 ~ run function switch:welcome/choice/ready
execute unless score @s switch.welcome.language matches 10.. run function switch:welcome/choice/hint
execute if score @s switch.welcome matches ..-1 run return 0

execute if score @s switch.welcome matches 0 run function switch:welcome/choice/show
execute if score @s switch.welcome matches 532.. run scoreboard players set @s switch.welcome 308
function switch:welcome/choice/moment
execute if score @s switch.welcome matches 56.. unless score @s switch.welcome.language matches 10.. run function switch:welcome/choice/look

