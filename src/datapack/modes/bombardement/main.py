
# Imports
from stewbeet import Mem, write_function

from ..emit import write_modes_calls
from .translations import write_translations


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "bombardement"
	path: str = f"{ns}:modes/{mode}"
	translations: str = f"{path}/translations"

	# Write /calls/ and /translations/ functions
	write_modes_calls(mode)
	write_translations()

	# /start
	write_function(f"{path}/start", f"""
function {ns}:utils/set_dynamic_time
effect give @a[tag=!detached] weakness infinite 255 true
effect give @a[tag=!detached] saturation infinite 255 true

## Téléportation des joueurs
scoreboard players set #do_spreadplayers {ns}.data 0
function {ns}:maps/choose_map_for {{id:"bombardement", maps:["bombardement"]}}
tp @a[tag=!detached] 10057 109 2064 180 -30

scoreboard players set #bombardement_seconds {ns}.data -3
scoreboard players set #bombardement_ticks {ns}.data 0
scoreboard players set #process_end {ns}.data 0
scoreboard players set #bombardement_last_death {ns}.data -1
data modify storage {ns}:temp bombardement_wave set value []

execute if data storage {ns}:records bombardement run function {path}/record_tellraw with storage {ns}:records bombardement
""")

	# /stop
	write_function(f"{path}/stop", "\n")

	# /tick
	write_function(f"{path}/tick", f"""
scoreboard players add #bombardement_ticks {ns}.data 1

# Death system
execute if score #bombardement_seconds {ns}.data matches ..-1 in {ns}:game run tp @a[tag=!detached,gamemode=!spectator,predicate={ns}:touches_water] 10057 110 2064 180 -30
execute if score #bombardement_seconds {ns}.data matches 42.. unless score #test_mode {ns}.data matches 1 run advancement grant @a[tag=!detached,gamemode=!spectator,predicate={ns}:touches_water] only {ns}:visible/75
execute if score #bombardement_seconds {ns}.data matches 0.. as @a[tag=!detached,gamemode=!spectator,predicate={ns}:touches_water] at @s run function {path}/death
function {ns}:utils/on_death_run_function {{function:"{path}/death"}}

# Ball tick
execute as @e[type=armor_stand,tag={ns}.ball] at @s run function {path}/ball_tick

# End game
scoreboard players set #remaining_players {ns}.data 0
execute store result score #remaining_players {ns}.data if entity @a[tag=!detached,gamemode=!spectator]
execute if score #bombardement_seconds {ns}.data matches 1.. if score #remaining_players {ns}.data matches ..1 run function {path}/process_end
""")

	# /second
	write_function(f"{path}/second", f"""
# Classic timer
scoreboard players add #bombardement_seconds {ns}.data 1
function {path}/xp_bar

# Bombardment
execute if score #bombardement_seconds {ns}.data matches 0 run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 5 run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 8 run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 11 run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 15 run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 17 run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 19 run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 20.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 30.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 40.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 50.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 60.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 70.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 80.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 90.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 100.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 110.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 120.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 130.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 140.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 150.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 160.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 170.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 180.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 190.. run function {path}/summon
execute if score #bombardement_seconds {ns}.data matches 200.. run function {path}/summon

execute if score #bombardement_seconds {ns}.data matches 60 unless score #test_mode {ns}.data matches 1 run advancement grant @a[tag=!detached,gamemode=adventure] only {ns}:visible/37
""")

	# /joined
	write_function(f"{path}/joined", f"""
gamemode spectator @s
function {path}/death
""")

	# /death
	write_function(f"{path}/death", f"""
execute unless score #test_mode {ns}.data matches 1 if entity @s[gamemode=!spectator,predicate=!{ns}:touches_water] if score #bombardement_seconds {ns}.data matches 0..5 run advancement grant @s only {ns}:visible/79
function {translations}/death
execute if entity @s[gamemode=!spectator] run function {path}/record_runner_up
function {ns}:modes/_common/death_spectator
""")

	# /record_runner_up (executed as a player who is dying; players dying on the same tick as the last one are kept)
	write_function(f"{path}/record_runner_up", f"""
execute unless score #bombardement_ticks {ns}.data = #bombardement_last_death {ns}.data run data modify storage {ns}:temp bombardement_wave set value []
scoreboard players operation #bombardement_last_death {ns}.data = #bombardement_ticks {ns}.data
function {ns}:utils/read_profile
data modify storage {ns}:temp bombardement_wave append from storage {ns}:temp profile.name
""")

	# /explode
	write_function(f"{path}/explode", f"""
particle explosion ~ ~ ~ .25 .25 .25 1 5
playsound {ns}:explosion ambient @a[tag=!detached] ~ ~ ~ 0.5
execute as @a[tag=!detached,gamemode=!spectator,distance=..1.5] at @s run function {path}/death
execute on passengers run kill @s
kill @s
""")

	# /ball_tick
	write_function(f"{path}/ball_tick", f"""
tp @s ^ ^ ^1
particle ash ~ ~.5 ~ .5 .5 .5 0.01 5 force @a[tag=!detached,distance=..100]
particle flame ~ ~.5 ~ .5 .5 .5 0.01 2 force @a[tag=!detached,distance=..100]
particle smoke ~ ~.5 ~ .5 .5 .5 0.01 2 force @a[tag=!detached,distance=..100]
execute if block ~ ~ ~ air as @a[tag=!detached,gamemode=!spectator,distance=..1.5] at @s run function {path}/death
execute unless block ~ ~ ~ air run function {path}/explode
""")

	# /summon
	write_function(f"{path}/summon", f"""
# Summon the canon ball
execute store result score #random {ns}.data run random value 1..3
execute if score #random {ns}.data matches 1 run summon armor_stand 10054 132 2026 {{NoGravity:true,Silent:true,Invulnerable:true,Invisible:true,Tags:["{ns}.ball","{ns}.new"],Passengers:[{{id:"item_display",brightness:{{sky:15,block:15}},transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-1.5f,0f],scale:[1f,1f,1f]}},item:{{id:"magma_block",count:1}}}}]}}
execute if score #random {ns}.data matches 2 run summon armor_stand 10057 132 2026 {{NoGravity:true,Silent:true,Invulnerable:true,Invisible:true,Tags:["{ns}.ball","{ns}.new"],Passengers:[{{id:"item_display",brightness:{{sky:15,block:15}},transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-1.5f,0f],scale:[1f,1f,1f]}},item:{{id:"magma_block",count:1}}}}]}}
execute if score #random {ns}.data matches 3 run summon armor_stand 10060 132 2026 {{NoGravity:true,Silent:true,Invulnerable:true,Invisible:true,Tags:["{ns}.ball","{ns}.new"],Passengers:[{{id:"item_display",brightness:{{sky:15,block:15}},transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-1.5f,0f],scale:[1f,1f,1f]}},item:{{id:"magma_block",count:1}}}}]}}
execute if score #random {ns}.data matches 1 positioned 10054 132 2026 run particle explosion_emitter ~ ~ ~ 0 0 0 1 1 force @a[tag=!detached,distance=..100]
execute if score #random {ns}.data matches 2 positioned 10057 132 2026 run particle explosion_emitter ~ ~ ~ 0 0 0 1 1 force @a[tag=!detached,distance=..100]
execute if score #random {ns}.data matches 3 positioned 10060 132 2026 run particle explosion_emitter ~ ~ ~ 0 0 0 1 1 force @a[tag=!detached,distance=..100]
execute positioned 10057 132 2026 run playsound {ns}:explosion ambient @a[tag=!detached] ~ ~ ~ 1 1

# Get a random position
summon marker 10057 109 2064 {{Tags:["{ns}.temp"]}}
execute as @e[type=marker,tag={ns}.temp] at @s run spreadplayers ~ ~ 0 15 under 150 false @s
execute as @e[type=marker,tag={ns}.temp] at @s run tp @s ~ ~ ~-0.5
execute if predicate {ns}:chance/0.25 run tp @e[type=marker,tag={ns}.temp] @r[tag=!detached,gamemode=!spectator]

# Face the random position
execute as @e[type=armor_stand,tag={ns}.new] at @s facing entity @e[type=marker,tag={ns}.temp] feet run tp @s ^ ^ ^1 ~ ~
tag @e[type=armor_stand,tag={ns}.new] remove {ns}.new

# Kill the random position
kill @e[type=marker,tag={ns}.temp]
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace

execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 as @a[tag=!detached,gamemode=!spectator] at @s run function {ns}:engine/add_win
execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 as @a[tag=!detached,gamemode=!spectator] run function {path}/record_save
function {ns}:translations/common/process_end_solo_winner
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {path}/death
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /record_save
	write_function(f"{path}/record_save", f"""
function {ns}:utils/read_profile
scoreboard players set #record {ns}.data 0
execute store result score #record {ns}.data run data get storage {ns}:records bombardement.seconds
execute if score #bombardement_seconds {ns}.data > #record {ns}.data store result storage {ns}:records bombardement.seconds int 1 run scoreboard players get #bombardement_seconds {ns}.data
execute if score #bombardement_seconds {ns}.data > #record {ns}.data run data modify storage {ns}:records bombardement.player set from storage {ns}:temp profile.name
execute if score #bombardement_seconds {ns}.data > #record {ns}.data run data modify storage {ns}:records bombardement.runners_up set from storage {ns}:temp bombardement_wave
execute if score #bombardement_seconds {ns}.data > #record {ns}.data as @a[tag=!detached] at @s run playsound ui.toast.challenge_complete ambient @s ~ ~ ~ 0.5
execute if score #bombardement_seconds {ns}.data > #record {ns}.data run function {path}/record_tellraw with storage {ns}:records bombardement
""")

	# /record_tellraw
	write_function(f"{path}/record_tellraw", f"""
function {translations}/record_tellraw with storage {ns}:records bombardement
scoreboard players reset #record {ns}.data
""")

	# /xp_bar
	write_function(f"{path}/xp_bar", f"""
scoreboard players operation #levels {ns}.data = #bombardement_seconds {ns}.data
function {ns}:modes/_common/xp_bar/levels
""")

