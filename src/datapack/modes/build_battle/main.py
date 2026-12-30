
# Imports
from stewbeet import Mem, write_function

from ..emit import write_modes_calls, write_time_xp_bar
from .preparation import write_preparation
from .rating_time import write_rating_time
from .translations import write_translations

# Constants
PLOT_REPAIR_PERIOD: int = 4
""" Ticks between two plot frame repairs.

Placing the 48x38x48 frame template costs the same 35k block writes whether anything was broken or not, so it cannot stay on the per-tick path.
One plot every four ticks still undoes any vandalism within two seconds, and players are kept inside their plot by prevent_leaving_area anyway.
"""


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "build_battle"
	path: str = f"{ns}:modes/{mode}"
	translations: str = f"{path}/translations"

	# Write /calls/ and /translations/ functions
	# build_battle runs in switch:build_battle dimension, so calls need the dimension specifier
	write_modes_calls(mode, context=f"in {ns}:build_battle ")
	write_translations()
	write_preparation()
	write_rating_time()

	# /start
	write_function(f"{path}/start", f"""
effect give @a[tag=!detached] saturation infinite 255 true
function {ns}:utils/set_dynamic_time
gamerule minecraft:max_block_modifications 262144

## Téléportation des joueurs
function {ns}:maps/choose_map_for {{id:"build_battle", maps:["build_battle"]}}

scoreboard objectives add {ns}.temp.id dummy
scoreboard objectives add {ns}.temp.theme_vote trigger
scoreboard objectives add {ns}.temp.rating_vote dummy
scoreboard objectives add {ns}.temp.points dummy {{"text":"Points","color":"yellow"}}
scoreboard objectives add {ns}.temp.to_rate dummy

scoreboard players set #build_battle_state {ns}.data 0
scoreboard players set #build_battle_seconds {ns}.data -20
scoreboard players set #build_battle_ticks {ns}.data 0
scoreboard players set #build_battle_repair {ns}.data 0
scoreboard players set #process_end {ns}.data 0
scoreboard players set #vote_theme_1 {ns}.data 0
scoreboard players set #vote_theme_2 {ns}.data 0
scoreboard players set #vote_theme_3 {ns}.data 0
scoreboard players set #vote_theme_4 {ns}.data 0
scoreboard players set #vote_theme_5 {ns}.data 0
scoreboard players set @a[tag=!detached] {ns}.temp.id -1

execute unless score #build_battle_save_x {ns}.data matches ..-76 run scoreboard players set #build_battle_save_x {ns}.data -76
execute unless score #build_battle_save_z {ns}.data matches 0.. run scoreboard players set #build_battle_save_z {ns}.data 0

# Téléportation des joueurs dans leur cage
function {path}/preparation/main
function {translations}/start
""")

	# /stop
	write_function(f"{path}/stop", f"""
execute as @e[tag={ns}.build_battle_marker] at @s run function {path}/kill_marker
forceload remove all

scoreboard objectives remove {ns}.temp.id
scoreboard objectives remove {ns}.temp.theme_vote
scoreboard objectives remove {ns}.temp.rating_vote
scoreboard objectives remove {ns}.temp.points
scoreboard objectives remove {ns}.temp.to_rate

schedule clear {ns}:modes/build_battle/rating_time/find_player
""")

	# /tick
	write_function(f"{path}/tick", f"""
scoreboard players add #build_battle_ticks {ns}.data 1

## Global tick
# One plot gets its frame put back every PLOT_REPAIR_PERIOD ticks
scoreboard players add #build_battle_repair {ns}.data 1
execute if score #build_battle_repair {ns}.data matches {PLOT_REPAIR_PERIOD}.. run scoreboard players set #build_battle_repair {ns}.data 0
execute if score #build_battle_repair {ns}.data matches 0 as @e[type=marker,tag={ns}.build_battle_marker,sort=random,limit=1] at @s run function {path}/repair_plot

# For each marker, watch the ground and the mob cap
execute as @e[type=marker,tag={ns}.build_battle_marker,sort=random,limit=5] at @s run function {path}/tick_marker

# While people are voting, display the themes in inventory and check their votes
execute if score #build_battle_state {ns}.data matches 0 run kill @e[type=item,distance=0..]
execute if score #build_battle_state {ns}.data matches 0 as @a[tag=!detached] if items entity @s inventory.* * run function {path}/preparation/check_player_vote
execute if score #build_battle_state {ns}.data matches 0 as @a[tag=!detached] in {ns}:build_battle run function {path}/preparation/display_themes

# Count the votes for more time
execute if score #build_battle_state {ns}.data matches 1 as @a[tag=!detached,scores={{{ns}.temp.theme_vote=1}}] at @s run function {path}/building_time/vote_more_time

# Check players that voted during rating time
execute if score #build_battle_state {ns}.data matches 2 as @a[tag=!detached,scores={{{ns}.right_click=1..}}] at @s run function {path}/rating_time/right_click

# Kill unexpected entities
kill @e[type=end_crystal]
kill @e[type=ender_pearl]
kill @e[type=enderman]
kill @e[type=fireball]
kill @e[type=wither]
kill @e[type=allay]
kill @e[type=vex]
kill @e[type=tnt]

## End game
execute if score #process_end {ns}.data matches 1.. run function {path}/process_end
""")

	# /second
	write_function(f"{path}/second", f"""
scoreboard players add #build_battle_seconds {ns}.data 1

# Prepare each plot once its chunks are loaded, those of the players who arrive while the others build included
execute if score #build_battle_state {ns}.data matches ..1 as @e[type=marker,tag={ns}.build_battle_marker,tag=!{ns}.plot_ready] at @s if loaded ~ ~ ~ if loaded ~47 ~ ~47 run function {path}/preparation/prepare_plot

# Second loop for the preparation time
execute if score #build_battle_state {ns}.data matches 0 run function {path}/preparation/second

# Second loop for the building time
execute if score #build_battle_state {ns}.data matches 1 run function {path}/building_time/second

# Second loop for the voting time
execute if score #build_battle_state {ns}.data matches 2 run function {path}/rating_time/second

# Prevent people from leaving area
execute if score #build_battle_state {ns}.data matches ..1 as @a[tag=!detached,gamemode=!spectator,scores={{{ns}.temp.id=0..}}] run function {path}/prevent_leaving_area
""")

	# /joined
	write_function(f"{path}/joined", f"""
# A plot is given once a game, so a player who left or detached comes back to theirs, and a new one only comes before the ratings
execute unless score @s {ns}.temp.id matches 0.. if score #build_battle_state {ns}.data matches ..1 run scoreboard players set @s {ns}.temp.id -1
execute if score @s {ns}.temp.id matches -1 summon marker run function {path}/preparation/summon_marker
execute if score @s {ns}.temp.id matches 0.. run function {path}/back_to_plot
execute unless score @s {ns}.temp.id matches 0.. run gamemode spectator @s

# Join the others at the build they rate
execute if score #build_battle_state {ns}.data matches 2 at @e[type=marker,tag={ns}.marker_temp] run spreadplayers ~24 ~24 0 10 under 128 false @s
""")

	# /back_to_plot
	write_function(f"{path}/back_to_plot", f"""
scoreboard players operation #player_id {ns}.temp.id = @s {ns}.temp.id

# Theme vote, whose papers and lack of gravity stay on a player who leaves
execute if score #build_battle_state {ns}.data matches 0 run gamemode adventure @s
execute if score #build_battle_state {ns}.data matches 0 run attribute @s minecraft:gravity base set 0.0
execute if score #build_battle_state {ns}.data matches 1.. run attribute @s minecraft:gravity base reset
execute if score #build_battle_state {ns}.data matches 1.. if entity @s[gamemode=adventure] run function {ns}:cosmetics/hats/clear_inventory

# Building time
execute if score #build_battle_state {ns}.data matches 1..2 run gamemode creative @s
execute if score #build_battle_state {ns}.data matches ..1 at @e[type=marker,tag={ns}.build_battle_marker,predicate={ns}:has_same_temp_id] positioned ~1 ~ ~1 unless entity @s[dx=45,dy=36,dz=45] run tp @s ~23 ~18.69 ~23 135 0

# Rating time: their build waits for its turn unless it was rated, the points then being on their plot
execute if score #build_battle_state {ns}.data matches 2 run scoreboard players set @s {ns}.temp.rating_vote 6
execute if score #build_battle_state {ns}.data matches 2 unless score @s {ns}.temp.to_rate matches 1.. run scoreboard players set @s {ns}.temp.to_rate 1
execute if score #build_battle_state {ns}.data matches 2 as @e[type=marker,tag={ns}.build_battle_marker,predicate={ns}:has_same_temp_id] if score @s {ns}.temp.points matches 0.. run scoreboard players operation @a[predicate={ns}:has_same_temp_id] {ns}.temp.points = @s {ns}.temp.points

execute if score #build_battle_state {ns}.data matches 3.. run gamemode spectator @s
""")

	# /prevent_leaving_area
	write_function(f"{path}/prevent_leaving_area", f"""
# Execute at the linked marker,
scoreboard players operation #player_id {ns}.temp.id = @s {ns}.temp.id
execute at @e[tag={ns}.build_battle_marker,predicate={ns}:has_same_temp_id] positioned ~1 ~ ~1 unless entity @s[dx=45,dy=36,dz=45] run function {path}/teleport_back
""")

	# /teleport_back
	write_function(f"{path}/teleport_back", f"""
function {translations}/teleport_back
spreadplayers ~24 ~24 5 10 under 128 false @s
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
scoreboard players add #process_end {ns}.data 1

# Teleport players to most points build, add "winner" to the sign, and calculate scores
execute if score #process_end {ns}.data matches 1 at @e[type=marker,tag={ns}.build_battle.best] run spreadplayers ~19 ~19 5 10 under 128 false @a[tag=!detached]
execute if score #process_end {ns}.data matches 1 at @e[type=marker,tag={ns}.build_battle.best] run data modify block ~19 ~30 ~19 front_text.messages[0] set value {{"text":"Winner !","underlined":true}}
execute if score #process_end {ns}.data matches 1 at @e[type=marker,tag={ns}.build_battle.best] run data modify block ~19 ~30 ~19 back_text.messages[0] set value {{"text":"Winner !","underlined":true}}
execute if score #process_end {ns}.data matches 1 at @e[type=marker,tag={ns}.build_battle.best] run setblock ~19 ~29 ~19 emerald_block
execute if score #process_end {ns}.data matches 1 run function {path}/rating_time/end_calculation
execute if score #process_end {ns}.data matches 1 as @a[tag=!detached] at @s run function {path}/add_money

# Fireworks
execute if score #process_end {ns}.data matches 1 at @a[tag=!detached,sort=random,limit=8] run summon firework_rocket ~ ~ ~ {{LifeTime:20,FireworksItem:{{id:"minecraft:firework_rocket",count:1,components:{{"minecraft:fireworks":{{explosions:[{{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16711680,16776960,16711935],fade_colors:[I;16711680,16776960,16711935]}}]}}}}}}}}
execute if score #process_end {ns}.data matches 25 at @a[tag=!detached,sort=random,limit=8] run summon firework_rocket ~ ~ ~ {{LifeTime:20,FireworksItem:{{id:"minecraft:firework_rocket",count:1,components:{{"minecraft:fireworks":{{explosions:[{{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16711680,16776960,16711935],fade_colors:[I;16711680,16776960,16711935]}}]}}}}}}}}
execute if score #process_end {ns}.data matches 50 at @a[tag=!detached,sort=random,limit=8] run summon firework_rocket ~ ~ ~ {{LifeTime:20,FireworksItem:{{id:"minecraft:firework_rocket",count:1,components:{{"minecraft:fireworks":{{explosions:[{{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16711680,16776960,16711935],fade_colors:[I;16711680,16776960,16711935]}}]}}}}}}}}
execute if score #process_end {ns}.data matches 75 at @a[tag=!detached,sort=random,limit=8] run summon firework_rocket ~ ~ ~ {{LifeTime:20,FireworksItem:{{id:"minecraft:firework_rocket",count:1,components:{{"minecraft:fireworks":{{explosions:[{{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16711680,16776960,16711935],fade_colors:[I;16711680,16776960,16711935]}}]}}}}}}}}
execute if score #process_end {ns}.data matches 200 at @a[tag=!detached,sort=random,limit=8] run summon firework_rocket ~ ~ ~ {{LifeTime:20,FireworksItem:{{id:"minecraft:firework_rocket",count:1,components:{{"minecraft:fireworks":{{explosions:[{{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16711680,16776960,16711935],fade_colors:[I;16711680,16776960,16711935]}}]}}}}}}}}
execute if score #process_end {ns}.data matches 125 at @a[tag=!detached,sort=random,limit=8] run summon firework_rocket ~ ~ ~ {{LifeTime:20,FireworksItem:{{id:"minecraft:firework_rocket",count:1,components:{{"minecraft:fireworks":{{explosions:[{{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16711680,16776960,16711935],fade_colors:[I;16711680,16776960,16711935]}}]}}}}}}}}
execute if score #process_end {ns}.data matches 150 at @a[tag=!detached,sort=random,limit=8] run summon firework_rocket ~ ~ ~ {{LifeTime:20,FireworksItem:{{id:"minecraft:firework_rocket",count:1,components:{{"minecraft:fireworks":{{explosions:[{{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16711680,16776960,16711935],fade_colors:[I;16711680,16776960,16711935]}}]}}}}}}}}
execute if score #process_end {ns}.data matches 1 as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /add_money
	write_function(f"{path}/add_money", f"""
scoreboard players set #add_override {ns}.money 50
function {ns}:engine/add_money
""")

	# /kill_marker
	write_function(f"{path}/kill_marker", """
# Remove build
execute positioned ~5 ~2 ~5 run fill ~ ~ ~ ~38 ~13 ~38 air
execute positioned ~5 ~2 ~5 run fill ~ ~14 ~ ~38 ~27 ~38 air
fill ~ ~-1 ~ ~ ~-2 ~ air

# Forceload remove & kill marker
forceload remove ~ ~ ~48 ~48
kill @s
""")

	# /repair_plot
	write_function(f"{path}/repair_plot", f"""
# Prevent players from breaking zone
execute if data storage {ns}:main {{map:"build_battle"}} run place template {ns}:build_battle
""")

	# /tick_marker
	write_function(f"{path}/tick_marker", f"""
# Check if player changed ground (Only during building time)
execute if score #build_battle_state {ns}.data matches ..1 unless block ~3 ~7 ~3 #{ns}:build_battle_antiground unless blocks ~3 ~7 ~3 ~3 ~7 ~3 ~3 ~-2 ~3 masked run function {path}/building_time/change_ground

# Mob cap
scoreboard players set #entity_count {ns}.data 0
execute positioned ~1 ~ ~1 store result score #entity_count {ns}.data if entity @e[type=!player,type=!marker,dx=45,dy=35,dz=45]
execute if score #entity_count {ns}.data matches 24.. run kill @e[type=!player,type=!marker,dx=45,dy=35,dz=45,sort=random,limit=2]
""")

	# /xp_bar_preparation
	write_function(f"{path}/xp_bar_preparation", f"""
# 20 seconds = 100%
# 0 seconds = 0%
scoreboard players operation #points {ns}.data = #build_battle_seconds {ns}.data
scoreboard players operation #points {ns}.data *= #-1000000 {ns}.data
scoreboard players set #divide {ns}.data 20000
function {ns}:modes/_common/xp_bar/points

scoreboard players operation #levels {ns}.data = #build_battle_seconds {ns}.data
scoreboard players operation #levels {ns}.data *= #-1 {ns}.data
function {ns}:modes/_common/xp_bar/levels
""")

	# /xp_bar_rating
	write_time_xp_bar(f"{path}/xp_bar_rating", 10)

	# /building_time/change_ground
	write_function(f"{path}/building_time/change_ground", """
# Clone the block below to avoid this function to run again
clone ~3 ~7 ~3 ~3 ~7 ~3 ~3 ~-2 ~3 replace force
setblock ~3 ~-3 ~3 barrier

# Clone to the whole area
clone ~3 ~7 ~3 ~3 ~7 ~3 ~5 ~6 ~5 replace force
clone ~3 ~7 ~3 ~3 ~7 ~3 ~5 ~5 ~5 replace force
clone ~3 ~7 ~3 ~3 ~7 ~3 ~5 ~4 ~5 replace force
clone ~3 ~7 ~3 ~3 ~7 ~3 ~5 ~3 ~5 replace force
clone ~3 ~7 ~3 ~3 ~7 ~3 ~5 ~2 ~5 replace force
clone ~3 ~7 ~3 ~3 ~7 ~3 ~5 ~1 ~5 replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~ ~ ~ ~1 ~ ~ replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~1 ~ ~ ~2 ~ ~ replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~3 ~ ~ ~4 ~ ~ replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~7 ~ ~ ~8 ~ ~ replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~15 ~ ~ ~16 ~ ~ replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~5 ~ ~ ~32 ~ ~ replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~38 ~ ~ ~ ~ ~1 replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~38 ~ ~1 ~ ~ ~2 replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~38 ~ ~3 ~ ~ ~4 replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~38 ~ ~7 ~ ~ ~8 replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~38 ~ ~15 ~ ~ ~16 replace force
execute positioned ~5 ~1 ~5 run clone ~ ~5 ~ ~38 ~ ~6 ~ ~ ~31 replace force
""")

	# /building_time/check_increase_time
	write_function(f"{path}/building_time/check_increase_time", f"""
## Real
# Count the number of players, and the number of players who voted yes
execute store result score #nb_players {ns}.data if entity @a[tag=!detached]
execute store result score #nb_yes {ns}.data if entity @a[tag=!detached,scores={{{ns}.temp.theme_vote=-1}}]

# Check if the number of players who voted yes is greater than 75% of the number of players
scoreboard players set #success {ns}.data 0
scoreboard players operation #nb_yes {ns}.data *= #100 {ns}.data
scoreboard players operation #nb_yes {ns}.data /= #nb_players {ns}.data
execute if score #nb_yes {ns}.data matches 75.. run scoreboard players set #success {ns}.data 1
scoreboard players reset * {ns}.temp.theme_vote

# If the vote is successful, increase the time
execute if score #success {ns}.data matches 1 run scoreboard players add #remaining_time {ns}.data 120
execute if score #success {ns}.data matches 1 as @a[tag=!detached] at @s run playsound entity.villager.yes ambient @s

# Else, tell the players that the vote failed
function {translations}/building_time/check_increase_time
execute unless score #success {ns}.data matches 1 as @a[tag=!detached] at @s run playsound entity.villager.no ambient @s
""")

	# /building_time/vote_more_time
	write_function(f"{path}/building_time/vote_more_time", f"""
scoreboard players set @s {ns}.temp.theme_vote -1

# Votes out of the 75% needed, rounded up
execute store result score #votes {ns}.data if entity @a[tag=!detached,scores={{{ns}.temp.theme_vote=-1}}]
execute store result score #votes_max {ns}.data if entity @a[tag=!detached]
scoreboard players operation #votes_max {ns}.data *= #3 {ns}.data
scoreboard players add #votes_max {ns}.data 3
scoreboard players operation #votes_max {ns}.data /= #4 {ns}.data

function {translations}/building_time/vote_more_time
function {ns}:sounds/vote/cast
""")

	# /building_time/second
	write_function(f"{path}/building_time/second", f"""
# Show timer + current theme
scoreboard players remove #remaining_time {ns}.data 1
scoreboard players operation #second {ns}.data = #remaining_time {ns}.data
scoreboard players operation #minute {ns}.data = #remaining_time {ns}.data
scoreboard players operation #second {ns}.data %= #60 {ns}.data
scoreboard players operation #minute {ns}.data /= #60 {ns}.data

# When 1m30 remains, the players can vote to increase the time by 2 minutes (if 75% of the players vote yes), voting time is 30 seconds
execute if score #remaining_time {ns}.data matches 90 run scoreboard players set @a[tag=!detached] {ns}.temp.theme_vote 0
execute if score #remaining_time {ns}.data matches 90 run scoreboard players enable @a[tag=!detached] {ns}.temp.theme_vote
execute if score #remaining_time {ns}.data matches 90 as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
execute if score #remaining_time {ns}.data matches 60 run function {path}/building_time/check_increase_time

# Remaining time warning
execute if score #remaining_time {ns}.data matches 120 as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
execute if score #remaining_time {ns}.data matches 60 as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
execute if score #remaining_time {ns}.data matches 10 as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
execute if score #remaining_time {ns}.data matches 5 as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
execute if score #remaining_time {ns}.data matches 4 as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
execute if score #remaining_time {ns}.data matches 3 as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
execute if score #remaining_time {ns}.data matches 2 as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
function {translations}/building_time/second
execute if score #remaining_time {ns}.data matches 1 as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
execute if score #remaining_time {ns}.data matches ..0 run function {path}/rating_time/start
""")

	# /building_time/start
	write_function(f"{path}/building_time/start", f"""
# Change game state
scoreboard players set #build_battle_state {ns}.data 1
scoreboard players set #remaining_time {ns}.data 300
execute as @a[tag=!detached] run attribute @s minecraft:gravity base reset
execute as @a[tag=!detached] run gamemode creative @s
execute as @a[tag=!detached] run function {ns}:cosmetics/hats/clear_inventory

# The same score holds the vote for more time, where a vote for theme 1 would be a yes
scoreboard players reset * {ns}.temp.theme_vote

# Get most voted word
scoreboard players operation #max {ns}.data = #vote_theme_1 {ns}.data
scoreboard players operation #max {ns}.data > #vote_theme_2 {ns}.data
scoreboard players operation #max {ns}.data > #vote_theme_3 {ns}.data
scoreboard players operation #max {ns}.data > #vote_theme_4 {ns}.data
scoreboard players operation #max {ns}.data > #vote_theme_5 {ns}.data
scoreboard players set #index {ns}.data 0
execute if score #vote_theme_1 {ns}.data = #max {ns}.data run scoreboard players set #index {ns}.data 1
execute if score #vote_theme_2 {ns}.data = #max {ns}.data if score #index {ns}.data matches 0 run scoreboard players set #index {ns}.data 2
execute if score #vote_theme_3 {ns}.data = #max {ns}.data if score #index {ns}.data matches 0 run scoreboard players set #index {ns}.data 3
execute if score #vote_theme_4 {ns}.data = #max {ns}.data if score #index {ns}.data matches 0 run scoreboard players set #index {ns}.data 4
execute if score #vote_theme_5 {ns}.data = #max {ns}.data if score #index {ns}.data matches 0 run scoreboard players set #index {ns}.data 5
execute if score #vote_theme_2 {ns}.data = #max {ns}.data if score #index {ns}.data matches 1.. if predicate {ns}:chance/0.5 run scoreboard players set #index {ns}.data 2
execute if score #vote_theme_3 {ns}.data = #max {ns}.data if score #index {ns}.data matches 1.. if predicate {ns}:chance/0.5 run scoreboard players set #index {ns}.data 3
execute if score #vote_theme_4 {ns}.data = #max {ns}.data if score #index {ns}.data matches 1.. if predicate {ns}:chance/0.5 run scoreboard players set #index {ns}.data 4
execute if score #vote_theme_5 {ns}.data = #max {ns}.data if score #index {ns}.data matches 1.. if predicate {ns}:chance/0.5 run scoreboard players set #index {ns}.data 5
execute if score #index {ns}.data matches 1 run data modify storage {ns}:main current_theme set from storage {ns}:main themes.theme1
execute if score #index {ns}.data matches 2 run data modify storage {ns}:main current_theme set from storage {ns}:main themes.theme2
execute if score #index {ns}.data matches 3 run data modify storage {ns}:main current_theme set from storage {ns}:main themes.theme3
execute if score #index {ns}.data matches 4 run data modify storage {ns}:main current_theme set from storage {ns}:main themes.theme4
execute if score #index {ns}.data matches 5 run data modify storage {ns}:main current_theme set from storage {ns}:main themes.theme5

# Tellraw start + playsound
function {translations}/building_time/start
execute as @a[tag=!detached] at @s run playsound entity.player.levelup ambient @s
""")

