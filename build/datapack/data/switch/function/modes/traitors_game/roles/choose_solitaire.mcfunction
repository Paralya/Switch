
#> switch:modes/traitors_game/roles/choose_solitaire
#
# @within	switch:modes/traitors_game/second
#

# Choose a solitaire alive
tag @r[tag=!detached,scores={switch.alive=1..,switch.temp.role=2..4}] add switch.solitaire

# Their linked marker announces their death
scoreboard players operation #player_id switch.id = @p[tag=switch.solitaire] switch.id
execute if entity @p[tag=switch.solitaire] run tag @e[type=marker,predicate=switch:has_same_id] add switch.solitaire

# Tellraw
function switch:modes/traitors_game/translations/roles_choose_solitaire
attribute @p[tag=switch.solitaire] max_health base set 24

