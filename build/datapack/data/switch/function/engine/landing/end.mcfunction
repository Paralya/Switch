
#> switch:engine/landing/end
#
# @within	switch:engine/landing/second
#

team empty switch.landing
team modify switch.prestige.1 collisionRule always
team modify switch.prestige.2 collisionRule always
team modify switch.prestige.3 collisionRule always
team modify switch.prestige.4 collisionRule always
team modify switch.prestige.5 collisionRule always
team modify switch.prestige.6 collisionRule always
team modify switch.prestige.7 collisionRule always
team modify switch.prestige.8 collisionRule always
team modify switch.prestige.9 collisionRule always
team modify switch.prestige.10 collisionRule always
execute if data storage switch:main {current_game:"beat_the_kings"} run team modify switch.temp.civil collisionRule always
execute if data storage switch:main {current_game:"beat_the_kings"} run team modify switch.temp.king collisionRule always
execute if data storage switch:main {current_game:"capture_the_flag"} run team modify switch.temp.blue collisionRule always
execute if data storage switch:main {current_game:"capture_the_flag"} run team modify switch.temp.red collisionRule always
execute if data storage switch:main {current_game:"glassrunner"} run team modify switch.glassrunner.blue collisionRule always
execute if data storage switch:main {current_game:"glassrunner"} run team modify switch.glassrunner.red collisionRule always
execute if data storage switch:main {current_game:"infected"} run team modify switch.temp.human collisionRule always
execute if data storage switch:main {current_game:"infected"} run team modify switch.temp.zombie collisionRule pushOwnTeam
execute if data storage switch:main {current_game:"laser_game"} run team modify switch.laser_game.blue collisionRule always
execute if data storage switch:main {current_game:"laser_game"} run team modify switch.laser_game.red collisionRule always
execute if data storage switch:main {current_game:"layers_2_teams"} run team modify switch.temp.blue collisionRule always
execute if data storage switch:main {current_game:"layers_2_teams"} run team modify switch.temp.red collisionRule always
execute if data storage switch:main {current_game:"layers_4_teams"} run team modify switch.temp.blue collisionRule always
execute if data storage switch:main {current_game:"layers_4_teams"} run team modify switch.temp.green collisionRule always
execute if data storage switch:main {current_game:"layers_4_teams"} run team modify switch.temp.red collisionRule always
execute if data storage switch:main {current_game:"layers_4_teams"} run team modify switch.temp.yellow collisionRule always
execute if data storage switch:main {current_game:"murder_mystery"} run team modify switch.temp.murder_mystery collisionRule always
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.blue collisionRule always
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.blue_king collisionRule always
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.green collisionRule always
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.green_king collisionRule always
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.red collisionRule always
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.red_king collisionRule always
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.yellow collisionRule always
execute if data storage switch:main {current_game:"protect_the_king"} run team modify switch.temp.yellow_king collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.1 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.10 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.11 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.12 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.13 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.14 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.15 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.16 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.17 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.18 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.19 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.2 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.20 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.21 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.22 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.23 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.24 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.25 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.25+ collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.3 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.4 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.5 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.6 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.7 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.8 collisionRule always
execute if data storage switch:main {current_game:"race"} run team modify switch.temp.9 collisionRule always
execute if data storage switch:main {current_game:"sheepwars"} run team modify switch.temp.blue collisionRule always
execute if data storage switch:main {current_game:"sheepwars"} run team modify switch.temp.red collisionRule always
execute if data storage switch:main {current_game:"spectres_game"} run team modify switch.temp.spectre collisionRule always
execute if data storage switch:main {current_game:"spectres_game"} run team modify switch.temp.spectror collisionRule always
execute if data storage switch:main {current_game:"spectres_game"} run team modify switch.temp.visible collisionRule always
execute if data storage switch:main {current_game:"traitors_game"} run team modify switch.temp.inspector collisionRule always

