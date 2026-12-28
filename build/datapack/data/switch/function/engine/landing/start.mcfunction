
#> switch:engine/landing/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:engine/signals/start
#

scoreboard players set #landing switch.data 6
team add switch.landing {"text":"[Landing]"}
team modify switch.landing collisionRule never
team modify switch.landing seeFriendlyInvisibles false
team join switch.landing @a[tag=!detached,team=]
team modify switch.prestige.1 collisionRule never
team modify switch.prestige.2 collisionRule never
team modify switch.prestige.3 collisionRule never
team modify switch.prestige.4 collisionRule never
team modify switch.prestige.5 collisionRule never
team modify switch.prestige.6 collisionRule never
team modify switch.prestige.7 collisionRule never
team modify switch.prestige.8 collisionRule never
team modify switch.prestige.9 collisionRule never
team modify switch.prestige.10 collisionRule never
execute if data storage switch:main {current_game:"beat_the_kings"} run team modify switch.temp.civil collisionRule never
execute if data storage switch:main {current_game:"beat_the_kings"} run team modify switch.temp.king collisionRule never
execute if data storage switch:main {current_game:"capture_the_flag"} run team modify switch.temp.blue collisionRule never
execute if data storage switch:main {current_game:"capture_the_flag"} run team modify switch.temp.red collisionRule never
execute if data storage switch:main {current_game:"glassrunner"} run team modify switch.glassrunner.blue collisionRule never
execute if data storage switch:main {current_game:"glassrunner"} run team modify switch.glassrunner.red collisionRule never
execute if data storage switch:main {current_game:"infected"} run team modify switch.temp.human collisionRule never
execute if data storage switch:main {current_game:"infected"} run team modify switch.temp.zombie collisionRule never
execute if data storage switch:main {current_game:"laser_game"} run team modify switch.laser_game.blue collisionRule never
execute if data storage switch:main {current_game:"laser_game"} run team modify switch.laser_game.red collisionRule never
execute if data storage switch:main {current_game:"layers_2_teams"} run team modify switch.temp.blue collisionRule never
execute if data storage switch:main {current_game:"layers_2_teams"} run team modify switch.temp.red collisionRule never
execute if data storage switch:main {current_game:"layers_4_teams"} run team modify switch.temp.blue collisionRule never
execute if data storage switch:main {current_game:"layers_4_teams"} run team modify switch.temp.green collisionRule never
execute if data storage switch:main {current_game:"layers_4_teams"} run team modify switch.temp.red collisionRule never
execute if data storage switch:main {current_game:"layers_4_teams"} run team modify switch.temp.yellow collisionRule never
execute if data storage switch:main {current_game:"murder_mystery"} run team modify switch.temp.murder_mystery collisionRule never
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.blue collisionRule never
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.blue_king collisionRule never
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.green collisionRule never
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.green_king collisionRule never
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.red collisionRule never
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.red_king collisionRule never
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.yellow collisionRule never
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.yellow_king collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.1 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.10 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.11 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.12 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.13 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.14 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.15 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.16 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.17 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.18 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.19 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.2 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.20 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.21 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.22 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.23 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.24 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.25 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.25+ collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.3 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.4 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.5 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.6 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.7 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.8 collisionRule never
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.9 collisionRule never
execute if data storage switch:main {current_game:"sheepwars"} run team modify switch.temp.blue collisionRule never
execute if data storage switch:main {current_game:"sheepwars"} run team modify switch.temp.red collisionRule never
execute if data storage switch:main {current_game:"spectres_game"} run team modify switch.temp.spectre collisionRule never
execute if data storage switch:main {current_game:"spectres_game"} run team modify switch.temp.spectror collisionRule never
execute if data storage switch:main {current_game:"spectres_game"} run team modify switch.temp.visible collisionRule never
execute if data storage switch:main {current_game:"traitors_game"} run team modify switch.temp.inspector collisionRule never

