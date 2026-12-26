
#> switch:player/easter_egg
#
# @within	string in switch:player/easter_egg_give {tag:\"switch.easter_egg.cc_001001\"}
#			string in switch:player/easter_egg_give {tag:\"switch.easter_egg.pi\"}
#			string in switch:player/easter_egg_give {tag:\"switch.easter_egg.ping\"}
#			string in switch:player/easter_egg_give {tag:\"switch.easter_egg.pong\"}
#			string in switch:player/easter_egg_give {tag:\"switch.easter_egg.42\"}
#			string in switch:player/easter_egg_give {tag:\"switch.easter_egg.ayjaraQ\"}
#			string in switch:player/easter_egg_give {tag:\"switch.easter_egg.luxium\"}
#			string in switch:player/easter_egg_give {tag:\"switch.easter_egg.friends_cube\"}
#
# @args		tag (string)
#

$execute store success score #new_egg switch.data run tag @s add $(tag)
execute if score #new_egg switch.data matches 1 run scoreboard players add @s switch.lobby_easter_egg_counter 1

$data modify storage switch:temp easter_egg set value "$(tag)"
execute if data storage switch:temp {easter_egg:"switch.easter_egg.cc_001001"} run tellraw @s {"text":"Coucou, tu veux voir ma 01001100 ?","color":"#FFA600"}
execute if data storage switch:temp {easter_egg:"switch.easter_egg.pi"} run tellraw @s {"text":"3.141592653589793238462643383279...","color":"#FFA600"}
execute if data storage switch:temp {easter_egg:"switch.easter_egg.ping"} run tellraw @s {"text":"Ping","color":"#FFA600"}
execute if data storage switch:temp {easter_egg:"switch.easter_egg.pong"} run tellraw @s {"text":"Pong","color":"#FFA600"}
execute if data storage switch:temp {easter_egg:"switch.easter_egg.42"} run tellraw @s {"text":"42","color":"#FFA600"}
execute if data storage switch:temp {easter_egg:"switch.easter_egg.ayjaraQ"} run tellraw @s {"text":"ayjaraQ","color":"#FFA600"}
execute if data storage switch:temp {easter_egg:"switch.easter_egg.luxium"} run tellraw @s {"text":"Luxium","color":"#FFA600"}
execute if data storage switch:temp {easter_egg:"switch.easter_egg.friends_cube"} run tellraw @s {"text":"Friends Cube","color":"#FFA600"}

function switch:player/translations/easter_egg
execute if score @s switch.lobby_easter_egg_counter matches 8 run advancement grant @s only switch:visible/83

