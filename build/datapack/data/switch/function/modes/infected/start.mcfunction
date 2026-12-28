
#> switch:modes/infected/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/infected/calls/start
#

## Placement de la map et des joueurs
time of switch:game set 18000
function switch:maps/choose_map_for {id:"infected", maps:["area_51","ancienne_egypte_2013","old_japan_apocalypse","lost_graveyard_remastered"]}
execute as @a[tag=!detached] run function switch:modes/infected/death/early_respawn

function switch:modes/infected/translations/start
execute as @a[tag=!detached] at @s run playsound entity.player.levelup ambient @s

gamerule minecraft:natural_health_regeneration false
gamerule minecraft:keep_inventory true
gamerule minecraft:show_death_messages false
gamerule minecraft:block_drops false

scoreboard objectives add switch.temp.dont_want_to_be_infected trigger
scoreboard objectives add switch.temp.infection dummy
scoreboard objectives add switch.temp.original_zombie dummy
scoreboard objectives add switch.temp.kills playerKillCount
scoreboard objectives add switch.temp.hits_gotten dummy
scoreboard players set #remaining_time switch.data 453
scoreboard players set #infected_secret switch.data 0
scoreboard players set #infected_seconds switch.data -11
scoreboard players set #infected_ticks switch.data 0
scoreboard players set #process_end switch.data 0
scoreboard objectives setdisplay list switch.health

# Timer depending on players count
execute store result score #count switch.data if entity @a[tag=!detached]
scoreboard players operation #count switch.data *= #15 switch.data
scoreboard players operation #remaining_time switch.data += #count switch.data
execute if score #remaining_time switch.data matches 600.. run scoreboard players set #remaining_time switch.data 600

# Choix des rôles + give d'items
team add switch.temp.human {"text":"[Human]","color":"#FF8FD8"}
team add switch.temp.zombie {"text":"[Zombie]","color":"#1FA83C"}
team modify switch.temp.human color light_purple
team modify switch.temp.zombie color dark_green
team modify switch.temp.human prefix ["",{"text": "聑","font": "switch:renders","color":"#FFFFFF","shadow_color":0}," "]
team modify switch.temp.zombie prefix ["",{"text": "聒","font": "switch:renders","color":"#FFFFFF","shadow_color":0}," "]
team modify switch.temp.human friendlyFire false
team modify switch.temp.zombie friendlyFire false
# Whatever its name says, pushOwnTeam stops teammates from pushing each other
team modify switch.temp.zombie collisionRule pushOwnTeam
team modify switch.temp.human nametagVisibility never
team modify switch.temp.zombie nametagVisibility hideForOtherTeams

# Empty everyone's locator bar: the whole mode is about not knowing where the others are
execute as @a[tag=!detached] run attribute @s waypoint_receive_range base set 0

