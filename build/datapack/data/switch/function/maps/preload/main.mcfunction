
#> switch:maps/preload/main
#
# @within	switch:engine/launch_game/transition
#

function switch:maps/preload/release
execute if score #state switch.competitive matches 2 run return 0

data remove storage switch:temp maps_to_choose
execute if data storage switch:main {current_game:"pitch_creep"} run function switch:maps/list_maps {id:"pitch_creep",maps:["pitch_creep_1", "octogone_nether_ice"]}
execute if data storage switch:main {current_game:"laser_game"} run function switch:maps/list_maps {id:"laser_game",maps:["laser_game"]}
execute if data storage switch:main {current_game:"warden_escape"} run function switch:maps/list_maps {id:"warden_escape",maps:["warden_forest", "cathedrale_liege", "new_grounds", "warden_escape_statue"]}
execute if data storage switch:main {current_game:"pitchout"} run function switch:maps/list_maps {id:"pitchout",maps:["pitchout_1", "pitchout_halloween"]}
execute if data storage switch:main {current_game:"creeper_apocalypse"} run function switch:maps/list_maps {id:"creeper_apocalypse",maps:["enchanting_island", "friends_cube_lobby", "zonweeb_main", "jn_countries_castle", "even_old_japan"]}
execute if data storage switch:main {current_game:"traitors_game"} run function switch:maps/list_maps {id:"traitors_game",maps:["traitor_original", "mushroom_plains", "trials_run", "hider_mansion", "bancalvivor_s3", "stardust_pvp_zone", "la_fromagerie"]}
execute if data storage switch:main {current_game:"spectres_game"} run function switch:maps/list_maps {id:"spectres_game",maps:["spectre_original", "mushroom_plains", "sky_island_tower", "floating_island", "jn_sakura_pvpbox", "luxium_spectres_remake", "old_japan", "cluedo_camping", "la_juste_recette", "torg_arena"]}
execute if data storage switch:main {current_game:"rush_the_point"} run function switch:maps/list_maps {id:"rush_the_point",maps:["rush_the_point_1"]}
execute if data storage switch:main {current_game:"spleef"} run function switch:maps/list_maps {id:"spleef",maps:["spleef_1"]}
execute if data storage switch:main {current_game:"de_a_coudre"} run function switch:maps/list_maps {id:"de_a_coudre",maps:["de_a_coudre_1"]}
execute if data storage switch:main {current_game:"feed_fast"} run function switch:maps/list_maps {id:"feed_fast",maps:["mushroom_plains", "friends_pvpbox_ice", "friends_pvpbox_hills", "friends_pvpbox_end", "nature_house"]}
execute if data storage switch:main {current_game:"mlg_a_coudre"} run function switch:maps/list_maps {id:"mlg_a_coudre",maps:["mlg_a_coudre_1"]}
execute if data storage switch:main {current_game:"protect_the_king"} run function switch:maps/list_maps {id:"protect_the_king",maps:["traitor_original", "mushroom_plains", "baby_park", "snow_travel", "cathedrale_liege", "jayl_dark_forest", "operation_pigclaw", "dark_forest_hills", "paralya_lobby_noel", "zonweeb_highschool", "hider_mansion", "nuketown_no_barrier", "lightium_spawn", "paralya_lobby", "stardust_spawn", "stardust_boss_zone", "stardust_boss_zone_nether", "stardust_pvp_zone", "jn_biomes_relief"]}
execute if data storage switch:main {current_game:"castagne"} run function switch:maps/list_maps {id:"castagne",maps:["nuketown_no_barrier", "sky_island_tower", "floating_island", "paralya_lobby", "jn_nature_box", "adraik_big_ball"]}
execute if data storage switch:main {current_game:"layers_2_teams"} run function switch:maps/list_maps {id:"layers_2_teams",maps:["layers_2_teams"]}
execute if data storage switch:main {current_game:"layers_4_teams"} run function switch:maps/list_maps {id:"layers_4_teams",maps:["layers_4_teams"]}
execute if data storage switch:main {current_game:"thunder_spear"} run function switch:maps/list_maps {id:"thunder_spear",maps:["adraik_big_ball", "vilarles_castillo", "zonweeb_highschool", "stardust_pvp_zone", "sudoku_craft"]}
execute if data storage switch:main {current_game:"tnt_run"} run function switch:maps/list_maps {id:"tnt_run",maps:["tnt_run_futuristic", "arti_tnt_run_tower", "elza_dual_biomes"]}
execute if data storage switch:main {current_game:"sheepwars"} run function switch:maps/list_maps {id:"sheepwars",maps:["sheepwars_dirigeables", "survival_boat", "sheepwars_bonbons", "sheepwars_plateforme", "sheepwars_ilots", "sheepwars_colored_sheeps"]}
execute if data storage switch:main {current_game:"block_party"} run function switch:maps/list_maps {id:"block_party",maps:["block_party"]}
execute if data storage switch:main {current_game:"moutron"} run function switch:maps/list_maps {id:"moutron",maps:["whity_lab", "the_four_elements", "arti_ancient_city"]}
execute if data storage switch:main {current_game:"snowball_painter"} run function switch:maps/list_maps {id:"snowball_painter",maps:["snowball_painter"]}
execute if data storage switch:main {current_game:"gay_shooter"} run function switch:maps/list_maps {id:"gay_shooter",maps:["gay_shooter"]}
execute if data storage switch:main {current_game:"build_battle"} run function switch:maps/list_maps {id:"build_battle",maps:["build_battle"]}
execute if data storage switch:main {current_game:"beat_the_kings"} run function switch:maps/list_maps {id:"beat_the_kings",maps:["traitor_original", "mushroom_plains", "dark_forest_hills", "zonweeb_highschool", "hider_mansion", "nuketown_no_barrier"]}
execute if data storage switch:main {current_game:"coin_chaser"} run function switch:maps/list_maps {id:"coin_chaser",maps:["paralya_lobby", "smithed_summit_2024"]}
execute if data storage switch:main {current_game:"murder_mystery"} run function switch:maps/list_maps {id:"murder_mystery",maps:["ghost_town", "remelta_cluedo", "jn_murder_mystery", "charly_murder_2018", "cluedo_casino", "cluedo_camping"]}
execute if data storage switch:main {current_game:"panic_chase"} run function switch:maps/list_maps {id:"panic_chase",maps:["arti_box", "nether_storm", "yeti_in_panic"]}
execute if data storage switch:main {current_game:"simultaneous_jump"} run function switch:maps/list_maps {id:"simultaneous_jump",maps:["de_a_coudre_1", "mlg_a_coudre_1"]}
execute if data storage switch:main {current_game:"bombardement"} run function switch:maps/list_maps {id:"bombardement",maps:["bombardement"]}
execute if data storage switch:main {current_game:"shoot_da_sheep"} run function switch:maps/list_maps {id:"shoot_da_sheep",maps:["shoot_da_sheep"]}
execute if data storage switch:main {current_game:"minigolf"} run function switch:maps/list_maps {id:"minigolf",maps:["gg_grass_1", "gg_grass_2", "gg_grass_3", "gg_snow_1", "gg_snow_2", "gg_ice_1", "gg_temple", "gg_volcano", "gg_desert_1", "gg_end_1", "gg_chamber"]}
execute if data storage switch:main {current_game:"cigogne"} run function switch:maps/list_maps {id:"cigogne",maps:["cigogne"]}
execute if data storage switch:main {current_game:"infected"} run function switch:maps/list_maps {id:"infected",maps:["area_51", "ancienne_egypte_2013", "old_japan_apocalypse", "lost_graveyard_remastered"]}
execute if data storage switch:main {current_game:"glassrunner"} run function switch:maps/list_maps {id:"glassrunner",maps:["glassrunner"]}
execute if data storage switch:main {current_game:"capture_the_flag"} run function switch:maps/list_maps {id:"capture_the_flag",maps:["operation_pigclaw", "ctf_plains_castles", "ctf_mountains_castles", "ctf_flowers", "ctf_forest_castles"]}
execute if data storage switch:main {current_game:"memory_mine"} run function switch:maps/list_maps {id:"memory_mine",maps:["memory_mine"]}
execute if data storage switch:main {current_game:"fish_fight"} run function switch:maps/list_maps {id:"fish_fight",maps:["luxio_fish_fight"]}
execute if data storage switch:main {current_game:"one_shot"} run function switch:maps/list_maps {id:"one_shot",maps:["friends_pvpbox_hills", "jn_one_in_the_chamber_1", "jn_one_in_the_chamber_2"]}
execute if data storage switch:main {current_game:"pillars_of_fortune"} run function switch:maps/list_maps {id:"pillars_of_fortune",maps:["pillars_of_fortune", "slimy_ground", "eternal_void", "floor_is_lava", "leather_boots", "ocean_waste", "void_desert"]}
execute if data storage switch:main {current_game:"fireblast"} run function switch:maps/list_maps {id:"fireblast",maps:["fireblast_bubulle", "fireblast_cookie", "fireblast_pork"]}
execute if data storage switch:main {current_game:"call_of_duty"} run function switch:maps/list_maps {id:"call_of_duty",maps:["hijacked", "highrise", "raid", "lockdown", "city", "underground", "summit", "bayview", "studio", "takeoff", "cargo", "launch", "village", "plaza", "strikezone"]}
execute unless data storage switch:temp maps_to_choose run return 0
function switch:maps/pick

data modify storage switch:temp preload set value {}
data modify storage switch:temp preload.map set from storage switch:main next_map
function switch:maps/preload/start with storage switch:temp preload

