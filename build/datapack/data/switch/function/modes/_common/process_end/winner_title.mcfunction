
#> switch:modes/_common/process_end/winner_title
#
# @executed	as @a[tag=switch.end_winner]
#
# @within	switch:modes/_common/process_end/stage [ as @a[tag=switch.end_winner] ]
#

title @a[tag=!detached] times 10 60 20
title @a[tag=!detached] subtitle ""
execute if data storage switch:main {current_game:"beat_the_kings"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"bombardement"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"castagne"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"cigogne"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"creeper_apocalypse"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"fish_fight"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"infected"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"layers_2_teams"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"layers_4_teams"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"panic_chase"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"pillars_of_fortune"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"pitch_creep"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"protect_the_king"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"pvpswap"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"sheepwars"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"spectres_game"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"sus_ouistiti"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"traitors_game"} run function switch:modes/_common/process_end/winner_health
execute if data storage switch:main {current_game:"warden_escape"} run function switch:modes/_common/process_end/winner_health
title @a[tag=!detached] title {"selector":"@s","color":"#FFE60A","bold":true}

