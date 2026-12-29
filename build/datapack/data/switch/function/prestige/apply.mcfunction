
#> switch:prestige/apply
#
# @executed	as @a[tag=switch.prestige.hero]
#
# @within	switch:prestige/ceremony/step_487 [ as @a[tag=switch.prestige.hero] ]
#

tag @s remove switch.prestige.pending
scoreboard players set @s switch.money 0
scoreboard players set @s switch.money_rest 0
scoreboard players set @s switch.prestige.spent 0
function switch:shop/reset_shop_scores
scoreboard players add @s switch.prestige 1

execute if entity @s[tag=detached] run function switch:prestige/team/lobby
execute unless entity @s[tag=detached] run function switch:prestige/team/game
function switch:stats/util_update_player

