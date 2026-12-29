
#> switch:competitive/config/default
#
# @within	switch:competitive/load
#			switch:competitive/config/load_profile
#

data modify storage switch:competitive config set value {"settings": {"duration": 180, "hide": -1, "vote": 60, "options": 4, "size": 2}, "off": {"traitors_game": 1, "glassrunner": 1, "infected": 1, "panic_chase": 1, "capture_the_flag": 1, "build_battle": 1, "fish_fight": 1}, "banned": {"traitors_game": {"la_fromagerie": 1}}}

