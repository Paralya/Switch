
# Imports
from stewbeet import Mem, write_function

from ...sounds.floor import write_floor_sounds
from ..emit import write_modes_calls
from .resources import ALL
from .translations import write_translations


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "block_party"
	path: str = f"{ns}:modes/{mode}"
	translations: str = f"{path}/translations"

	# Write /calls/ and /translations/ functions
	write_modes_calls(mode)
	write_translations()
	write_floor_sounds()

	# /start
	write_function(f"{path}/start", f"""
# Make sure the map if fully regenerated before starting
execute if score #rg_block_party {ns}.data matches 1.. run function {path}/verify_regeneration
schedule clear {ns}:maps/survival/block_party/regenerate

effect give @a[tag=!detached] resistance infinite 255 true
effect give @a[tag=!detached] weakness infinite 255 true
effect give @a[tag=!detached] saturation infinite 255 true
effect give @a[tag=!detached] speed infinite 3 true
time of {ns}:game set 18000

## Téléportation des joueurs
scoreboard players set #do_spreadplayers {ns}.data 1
function {ns}:maps/choose_map_for {{id:"{mode}", maps:["{mode}"]}}
execute if data storage {ns}:records block_party run function {translations}/record_tellraw with storage {ns}:records block_party
data modify storage {ns}:temp block_party_wave set value []

scoreboard players set #block_party_seconds {ns}.data -1
scoreboard players set #block_party_ticks {ns}.data -200
scoreboard players set #block_party_round {ns}.data 1
scoreboard players set #process_end {ns}.data 0
scoreboard objectives add {ns}.temp.old_x dummy
scoreboard objectives add {ns}.temp.old_z dummy
scoreboard objectives add {ns}.temp.time_since_movement dummy
execute in {ns}:game run forceload add 4093 -9985 4157 -9855

# Data storage
execute unless data storage {ns}:maps block_party run data modify storage {ns}:maps block_party set value []
""")

	# /stop
	write_function(f"{path}/stop", f"""
stopsound @a[tag=!detached]
scoreboard objectives remove {ns}.temp.old_x
scoreboard objectives remove {ns}.temp.old_z
scoreboard objectives remove {ns}.temp.time_since_movement
execute unless score #rg_block_party {ns}.data matches 1.. in {ns}:game run forceload remove 4093 -9985 4157 -9855
""")

	# /tick
	write_function(f"{path}/tick", f"""
## Death system
execute as @a[tag=!detached,gamemode=!spectator,sort=random] at @s if block ~ ~ ~ moving_piston run function {path}/death
function {ns}:utils/on_death_run_function {{function:"{path}/death"}}
execute as @e[type=!player,type=!lightning_bolt] at @s if block ~ ~ ~ moving_piston run tp @s 0 -10000 0
kill @e[type=item,distance=0..]

## Game on the line
scoreboard players set #remaining_players {ns}.data 0
execute store result score #remaining_players {ns}.data if entity @a[tag=!detached,gamemode=!spectator]

# Basic timer & particles
execute if score #remaining_players {ns}.data matches 2.. run scoreboard players add #block_party_ticks {ns}.data 1
execute if score #block_party_ticks {ns}.data matches -100.. run particle note 4125 104 -9953 64 2 64 1 8

# Paint cow advancement
execute unless score #test_mode {ns}.data matches 1 if score #block_party_ticks {ns}.data matches -130 if score #block_party_round {ns}.data matches 10.. at @e[type=marker,tag={ns}.paint_marker] positioned ~-2 ~-1 ~-2 run advancement grant @a[tag=!detached,gamemode=!spectator,dx=4,dy=5,dz=4] only {ns}:visible/71
execute if score #block_party_ticks {ns}.data matches -130 run kill @e[type=marker,tag={ns}.paint_marker]

# Pick a random art 7 seconds before the start of the game
execute if score #block_party_ticks {ns}.data matches -100 summon marker run function {path}/core/pick_random_art

# Give the block needed for everyone
execute if score #remaining_players {ns}.data matches 2.. if score #block_party_ticks {ns}.data matches 0 run function {path}/core/give_block


# Timer depending on rounds + stop sound
execute if score #remaining_players {ns}.data matches 2.. if score #block_party_ticks {ns}.data matches 0.. run function {path}/core/timer_per_round
execute if score #remaining_players {ns}.data matches 2.. if score #block_party_ticks {ns}.data matches 500.. as @e[tag={ns}.paint_cow] at @s run function {path}/core/paint_cow
execute if score #remaining_players {ns}.data matches 2.. if score #block_party_ticks {ns}.data matches 1000.. run stopsound @a[tag=!detached] record
execute if score #remaining_players {ns}.data matches 2.. if score #block_party_ticks {ns}.data matches 1000.. unless score #process_end {ns}.data matches 1.. run function {path}/core/remove_blocks
function {path}/xp_bar


## End game
execute if score #block_party_seconds {ns}.data matches 1.. if score #remaining_players {ns}.data matches ..1 run function {path}/process_end
execute if score #block_party_seconds {ns}.data matches 1800.. run function {path}/process_end
""")

	# /second
	write_function(f"{path}/second", f"""
# Classic timer
scoreboard players add #block_party_seconds {ns}.data 1

# Moved advancement
execute as @a[tag=!detached,gamemode=adventure] run function {path}/check_movement
scoreboard players add @a[tag=!detached,gamemode=adventure] {ns}.temp.time_since_movement 1
execute unless score #test_mode {ns}.data matches 1 run advancement grant @a[tag=!detached,gamemode=adventure,scores={{{ns}.temp.time_since_movement=25..}}] only {ns}:visible/82
""")

	# /joined
	write_function(f"{path}/joined", f"""
gamemode spectator @s
function {path}/death
""")

	# /death
	write_function(f"{path}/death", f"""
function {translations}/death
execute if entity @s[gamemode=!spectator] run scoreboard players add @s {ns}.stats.deaths 1
execute if entity @s[gamemode=!spectator] run summon lightning_bolt ~ ~-5 ~
execute if entity @s[gamemode=!spectator] run tag @s add {ns}.temp
execute unless score #test_mode {ns}.data matches 1 if entity @s[gamemode=!spectator] on attacker if entity @s[type=ravager] run advancement grant @p[tag={ns}.temp] only {ns}:visible/31
execute if entity @s[gamemode=!spectator] run tag @s remove {ns}.temp
execute unless score #test_mode {ns}.data matches 1 if entity @s[gamemode=!spectator] if score #block_party_round {ns}.data matches ..2 run advancement grant @s only {ns}:visible/35
execute if entity @s[gamemode=!spectator] run tag @s add {ns}.temp.eliminated

gamemode spectator @s
execute unless score #process_end {ns}.data matches 1.. run tp @s @r[tag=!detached,gamemode=!spectator]
effect clear @s
clear @s

# The wave that leaves a single player standing holds the runners up of the record
execute if entity @s[tag={ns}.temp.eliminated] run function {path}/record_runner_up
tag @s remove {ns}.temp.eliminated
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace

execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game
execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 as @a[tag=!detached,gamemode=!spectator] at @s run function {ns}:engine/add_win
execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 as @a[tag=!detached,gamemode=!spectator] run function {path}/record_save
function {ns}:translations/common/process_end_solo_winner

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /xp_bar
	write_function(f"{path}/xp_bar", f"""
# 1000 points = 100%
scoreboard players operation #points {ns}.data = #block_party_ticks {ns}.data
function {ns}:modes/_common/xp_bar/points

scoreboard players operation #levels {ns}.data = #block_party_round {ns}.data
function {ns}:modes/_common/xp_bar/levels
""")

	# /check_movement
	write_function(f"{path}/check_movement", f"""
execute store result score #x {ns}.data run data get entity @s Pos[0] 10
execute store result score #z {ns}.data run data get entity @s Pos[2] 10
scoreboard players operation #x {ns}.data -= @s {ns}.temp.old_x
scoreboard players operation #z {ns}.data -= @s {ns}.temp.old_z
execute unless score #x {ns}.data matches 0 run scoreboard players set @s {ns}.temp.time_since_movement 0
execute unless score #z {ns}.data matches 0 run scoreboard players set @s {ns}.temp.time_since_movement 0
execute store result score @s {ns}.temp.old_x run data get entity @s Pos[0] 10
execute store result score @s {ns}.temp.old_z run data get entity @s Pos[2] 10
""")

	# /verify_regeneration
	write_function(f"{path}/verify_regeneration", f"""
# Call the regeneration function one time
function {ns}:maps/survival/block_party/regenerate

# If it's still not finished, continue looping until it is
execute if score #rg_block_party {ns}.data matches 1.. run function {path}/verify_regeneration
""")

	# /record_runner_up (executed as a player who just went out)
	write_function(f"{path}/record_runner_up", f"""
function {ns}:utils/read_profile
data modify storage {ns}:temp block_party_wave append from storage {ns}:temp profile.name
""")

	# /record_save
	write_function(f"{path}/record_save", f"""
clear @s
function {ns}:utils/read_profile
scoreboard players set #record {ns}.data 0
execute store result score #record {ns}.data run data get storage {ns}:records block_party.round
execute if score #block_party_round {ns}.data > #record {ns}.data store result storage {ns}:records block_party.round int 1 run scoreboard players get #block_party_round {ns}.data
execute if score #block_party_round {ns}.data > #record {ns}.data run data modify storage {ns}:records block_party.player set from storage {ns}:temp profile.name
execute if score #block_party_round {ns}.data > #record {ns}.data run data modify storage {ns}:records block_party.runners_up set from storage {ns}:temp block_party_wave
execute if score #block_party_round {ns}.data > #record {ns}.data as @a[tag=!detached] at @s run playsound ui.toast.challenge_complete ambient @s ~ ~ ~ 0.5
execute if score #block_party_round {ns}.data > #record {ns}.data run function {translations}/record_new with storage {ns}:records block_party
""")


	# /core/damage_cow
	write_function(f"{path}/core/damage_cow", f"""
damage @e[tag={ns}.paint_cow,limit=1] 1 arrow by @p from @p
""")

	# /core/get_block_count_loop
	write_function(f"{path}/core/get_block_count_loop", f"""
# Add block count and continue loop if not air
scoreboard players add #block_count {ns}.data 1
execute positioned ~ ~ ~1 unless block ~ ~ ~ air run function {path}/core/get_block_count_loop
""")

	# /core/give_block
	write_function(f"{path}/core/give_block", f"""
# The item and its color were resolved and checked by pick_block
execute unless data block 0 4 0 Items[0] run return run function {path}/core/pick_abort

# Give item with name
execute if score #bp_block {ns}.data matches -1 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"text":"Beige","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 0 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.white","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 1 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.orange","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 2 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.magenta","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 3 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.light_blue","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 4 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.yellow","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 5 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.lime","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 6 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.pink","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 7 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.gray","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 8 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.light_gray","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 9 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.cyan","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 10 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.purple","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 11 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.blue","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 12 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.brown","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 13 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.green","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 14 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.red","italic":false,"color":"aqua"}}
execute if score #bp_block {ns}.data matches 15 run data modify block 0 4 0 Items[0].components."minecraft:item_name" set value {{"translate":"color.minecraft.black","italic":false,"color":"aqua"}}
item replace entity @a[tag=!detached,gamemode=!spectator] hotbar.0 from block 0 4 0 container.0
item replace entity @a[tag=!detached,gamemode=!spectator] hotbar.2 from block 0 4 0 container.0
item replace entity @a[tag=!detached,gamemode=!spectator] hotbar.4 from block 0 4 0 container.0
item replace entity @a[tag=!detached,gamemode=!spectator] hotbar.6 from block 0 4 0 container.0
item replace entity @a[tag=!detached,gamemode=!spectator] hotbar.8 from block 0 4 0 container.0

# Title players

# Tellraw players
function {translations}/core_give_block


# Playsound and remove shulker box
execute as @a[tag=!detached] at @s run playsound entity.experience_orb.pickup ambient @s
setblock 0 4 0 air
""")

	# /core/paint_cow
	write_function(f"{path}/core/paint_cow", f"""
## Function executed as and at the paint cow

# Depending on the color, change the ground
execute if score #bp_block {ns}.data matches -1 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 white_terracotta replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 0 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 white_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 1 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 orange_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 2 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 magenta_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 3 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 light_blue_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 4 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 yellow_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 5 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 lime_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 6 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 pink_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 7 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 gray_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 8 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 light_gray_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 9 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 cyan_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 10 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 purple_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 11 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 blue_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 12 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 brown_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 13 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 green_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 14 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 red_concrete replace #{ns}:block_party/all
execute if score #bp_block {ns}.data matches 15 run fill ~-1.69 ~-1 ~-1.69 ~1.69 ~-1 ~1.69 black_concrete replace #{ns}:block_party/all

# Summon marker to know what players survived because of the paint cow
summon marker ~ ~ ~ {{Tags:["{ns}.paint_marker"]}}

# Kill paint cow and explode
particle explosion_emitter ~ ~ ~ 0 0 0 0 1 force
playsound {ns}:explosion block @a[tag=!detached]
kill @s
""")

	# /core/pick_random_art
	write_function(f"{path}/core/pick_random_art", f"""
## Choose the pixel art and its color (an art that cannot be played is skipped)
scoreboard players set #bp_attempts {ns}.data 0
execute unless function {path}/core/pick_block run return run function {path}/core/pick_abort



## Others
# Tellraw, Playsound, and Clear all
function {translations}/core_pick_random_art
execute as @a[tag=!detached] at @s run playsound entity.villager.ambient ambient @s
execute as @a[tag=!detached,gamemode=adventure] run function {ns}:cosmetics/hats/clear_inventory

# Play random music
execute store result score #random {ns}.data run random value 1..18
execute if score #random {ns}.data matches 1 as @a[tag=!detached] at @s run playsound music_disc.blocks record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 2 as @a[tag=!detached] at @s run playsound music_disc.cat record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 3 as @a[tag=!detached] at @s run playsound music_disc.chirp record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 4 as @a[tag=!detached] at @s run playsound music_disc.creator record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 5 as @a[tag=!detached] at @s run playsound music_disc.creator_music_box record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 6 as @a[tag=!detached] at @s run playsound music_disc.far record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 7 as @a[tag=!detached] at @s run playsound music_disc.lava_chicken record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 8 as @a[tag=!detached] at @s run playsound music_disc.mall record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 9 as @a[tag=!detached] at @s run playsound music_disc.mellohi record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 10 as @a[tag=!detached] at @s run playsound music_disc.otherside record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 11 as @a[tag=!detached] at @s run playsound music_disc.pigstep record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 12 as @a[tag=!detached] at @s run playsound music_disc.precipice record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 13 as @a[tag=!detached] at @s run playsound music_disc.relic record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 14 as @a[tag=!detached] at @s run playsound music_disc.stal record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 15 as @a[tag=!detached] at @s run playsound music_disc.strad record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 16 as @a[tag=!detached] at @s run playsound music_disc.tears record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 17 as @a[tag=!detached] at @s run playsound music_disc.wait record @s ~ ~ ~ 10000 1 1
execute if score #random {ns}.data matches 18 as @a[tag=!detached] at @s run playsound music_disc.ward record @s ~ ~ ~ 10000 1 1

# Summon a paint cow randomly (1/3 chance)
execute if predicate {ns}:chance/0.33 at @e[tag={ns}.selected_map,limit=1] run summon cow ~ ~ ~ {{CustomName:{{"text":"Gertrude","color":"yellow"}},CustomNameVisible:true,Tags:["{ns}.paint_cow","{ns}.block_party_mob"],AbsorptionAmount:2048.0f,DeathLootTable:"empty",attributes:[{{id:"max_absorption",base:2048.0}},{{id:"movement_speed",base:5.0d}}]}}

# Summon ravager (1/4 chance)
execute if predicate {ns}:chance/0.33 at @e[tag={ns}.selected_map,limit=1] run summon ravager ~ ~ ~ {{Invulnerable:true,CustomName:{{"text":"Vachette","color":"red"}},CustomNameVisible:true,Tags:["{ns}.ravager","{ns}.block_party_mob"],DeathLootTable:"empty"}}

# Spreadplayers the entities
execute as @e[tag={ns}.block_party_mob] run function {ns}:maps/spread_one_player
effect give @e[tag={ns}.ravager] slow_falling infinite 0 true
schedule function {path}/core/damage_cow 1s

# Kill marker
kill @s
""")

	# /core/pick_block (as the marker: returns 1 once a playable art and its color are chosen, fails after 10 arts in a row that cannot be played)
	palette_colors: str = "\n".join(
		f'execute if data storage {ns}:main Item{{id:"{block}"}} run scoreboard players set #bp_block {ns}.data {index - 1}'
		for index, block in enumerate(ALL))
	write_function(f"{path}/core/pick_block", f"""
scoreboard players add #bp_attempts {ns}.data 1
scoreboard players set #bp_block {ns}.data -2
scoreboard players set #bp_selected_art {ns}.data -1
scoreboard players set #bp_selected_block {ns}.data -1
scoreboard players set #block_count {ns}.data 0
data remove storage {ns}:main Item

## Choose a pixel art (if the list is empty, remade it)
scoreboard players set #art_count {ns}.data 0
execute store result score #art_count {ns}.data if data storage {ns}:maps block_party[]
execute if score #art_count {ns}.data matches 0 run function {path}/core/remake_list/main
execute unless data storage {ns}:maps block_party[0] run return run function {path}/core/pick_failed {{reason:"no pixel art found in the art list"}}
execute store result score #bp_selected_art {ns}.data run data get storage {ns}:maps block_party[0]
data remove storage {ns}:maps block_party[0]

# Teleport current marker to the selected pixel art
tp @s 4093 85 -9985
scoreboard players set #y_pos {ns}.data 85
scoreboard players operation #y_pos {ns}.data -= #bp_selected_art {ns}.data
execute store result entity @s Pos[1] double 1 run scoreboard players get #y_pos {ns}.data

# Everything read or written below must be loaded, else the commands fail silently and no color is given
execute at @s unless loaded ~ ~ ~ run return run function {path}/core/pick_failed {{reason:"the pixel art is not loaded"}}
execute at @s positioned ~ ~ ~65 unless loaded ~ ~ ~ run return run function {path}/core/pick_failed {{reason:"the palette is not loaded"}}
execute unless loaded 4093 100 -9985 run return run function {path}/core/pick_failed {{reason:"the arena is not loaded"}}
execute unless loaded 0 4 0 run return run function {path}/core/pick_failed {{reason:"the shulker box position 0 4 0 is not loaded"}}

# Clone the selected pixel art
execute store success score #bp_cloned {ns}.data at @s run clone ~ ~ ~ ~63 ~ ~63 ~ 100 ~ replace force
execute if score #bp_cloned {ns}.data matches 0 run return run function {path}/core/pick_failed {{reason:"the pixel art could not be cloned"}}

## Choose a block among the palette, which is the row of blocks next to the art, ended by air
execute at @s positioned ~ ~ ~65 unless block ~ ~ ~ air run function {path}/core/get_block_count_loop
execute if score #block_count {ns}.data matches 0 run return run function {path}/core/pick_failed {{reason:"the palette is empty"}}
scoreboard players operation #modulo_rand {ns}.data = #block_count {ns}.data
function {ns}:utils/get_random/main
scoreboard players operation #bp_selected_block {ns}.data = #random {ns}.data

# Teleport current marker to the selected block
scoreboard players set #z_pos {ns}.data -9920
scoreboard players operation #z_pos {ns}.data += #bp_selected_block {ns}.data
execute store result entity @s Pos[2] double 1 run scoreboard players get #z_pos {ns}.data

# Get the block at the current marker
setblock 0 4 0 air
setblock 0 4 0 yellow_shulker_box
execute at @s run loot insert 0 4 0 mine ~ ~ ~ diamond_pickaxe
execute unless data block 0 4 0 Items[0] run return run function {path}/core/pick_failed {{reason:"the palette block dropped nothing"}}

# Which color it is (white terracotta is -1, then the 16 concretes from 0)
data modify storage {ns}:main Item set from block 0 4 0 Items[0]
{palette_colors}
execute if score #bp_block {ns}.data matches -2 run return run function {path}/core/pick_failed {{reason:"the palette block is not one of the 17 colors"}}
return 1
""")

	# /core/pick_failed (macro: reason, tells Stoupy51 what broke, and the debuggers once 10 arts failed in a row, then tries another art)
	write_function(f"{path}/core/pick_failed", f"""
execute if score #bp_attempts {ns}.data matches 10.. run tag @a[tag=convention.debug] add {ns}.temp.bp_error
$tellraw @a[tag={ns}.temp.bp_error] ["",{{"nbt":"ParalyaError","storage":"{ns}:main","interpret":true}},{{"text":" Block Party: $(reason) (attempt ","color":"red"}},{{"score":{{"name":"#bp_attempts","objective":"{ns}.data"}},"color":"aqua"}},{{"text":", art ","color":"red"}},{{"score":{{"name":"#bp_selected_art","objective":"{ns}.data"}},"color":"aqua"}},{{"text":", palette size ","color":"red"}},{{"score":{{"name":"#block_count","objective":"{ns}.data"}},"color":"aqua"}},{{"text":", block ","color":"red"}},{{"score":{{"name":"#bp_selected_block","objective":"{ns}.data"}},"color":"aqua"}},{{"text":", dropped ","color":"red"}},{{"nbt":"Item.id","storage":"{ns}:main","color":"aqua"}},{{"text":")","color":"red"}}]
tag @a remove {ns}.temp.bp_error
execute if score #bp_attempts {ns}.data matches 10.. run return fail
return run function {path}/core/pick_block
""")

	# /core/pick_abort (no color could be given: tell everyone, then end the game)
	write_function(f"{path}/core/pick_abort", f"""
tellraw @a[tag=convention.debug] ["",{{"nbt":"ParalyaError","storage":"{ns}:main","interpret":true}},{{"text":" Block Party: no playable pixel art, the game is cancelled","color":"red"}}]
tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["\\n",{{"nbt":"ParalyaError","storage":"{ns}:main","interpret":true}},{{"text":" Impossible de choisir une couleur, la partie est annulée. Veuillez prévenir Stoupy."}}]
tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["\\n",{{"nbt":"ParalyaError","storage":"{ns}:main","interpret":true}},{{"text":" No color could be chosen, the game is cancelled. Please tell Stoupy."}}]
kill @s[type=marker]
function {ns}:engine/restart
""")

	# /core/remove_blocks
	write_function(f"{path}/core/remove_blocks", f"""
function {ns}:sounds/floor/fall

# Schedule a new round
scoreboard players set #block_party_ticks {ns}.data -160
scoreboard players add #block_party_round {ns}.data 1
data modify storage {ns}:temp block_party_wave set value []

# Switch case to remove blocks (4093 100 -9985 => 4157 100 -9921)
execute if score #bp_block {ns}.data matches -1 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_white_terracotta
execute if score #bp_block {ns}.data matches 0 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_white_concrete
execute if score #bp_block {ns}.data matches 1 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_orange
execute if score #bp_block {ns}.data matches 2 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_magenta
execute if score #bp_block {ns}.data matches 3 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_light_blue
execute if score #bp_block {ns}.data matches 4 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_yellow
execute if score #bp_block {ns}.data matches 5 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_lime
execute if score #bp_block {ns}.data matches 6 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_pink
execute if score #bp_block {ns}.data matches 7 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_gray
execute if score #bp_block {ns}.data matches 8 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_light_gray
execute if score #bp_block {ns}.data matches 9 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_cyan
execute if score #bp_block {ns}.data matches 10 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_purple
execute if score #bp_block {ns}.data matches 11 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_blue
execute if score #bp_block {ns}.data matches 12 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_brown
execute if score #bp_block {ns}.data matches 13 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_green
execute if score #bp_block {ns}.data matches 14 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_red
execute if score #bp_block {ns}.data matches 15 run fill 4093 100 -9985 4157 100 -9921 air replace #{ns}:block_party/not_black
""")

	# /core/timer_per_round
	write_function(f"{path}/core/timer_per_round", f"""
# Timer depending on rounds (Round 1: ~6s, Round 2: ~5s, Round 3: ~4s, Round 4: ~3.5s, Round 5: ~3s, Round 6: ~2.5s, Round 7: ~2.25s, Round 8: ~2.0s, Round 9: ~1.8s, Round 10: ~1.6s)
execute if score #block_party_round {ns}.data matches 1 run scoreboard players add #block_party_ticks {ns}.data 7
execute if score #block_party_round {ns}.data matches 2 run scoreboard players add #block_party_ticks {ns}.data 9
execute if score #block_party_round {ns}.data matches 3 run scoreboard players add #block_party_ticks {ns}.data 12
execute if score #block_party_round {ns}.data matches 4 run scoreboard players add #block_party_ticks {ns}.data 14
execute if score #block_party_round {ns}.data matches 5 run scoreboard players add #block_party_ticks {ns}.data 17
execute if score #block_party_round {ns}.data matches 6 run scoreboard players add #block_party_ticks {ns}.data 19
execute if score #block_party_round {ns}.data matches 7 run scoreboard players add #block_party_ticks {ns}.data 22
execute if score #block_party_round {ns}.data matches 8 run scoreboard players add #block_party_ticks {ns}.data 24
execute if score #block_party_round {ns}.data matches 9 run scoreboard players add #block_party_ticks {ns}.data 27
execute if score #block_party_round {ns}.data matches 10.. run scoreboard players add #block_party_ticks {ns}.data 29
execute if score #block_party_round {ns}.data matches 20 unless score #test_mode {ns}.data matches 1 run advancement grant @a[tag=!detached,gamemode=adventure] only {ns}:visible/24
""")

	# /core/remake_list/get_art_count_loop
	write_function(f"{path}/core/remake_list/get_art_count_loop", f"""
# Add position to the list
execute store result storage {ns}:temp input int 2 run scoreboard players get #art_count {ns}.data
data modify storage {ns}:maps block_party append from storage {ns}:temp input

# Add art count and continue loop if not air
scoreboard players add #art_count {ns}.data 1
execute positioned ~ ~-2 ~ unless block ~ ~ ~ air run function {path}/core/remake_list/get_art_count_loop
""")

	# /core/remake_list/main
	write_function(f"{path}/core/remake_list/main", f"""
# Get the number of pixel arts for the game
data modify storage {ns}:maps block_party set value []
execute positioned 4093 85 -9985 run function {path}/core/remake_list/get_art_count_loop

# Create a new list with randomized order
data modify storage {ns}:temp new set value []
function {path}/core/remake_list/shuffle

# Apply new list
data modify storage {ns}:maps block_party set from storage {ns}:temp new
""")

	# /core/remake_list/move_index  (macro function)
	write_function(f"{path}/core/remake_list/move_index", f"""
$data modify storage {ns}:temp new append from storage {ns}:maps block_party[$(index)]
$data remove storage {ns}:maps block_party[$(index)]
""")

	# /core/remake_list/shuffle
	write_function(f"{path}/core/remake_list/shuffle", f"""
# Get random
scoreboard players operation #modulo_rand {ns}.data = #art_count {ns}.data
scoreboard players remove #art_count {ns}.data 1
function {ns}:utils/get_random/main

# Move from first list to new
data modify storage {ns}:temp input set value {{index:0}}
execute store result storage {ns}:temp input.index int 1 run scoreboard players get #random {ns}.data
function {path}/core/remake_list/move_index with storage {ns}:temp input

# Continue loop
execute if data storage {ns}:maps block_party[0] run function {path}/core/remake_list/shuffle
""")

