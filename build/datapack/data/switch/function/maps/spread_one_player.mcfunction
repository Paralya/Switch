
#> switch:maps/spread_one_player
#
# @executed	as @e[tag=switch.block_party_mob]
#
# @within	switch:modes/block_party/core/pick_random_art [ as @e[tag=switch.block_party_mob] ]
#			switch:modes/coin_chaser/respawn
#			switch:modes/coin_chaser/summon_gold [ as @e[type=item,tag=switch.new_coin] ]
#			switch:modes/creeper_apocalypse/second [ as @e[limit=8] ]
#			switch:modes/creeper_apocalypse/second [ as @e[limit=48] ]
#			switch:modes/creeper_apocalypse/second [ as @e[limit=6] ]
#			switch:modes/creeper_apocalypse/second [ as @e[limit=24] ]
#			switch:modes/fireblast/place_power_up
#			switch:modes/fish_fight/tick [ as @a[scores={switch.alive=1..,switch.temp.cooldown=1..},predicate=switch:touches_water] ]
#			switch:modes/fish_fight/tick [ as @e[type=axolotl,predicate=switch:touches_water] ]
#			switch:modes/fish_fight/teams_tp/only_one_winner [ as @a[tag=!detached] ]
#			switch:modes/fish_fight/teams_tp/tp_give
#			switch:modes/one_shot/respawn/spawn_marker
#			switch:modes/protect_the_king/better_tp [ at @s ]
#			switch:modes/spectres_game/death/revive_visible
#			switch:modes/spectres_game/obsidian_effect [ as @e[type=iron_golem,tag=switch.new] ]
#			switch:modes/spectres_game/task_obsidian [ as @e[type=chicken,tag=switch.new] ]
#			switch:modes/thunder_spear/give_and_teleport
#			switch:modes/traitors_game/death/to_tp
#			switch:modes/traitors_game/summon_lootboxes [ as @e[type=chest_minecart,tag=switch.new] ]
#

