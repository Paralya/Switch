
#> switch:cosmetics/hats/hidden
#
# @within	switch:cosmetics/hats/second
#

execute if data storage switch:main {current_game:"_coupdetat"} run return 1
execute if data storage switch:main {current_game:"beat_the_kings"} run return 1
execute if data storage switch:main {current_game:"capture_the_flag"} run return 1
execute if data storage switch:main {current_game:"castagne"} run return 1
execute if data storage switch:main {current_game:"laser_game"} run return 1
execute if data storage switch:main {current_game:"layers_2_teams"} run return 1
execute if data storage switch:main {current_game:"layers_4_teams"} run return 1
execute if data storage switch:main {current_game:"pillars_of_fortune"} run return 1
execute if data storage switch:main {current_game:"protect_the_king"} run return 1
execute if data storage switch:main {current_game:"rush_the_flag"} run return 1
execute if data storage switch:main {current_game:"rush_the_point"} run return 1
execute if data storage switch:main {current_game:"traitors_game"} run return 1
execute if data storage switch:main {current_game:"cigogne"} run return 1
execute if data storage switch:main {current_game:"one_shot"} run return 1
execute if data storage switch:main {current_game:"spectres_game"} run return 1
execute if data storage switch:main {current_game:"minigolf"} run return 1
execute if data storage switch:main {current_game:"call_of_duty"} run return 1
return fail