# Spread one player on the survival maps
execute if data storage switch:main {map:"switch_space"} run function switch:maps/survival/switch_space/spread_one_player
execute if data storage switch:main {map:"competitive_palace"} run function switch:maps/survival/competitive_palace/spread_one_player
execute if data storage switch:main {map:"laser_game"} run function switch:maps/survival/laser_game/spread_one_player
execute if data storage switch:main {map:"pitchout_1"} run function switch:maps/survival/pitchout_1/spread_one_player
execute if data storage switch:main {map:"traitor_original"} run function switch:maps/survival/traitor_original/spread_one_player
execute if data storage switch:main {map:"area_51"} run function switch:maps/survival/area_51/spread_one_player
execute if data storage switch:main {map:"spectre_original"} run function switch:maps/survival/spectre_original/spread_one_player
execute if data storage switch:main {map:"glassrunner"} run function switch:maps/survival/glassrunner/spread_one_player
execute if data storage switch:main {map:"pitch_creep_1"} run function switch:maps/survival/pitch_creep_1/spread_one_player
execute if data storage switch:main {map:"mushroom_plains"} run function switch:maps/survival/mushroom_plains/spread_one_player
execute if data storage switch:main {map:"boat_race_1"} run function switch:maps/survival/boat_race_1/spread_one_player
execute if data storage switch:main {map:"elytra_box"} run function switch:maps/survival/elytra_box/spread_one_player
execute if data storage switch:main {map:"enchanting_island"} run function switch:maps/survival/enchanting_island/spread_one_player
execute if data storage switch:main {map:"friends_oneforall"} run function switch:maps/survival/friends_oneforall/spread_one_player
execute if data storage switch:main {map:"friends_cube_jump"} run function switch:maps/survival/friends_cube_jump/spread_one_player
execute if data storage switch:main {map:"warden_forest"} run function switch:maps/survival/warden_forest/spread_one_player
execute if data storage switch:main {map:"friends_pvpbox_ice"} run function switch:maps/survival/friends_pvpbox_ice/spread_one_player
execute if data storage switch:main {map:"friends_pvpbox_hills"} run function switch:maps/survival/friends_pvpbox_hills/spread_one_player
execute if data storage switch:main {map:"friends_pvpbox_end"} run function switch:maps/survival/friends_pvpbox_end/spread_one_player
execute if data storage switch:main {map:"rush_the_point_1"} run function switch:maps/survival/rush_the_point_1/spread_one_player
execute if data storage switch:main {map:"friends_cube_lobby"} run function switch:maps/survival/friends_cube_lobby/spread_one_player
execute if data storage switch:main {map:"coupdetat"} run function switch:maps/survival/coupdetat/spread_one_player
execute if data storage switch:main {map:"flamingosaurus_mariokart"} run function switch:maps/survival/flamingosaurus_mariokart/spread_one_player
execute if data storage switch:main {map:"mario_circuit"} run function switch:maps/survival/mario_circuit/spread_one_player
execute if data storage switch:main {map:"fast_circuit"} run function switch:maps/survival/fast_circuit/spread_one_player
execute if data storage switch:main {map:"plains_routine"} run function switch:maps/survival/plains_routine/spread_one_player
execute if data storage switch:main {map:"city_race"} run function switch:maps/survival/city_race/spread_one_player
execute if data storage switch:main {map:"sakura_land"} run function switch:maps/survival/sakura_land/spread_one_player
execute if data storage switch:main {map:"hills_land"} run function switch:maps/survival/hills_land/spread_one_player
execute if data storage switch:main {map:"airship_fortress"} run function switch:maps/survival/airship_fortress/spread_one_player
execute if data storage switch:main {map:"dk_mountain"} run function switch:maps/survival/dk_mountain/spread_one_player
execute if data storage switch:main {map:"clock_circuit"} run function switch:maps/survival/clock_circuit/spread_one_player
execute if data storage switch:main {map:"baby_park"} run function switch:maps/survival/baby_park/spread_one_player
execute if data storage switch:main {map:"bowser_castle"} run function switch:maps/survival/bowser_castle/spread_one_player
execute if data storage switch:main {map:"snow_travel"} run function switch:maps/survival/snow_travel/spread_one_player
execute if data storage switch:main {map:"rainbow_road"} run function switch:maps/survival/rainbow_road/spread_one_player
execute if data storage switch:main {map:"trackmania_stadium_1"} run function switch:maps/survival/trackmania_stadium_1/spread_one_player
execute if data storage switch:main {map:"cathedrale_liege"} run function switch:maps/survival/cathedrale_liege/spread_one_player
execute if data storage switch:main {map:"layers_2_teams"} run function switch:maps/survival/layers_2_teams/spread_one_player
execute if data storage switch:main {map:"spleef_1"} run function switch:maps/survival/spleef_1/spread_one_player
execute if data storage switch:main {map:"de_a_coudre_1"} run function switch:maps/survival/de_a_coudre_1/spread_one_player
execute if data storage switch:main {map:"mlg_a_coudre_1"} run function switch:maps/survival/mlg_a_coudre_1/spread_one_player
execute if data storage switch:main {map:"zonweeb_main"} run function switch:maps/survival/zonweeb_main/spread_one_player
execute if data storage switch:main {map:"adraik_big_ball"} run function switch:maps/survival/adraik_big_ball/spread_one_player
execute if data storage switch:main {map:"jayl_dark_forest"} run function switch:maps/survival/jayl_dark_forest/spread_one_player
execute if data storage switch:main {map:"operation_pigclaw"} run function switch:maps/survival/operation_pigclaw/spread_one_player
execute if data storage switch:main {map:"trackmania_stadium_2"} run function switch:maps/survival/trackmania_stadium_2/spread_one_player
execute if data storage switch:main {map:"bancalvivor_s3"} run function switch:maps/survival/bancalvivor_s3/spread_one_player
execute if data storage switch:main {map:"dark_forest_hills"} run function switch:maps/survival/dark_forest_hills/spread_one_player
execute if data storage switch:main {map:"paralya_lobby_noel"} run function switch:maps/survival/paralya_lobby_noel/spread_one_player
execute if data storage switch:main {map:"caddie_league"} run function switch:maps/survival/caddie_league/spread_one_player
execute if data storage switch:main {map:"ghost_town"} run function switch:maps/survival/ghost_town/spread_one_player
execute if data storage switch:main {map:"abandoned_city_spawn_circle"} run function switch:maps/survival/abandoned_city_spawn_circle/spread_one_player
execute if data storage switch:main {map:"abandoned_city"} run function switch:maps/survival/abandoned_city/spread_one_player
execute if data storage switch:main {map:"old_japan"} run function switch:maps/survival/old_japan/spread_one_player
execute if data storage switch:main {map:"new_grounds"} run function switch:maps/survival/new_grounds/spread_one_player
execute if data storage switch:main {map:"cookie_wars"} run function switch:maps/survival/cookie_wars/spread_one_player
execute if data storage switch:main {map:"snow_hills"} run function switch:maps/survival/snow_hills/spread_one_player
execute if data storage switch:main {map:"boat_race_2"} run function switch:maps/survival/boat_race_2/spread_one_player
execute if data storage switch:main {map:"vilarles_castillo"} run function switch:maps/survival/vilarles_castillo/spread_one_player
execute if data storage switch:main {map:"zonweeb_highschool"} run function switch:maps/survival/zonweeb_highschool/spread_one_player
execute if data storage switch:main {map:"cluedo_camping"} run function switch:maps/survival/cluedo_camping/spread_one_player
execute if data storage switch:main {map:"sudoku_craft"} run function switch:maps/survival/sudoku_craft/spread_one_player
execute if data storage switch:main {map:"la_juste_recette"} run function switch:maps/survival/la_juste_recette/spread_one_player
execute if data storage switch:main {map:"scartmania"} run function switch:maps/survival/scartmania/spread_one_player
execute if data storage switch:main {map:"la_fromagerie"} run function switch:maps/survival/la_fromagerie/spread_one_player
execute if data storage switch:main {map:"slimy_ground"} run function switch:maps/survival/slimy_ground/spread_one_player
execute if data storage switch:main {map:"eternal_void"} run function switch:maps/survival/eternal_void/spread_one_player
execute if data storage switch:main {map:"floor_is_lava"} run function switch:maps/survival/floor_is_lava/spread_one_player
execute if data storage switch:main {map:"leather_boots"} run function switch:maps/survival/leather_boots/spread_one_player
execute if data storage switch:main {map:"ocean_waste"} run function switch:maps/survival/ocean_waste/spread_one_player
execute if data storage switch:main {map:"torg_arena"} run function switch:maps/survival/torg_arena/spread_one_player
execute if data storage switch:main {map:"smithed_summit_2024"} run function switch:maps/survival/smithed_summit_2024/spread_one_player
execute if data storage switch:main {map:"trials_run"} run function switch:maps/survival/trials_run/spread_one_player
execute if data storage switch:main {map:"void_desert"} run function switch:maps/survival/void_desert/spread_one_player
execute if data storage switch:main {map:"warden_escape_statue"} run function switch:maps/survival/warden_escape_statue/spread_one_player
execute if data storage switch:main {map:"hider_mansion"} run function switch:maps/survival/hider_mansion/spread_one_player
execute if data storage switch:main {map:"nuketown"} run function switch:maps/survival/nuketown/spread_one_player
execute if data storage switch:main {map:"layers_4_teams"} run function switch:maps/survival/layers_4_teams/spread_one_player
execute if data storage switch:main {map:"sky_island_tower"} run function switch:maps/survival/sky_island_tower/spread_one_player
execute if data storage switch:main {map:"survival_boat"} run function switch:maps/survival/survival_boat/spread_one_player
execute if data storage switch:main {map:"nature_house"} run function switch:maps/survival/nature_house/spread_one_player
execute if data storage switch:main {map:"whity_lab"} run function switch:maps/survival/whity_lab/spread_one_player
execute if data storage switch:main {map:"floating_island"} run function switch:maps/survival/floating_island/spread_one_player
execute if data storage switch:main {map:"lightium_spawn"} run function switch:maps/survival/lightium_spawn/spread_one_player
execute if data storage switch:main {map:"paralya_uhc_lobbies"} run function switch:maps/survival/paralya_uhc_lobbies/spread_one_player
execute if data storage switch:main {map:"paralya_lobby"} run function switch:maps/survival/paralya_lobby/spread_one_player
execute if data storage switch:main {map:"sheepwars_dirigeables"} run function switch:maps/survival/sheepwars_dirigeables/spread_one_player
execute if data storage switch:main {map:"stardust_spawn"} run function switch:maps/survival/stardust_spawn/spread_one_player
execute if data storage switch:main {map:"stardust_boss_zone"} run function switch:maps/survival/stardust_boss_zone/spread_one_player
execute if data storage switch:main {map:"stardust_boss_zone_nether"} run function switch:maps/survival/stardust_boss_zone_nether/spread_one_player
execute if data storage switch:main {map:"stardust_pvp_zone"} run function switch:maps/survival/stardust_pvp_zone/spread_one_player
execute if data storage switch:main {map:"stardust_prison"} run function switch:maps/survival/stardust_prison/spread_one_player
execute if data storage switch:main {map:"stardust_vip_zone"} run function switch:maps/survival/stardust_vip_zone/spread_one_player
execute if data storage switch:main {map:"tnt_run_futuristic"} run function switch:maps/survival/tnt_run_futuristic/spread_one_player
execute if data storage switch:main {map:"block_party"} run function switch:maps/survival/block_party/spread_one_player
execute if data storage switch:main {map:"nuketown_no_barrier"} run function switch:maps/survival/nuketown_no_barrier/spread_one_player
execute if data storage switch:main {map:"snowball_painter"} run function switch:maps/survival/snowball_painter/spread_one_player
execute if data storage switch:main {map:"gay_shooter"} run function switch:maps/survival/gay_shooter/spread_one_player
execute if data storage switch:main {map:"the_four_elements"} run function switch:maps/survival/the_four_elements/spread_one_player
execute if data storage switch:main {map:"remelta_cluedo"} run function switch:maps/survival/remelta_cluedo/spread_one_player
execute if data storage switch:main {map:"arti_box"} run function switch:maps/survival/arti_box/spread_one_player
execute if data storage switch:main {map:"bombardement"} run function switch:maps/survival/bombardement/spread_one_player
execute if data storage switch:main {map:"nether_storm"} run function switch:maps/survival/nether_storm/spread_one_player
execute if data storage switch:main {map:"shoot_da_sheep"} run function switch:maps/survival/shoot_da_sheep/spread_one_player
execute if data storage switch:main {map:"minigolf"} run function switch:maps/survival/minigolf/spread_one_player
execute if data storage switch:main {map:"gg_grass_1"} run function switch:maps/survival/gg_grass_1/spread_one_player
execute if data storage switch:main {map:"gg_grass_2"} run function switch:maps/survival/gg_grass_2/spread_one_player
execute if data storage switch:main {map:"gg_grass_3"} run function switch:maps/survival/gg_grass_3/spread_one_player
execute if data storage switch:main {map:"gg_snow_1"} run function switch:maps/survival/gg_snow_1/spread_one_player
execute if data storage switch:main {map:"gg_snow_2"} run function switch:maps/survival/gg_snow_2/spread_one_player
execute if data storage switch:main {map:"gg_ice_1"} run function switch:maps/survival/gg_ice_1/spread_one_player
execute if data storage switch:main {map:"gg_temple"} run function switch:maps/survival/gg_temple/spread_one_player
execute if data storage switch:main {map:"gg_volcano"} run function switch:maps/survival/gg_volcano/spread_one_player
execute if data storage switch:main {map:"gg_desert_1"} run function switch:maps/survival/gg_desert_1/spread_one_player
execute if data storage switch:main {map:"gg_end_1"} run function switch:maps/survival/gg_end_1/spread_one_player
execute if data storage switch:main {map:"gg_chamber"} run function switch:maps/survival/gg_chamber/spread_one_player
execute if data storage switch:main {map:"pitchout_halloween"} run function switch:maps/survival/pitchout_halloween/spread_one_player
execute if data storage switch:main {map:"cigogne"} run function switch:maps/survival/cigogne/spread_one_player
execute if data storage switch:main {map:"ancienne_egypte_2013"} run function switch:maps/survival/ancienne_egypte_2013/spread_one_player
execute if data storage switch:main {map:"old_japan_apocalypse"} run function switch:maps/survival/old_japan_apocalypse/spread_one_player
execute if data storage switch:main {map:"lost_graveyard_remastered"} run function switch:maps/survival/lost_graveyard_remastered/spread_one_player
execute if data storage switch:main {map:"jn_nature_box"} run function switch:maps/survival/jn_nature_box/spread_one_player
execute if data storage switch:main {map:"jn_countries_castle"} run function switch:maps/survival/jn_countries_castle/spread_one_player
execute if data storage switch:main {map:"jn_murder_mystery"} run function switch:maps/survival/jn_murder_mystery/spread_one_player
execute if data storage switch:main {map:"jn_sakura_pvpbox"} run function switch:maps/survival/jn_sakura_pvpbox/spread_one_player
execute if data storage switch:main {map:"charly_murder_2018"} run function switch:maps/survival/charly_murder_2018/spread_one_player
execute if data storage switch:main {map:"jn_one_in_the_chamber_1"} run function switch:maps/survival/jn_one_in_the_chamber_1/spread_one_player
execute if data storage switch:main {map:"jn_one_in_the_chamber_2"} run function switch:maps/survival/jn_one_in_the_chamber_2/spread_one_player
execute if data storage switch:main {map:"jn_biomes_relief"} run function switch:maps/survival/jn_biomes_relief/spread_one_player
execute if data storage switch:main {map:"luxium_spectres_remake"} run function switch:maps/survival/luxium_spectres_remake/spread_one_player
execute if data storage switch:main {map:"sheepwars_bonbons"} run function switch:maps/survival/sheepwars_bonbons/spread_one_player
execute if data storage switch:main {map:"sheepwars_plateforme"} run function switch:maps/survival/sheepwars_plateforme/spread_one_player
execute if data storage switch:main {map:"sheepwars_ilots"} run function switch:maps/survival/sheepwars_ilots/spread_one_player
execute if data storage switch:main {map:"ctf_plains_castles"} run function switch:maps/survival/ctf_plains_castles/spread_one_player
execute if data storage switch:main {map:"ctf_mountains_castles"} run function switch:maps/survival/ctf_mountains_castles/spread_one_player
execute if data storage switch:main {map:"ctf_flowers"} run function switch:maps/survival/ctf_flowers/spread_one_player
execute if data storage switch:main {map:"ctf_nether"} run function switch:maps/survival/ctf_nether/spread_one_player
execute if data storage switch:main {map:"ctf_forest_castles"} run function switch:maps/survival/ctf_forest_castles/spread_one_player
execute if data storage switch:main {map:"luxio_fish_fight"} run function switch:maps/survival/luxio_fish_fight/spread_one_player
execute if data storage switch:main {map:"arti_tnt_run_tower"} run function switch:maps/survival/arti_tnt_run_tower/spread_one_player
execute if data storage switch:main {map:"memory_mine"} run function switch:maps/survival/memory_mine/spread_one_player
execute if data storage switch:main {map:"sheepwars_colored_sheeps"} run function switch:maps/survival/sheepwars_colored_sheeps/spread_one_player
execute if data storage switch:main {map:"elza_dual_biomes"} run function switch:maps/survival/elza_dual_biomes/spread_one_player
execute if data storage switch:main {map:"airdox_fish_fight"} run function switch:maps/survival/airdox_fish_fight/spread_one_player
execute if data storage switch:main {map:"arti_ancient_city"} run function switch:maps/survival/arti_ancient_city/spread_one_player
execute if data storage switch:main {map:"yeti_in_panic"} run function switch:maps/survival/yeti_in_panic/spread_one_player
execute if data storage switch:main {map:"cluedo_casino"} run function switch:maps/survival/cluedo_casino/spread_one_player
execute if data storage switch:main {map:"octogone_nether_ice"} run function switch:maps/survival/octogone_nether_ice/spread_one_player
execute if data storage switch:main {map:"pillars_of_fortune"} run function switch:maps/survival/pillars_of_fortune/spread_one_player
execute if data storage switch:main {map:"even_old_japan"} run function switch:maps/survival/even_old_japan/spread_one_player
execute if data storage switch:main {map:"fireblast_bubulle"} run function switch:maps/survival/fireblast_bubulle/spread_one_player
execute if data storage switch:main {map:"fireblast_cookie"} run function switch:maps/survival/fireblast_cookie/spread_one_player
execute if data storage switch:main {map:"fireblast_pork"} run function switch:maps/survival/fireblast_pork/spread_one_player
execute if data storage switch:main {map:"sos_ouistiti"} run function switch:maps/survival/sos_ouistiti/spread_one_player

