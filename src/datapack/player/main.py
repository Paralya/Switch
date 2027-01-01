
# Imports
from stewbeet import Mem, write_function

from ...resource_pack.lobby_gui import PARTS as OVERLAY_PARTS
from ...resource_pack.welcome.effects import WAKE_EFFECT
from ..sounds.kill import write_kill_sound
from ..suggestions.main import BOOK_SLOT
from .game_left import write_game_left
from .jump_timer import write_jump_timer_functions
from .jumps import LOBBY_ITEMS
from .layout import write_layout_functions
from .practice import write_practice_functions
from .stats_storage import write_stats_storage
from .tick_detach import write_tick_detach
from .translations import write_translations
from .trigger_attach import write_trigger_attach
from .trigger_coupdetat import write_trigger_coupdetat
from .trigger_rating import write_trigger_rating
from .trigger_stats import write_trigger_stats
from .trigger_succes import write_trigger_succes
from .triggers import write_triggers
from .tutorial import write_tutorial
from .username_change import write_username_change

# Constants
EASTER_EGGS: dict[str, str] = {
	"cc_001001": "Coucou, tu veux voir ma 01001100 ?",
	"pi": "3.141592653589793238462643383279...",
	"ping": "Ping",
	"pong": "Pong",
	"42": "42",
	"ayjaraQ": "ayjaraQ",
	"luxium": "Luxium",
	"friends_cube": "Friends Cube",
}
""" Egg hidden in the lobby -> what it answers. """

HINT_SLOT: str = "hotbar.8"
INVENTORY_HINT: tuple[tuple[str, ...], ...] = (
	("Ouvrez votre inventaire", "Cliquez sur l'étoile d'un jump pour y aller", "et y réapparaître à chaque chute", "Le Practice Mode s'active aussi là"),
	("Open your inventory", "Click the star of a jump to go there", "and to respawn there after each fall", "The Practice Mode is enabled there too"),
)
""" Name and lore of the paper of the lobby hotbar, per {ns}.lang score. """


def main() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:player"
	write_translations()
	write_game_left()
	write_kill_sound()
	write_practice_functions()
	write_jump_timer_functions()
	write_layout_functions()

	# /detached_action_bar
	write_function(f"{path}/detached_action_bar", f"""
# Get the number of players in-game and stop if no players are found
execute store result score #players_in_game {ns}.data if entity @a[tag=!detached]
execute if score #players_in_game {ns}.data matches 0 run return fail
execute if score #ceremony_active {ns}.data matches 1 run return fail

# Title action bar
execute if score #engine_state {ns}.data matches 3 run function {path}/game_left/main with storage {ns}:main
function {ns}:player/translations/detached_action_bar
""")

	egg_answers: str = "\n".join(
		f"""execute if data storage {ns}:temp {{easter_egg:"{ns}.easter_egg.{egg}"}} run tellraw @s {{"text":"{answer}","color":"gold"}}"""
		for egg, answer in EASTER_EGGS.items()
	)

	# /easter_egg The signs of the lobby call it with the tag of their egg
	write_function(f"{path}/easter_egg", f"""
$execute store success score #new_egg {ns}.data run tag @s add $(tag)
execute if score #new_egg {ns}.data matches 1 run scoreboard players add @s {ns}.lobby_easter_egg_counter 1

$data modify storage {ns}:temp easter_egg set value "$(tag)"
{egg_answers}

function {ns}:player/translations/easter_egg
execute if score @s {ns}.lobby_easter_egg_counter matches 8 run advancement grant @s only {ns}:visible/83
""")

	# /easter_egg_give
	write_function(f"{path}/easter_egg_give", rf"""
give @s oak_sign[item_name={{"text":"Coucou tu veux voir ma"}},block_entity_data={{"id": "minecraft:sign",allow_op_features:true,front_text:{{messages:[{{"text":""}},{{"text":"Coucou","click_event":{{"action":"run_command","command":"function {ns}:player/easter_egg {{tag:\"{ns}.easter_egg.cc_001001\"}}"}}}},{{"text":"tu veux voir ma"}},{{"text":"000101"}}]}}}}]
give @s oak_sign[item_name={{"text":"3.141592 - pi"}},block_entity_data={{"id": "minecraft:sign",allow_op_features:true,front_text:{{messages:[{{"text":""}},{{"text":"3.141592...","click_event":{{"action":"run_command","command":"function {ns}:player/easter_egg {{tag:\"{ns}.easter_egg.pi\"}}"}}}},{{"text":""}},{{"text":""}}]}}}}]
give @s oak_sign[item_name={{"text":"Ping - Pong"}},block_entity_data={{"id": "minecraft:sign",allow_op_features:true,front_text:{{messages:[{{"text":""}},{{"text":"Pong","click_event":{{"action":"run_command","command":"function {ns}:player/easter_egg {{tag:\"{ns}.easter_egg.ping\"}}"}}}},{{"text":""}},{{"text":""}}]}}}}]
give @s oak_sign[item_name={{"text":"Pong - Ping"}},block_entity_data={{"id": "minecraft:sign",allow_op_features:true,front_text:{{messages:[{{"text":""}},{{"text":"Ping","click_event":{{"action":"run_command","command":"function {ns}:player/easter_egg {{tag:\"{ns}.easter_egg.pong\"}}"}}}},{{"text":""}},{{"text":""}}]}}}}]
give @s oak_sign[item_name={{"text":"42 - La réponse à la vie"}},block_entity_data={{"id": "minecraft:sign",allow_op_features:true,front_text:{{messages:[{{"text":""}},{{"text":"La réponse à la","click_event":{{"action":"run_command","command":"function {ns}:player/easter_egg {{tag:\"{ns}.easter_egg.42\"}}"}}}},{{"text":"vie"}},{{"text":""}}]}}}}]
give @s oak_sign[item_name={{"text":"ayjaraQ - A long time ago"}},block_entity_data={{"id": "minecraft:sign",allow_op_features:true,front_text:{{messages:[{{"text":""}},{{"text":"A long time ago","click_event":{{"action":"run_command","command":"function {ns}:player/easter_egg {{tag:\"{ns}.easter_egg.ayjaraQ\"}}"}}}},{{"text":""}},{{"text":""}}]}}}}]
give @s oak_sign[item_name={{"text":"Luxium - in a galaxy,"}},block_entity_data={{"id": "minecraft:sign",allow_op_features:true,front_text:{{messages:[{{"text":""}},{{"text":"in a galaxy,","click_event":{{"action":"run_command","command":"function {ns}:player/easter_egg {{tag:\"{ns}.easter_egg.luxium\"}}"}}}},{{"text":""}},{{"text":""}}]}}}}]
give @s oak_sign[item_name={{"text":"Friends Cube - far away"}},block_entity_data={{"id": "minecraft:sign",allow_op_features:true,front_text:{{messages:[{{"text":""}},{{"text":"far away","click_event":{{"action":"run_command","command":"function {ns}:player/easter_egg {{tag:\"{ns}.easter_egg.friends_cube\"}}"}}}},{{"text":""}},{{"text":""}}]}}}}]
""")

	# /joined
	write_function(f"{path}/joined", f"""
execute unless score #squads {ns}.competitive matches 1 run tag @s remove {ns}.watcher
# engine/stop only reaches the players online: a winner who had left would take the title of a later game
tag @s remove {ns}.end_winner
# A player who left during a prestige ceremony comes back in the middle of its stage: the rest runs from where they were before it
execute if entity @s[tag={ns}.prestige.viewer] run return run function {ns}:prestige/ceremony/viewer/rejoin

# Before the effects are taken off, which also takes off the tag
execute if entity @s[tag={ns}.in_map_intro] if score #engine_state {ns}.data matches 3 if score @s {ns}.last_total_games = total_games {ns}.last_total_games run function {ns}:maps/intro_spot/rejoin

# A post effect is saved with the player, so leaving during a card or a game would bring it back
function {ns}:engine/launch_game/intro/remove
function {ns}:engine/role_card/remove
function {ns}:engine/ambiance/remove
posteffect remove @s {ns}:{WAKE_EFFECT}
execute if entity @s[tag={ns}.competitive.viewer] run function {ns}:competitive/ceremony/leave
execute if entity @s[tag={ns}.competitive.in_shop] run function {ns}:competitive/stalls/leave

# Add 0 to every shop score
function {ns}:shop/initialize_shop_scores

# Check if new username
function {ns}:player/username_change/check

# Update advancements just in case
function {ns}:modes/infected/advancements/maxed_upgrades
function {ns}:modes/sheepwars/advancements/maxed_upgrades
execute if entity @s[advancements={{{ns}:tutorial=true,{ns}:a_switch=false}}] run function {ns}:player/tutorial/grant_root
function {ns}:advancements/update_percentages
function {ns}:community/grant

# Update player storage
function {ns}:player/update_stats_storage/main
function {ns}:stats/async/sort_player_stats

# On détecte si c'est une reconnexion ou non
scoreboard players set #reconnect {ns}.data 0
execute if score @s {ns}.last_total_games = total_games {ns}.last_total_games run scoreboard players set #reconnect {ns}.data 1

# Si ce n'est pas une reconnexion, on reset ses attributs
execute if score #reconnect {ns}.data matches 0 run function {ns}:utils/reset_attributes

# A match of MC Guns System that ended without this player, whose reset would undo what the running game gives them
execute if score @s mgs.mp.in_game matches 1 unless score #cod_playing {ns}.data matches 1 run function #mgs:multiplayer/host/leave

# Si le joueur n'a pas joué depuis plus de 600 secondes, on le détache
scoreboard players operation @s {ns}.reconnect -= #score {ns}.reconnect
execute if score #state {ns}.competitive matches 1.. if score @s {ns}.competitive.group matches 1.. run scoreboard players set @s {ns}.reconnect 0
execute if score @s[tag=!detached] {ns}.reconnect matches -600.. run function {ns}:player/make_join
function {ns}:player/translations/joined
execute unless score @s {ns}.reconnect matches -600.. run function {ns}:player/trigger/detach/main

# A lobby inventory saved by another datapack version gets the current jump items
execute if items entity @s[tag=detached] inventory.* *[custom_data~{{"{ns}":{{"jump":true}}}}] run function {ns}:player/setup_lobby_jumps

# Prevent calling this function again
scoreboard players operation @s {ns}.reconnect = #score {ns}.reconnect
""")

	# /kill_out_of_map
	write_function(f"{path}/kill_out_of_map", f"""
# The maps of MC Guns System have barriers under their floors, and it watches their bounds itself
execute if dimension mgs:multiplayer run return 0

function {ns}:player/translations/kill_out_of_map
tp @s ~ ~1 ~
kill @s
""")

	# /make_join
	write_function(f"{path}/make_join", f"""
execute if score #state {ns}.competitive matches 2.. unless score @s {ns}.competitive.group matches 1.. run return run function {ns}:competitive/spectate
execute if score #state {ns}.competitive matches 1.. unless score #engine_state {ns}.data matches 3 run return run function {ns}:competitive/arrive

# Selon l'état du jeu, on exécute les fonctions correspondantes
scoreboard players add @s {ns}.alive 0
execute if score #engine_state {ns}.data matches 2 run function {ns}:engine/voting_time/player_join
execute if score #engine_state {ns}.data matches 3 run function {ns}:engine/signals/joined
execute unless score #engine_state {ns}.data matches 2..3 unless score #ceremony_active {ns}.data matches 1 run function {ns}:player/trigger/detach/basic_stuff
""")

	# /set_id
	write_function(f"{path}/set_id", f"""
scoreboard players add #next_id {ns}.id 1
scoreboard players operation @s {ns}.id = #next_id {ns}.id
scoreboard players add #players {ns}.community 1

# Update player stats
function {ns}:stats/util_update_player

# Launch tutorial
function {ns}:player/tutorial/start
""")

	# /restore_lobby_gui: a piece leaves its slot to the cursor, the hotbar or the ground, and `clear` also empties the cursor
	# Each `clear` or `item replace` on a player fires inventory_changed at once: {ns}.lobby_setup keeps this function from running again mid-write
	in_place: str = " ".join(f'if items entity @s inventory.{part.slot} *[item_model="{ns}:gui/{name}"]' for name, part in OVERLAY_PARTS.items())
	write_function(f"{path}/restore_lobby_gui", f"""
execute {in_place} if items entity @s {HINT_SLOT} *[custom_data~{{"{ns}":{{"lobby_hint":true}}}}] if items entity @s {BOOK_SLOT} *[custom_data~{{"{ns}":{{"suggestion":true}}}}] run return 0
execute unless items entity @s inventory.* *[custom_data~{{"{ns}":{{"jump":true}}}}] run return 0

tag @s add {ns}.lobby_setup
clear @s *[custom_data~{{"{ns}":{{"lobby_gui":true}}}}]
execute as @e[type=item,distance=..4] if items entity @s contents *[custom_data~{{"{ns}":{{"lobby_gui":true}}}}] run kill @s
function {ns}:player/setup_lobby_inventory
""")

	# /setup_lobby_jumps: safe to call at any time, since rewriting an unchanged jump item fires no inventory_changed
	jump_lines: str = "\n".join(
		f'item replace entity @s[advancements={{{ns}:visible/jump_{key}={done}}}] inventory.{slot} with {item}[item_name={{"text":"{name}","color":"{color}"}},lore=[{{"text":"by {authors}","color":"gray","italic":false}}],item_model="{ns}:jump/{key}_{state}",custom_data={{"{ns}":{{"jump":true,"jump_{key}":true}}}},tooltip_style="{style}"]'
		for key, slot, item, name, color, authors in LOBBY_ITEMS
		for done, state, style in (("false", "todo", "failure"), ("true", "done", "success"))
	)
	hint_lines: str = "\n".join(
		f'item replace entity @s[scores={{{ns}.lang={lang}}}] {HINT_SLOT} with paper[item_name={{"text":"{name} (","color":"yellow","extra":[{{"keybind":"key.inventory"}},")"]}},lore=[{", ".join(f"""{{"text":"{line}","color":"white","italic":false}}""" for line in lore)}],tooltip_display={{split_lines:false}},custom_data={{"{ns}":{{"lobby_gui":true,"lobby_hint":true}}}}]'
		for lang, (name, *lore) in enumerate(INVENTORY_HINT)
	)
	write_function(f"{path}/setup_lobby_jumps", f"{jump_lines}\n{hint_lines}\nfunction {ns}:suggestions/give")
	write_function(f"{ns}:load", f"""
# Lobby inventories saved by another datapack version get the current jump items
execute as @a[tag=detached] if items entity @s inventory.* *[custom_data~{{"{ns}":{{"jump":true}}}}] run function {ns}:player/setup_lobby_jumps
""")

	# /setup_lobby_inventory
	overlay_lines: str = "\n".join(
		f'item replace entity @s inventory.{part.slot} with paper[item_model="{ns}:gui/{name}",max_stack_size=1,tooltip_display={{hide_tooltip:true}},custom_data={{"{ns}":{{"lobby_gui":true}}}}]'
		for name, part in OVERLAY_PARTS.items()
	)
	write_function(f"{path}/setup_lobby_inventory", f"""
tag @s add {ns}.lobby_setup

function {ns}:player/setup_lobby_jumps

# Overlay drawn over the whole inventory screen and the effects sidebar (see src/resource_pack/lobby_gui.py)
{overlay_lines}

# Practice mode items (toggle + action items if enabled)
function {ns}:player/practice/give_items

tag @s remove {ns}.lobby_setup
""")

	# /tick
	write_function(f"{path}/tick", f"""
# Check if new username
execute unless score @s {ns}.reconnect = #score {ns}.reconnect run function {ns}:player/username_change/check

# A new player chooses their language, then travels through the maps before the tutorial
execute unless score @s {ns}.lang matches 0.. run return run function {ns}:welcome/player

# Handle player trigger inputs
function {ns}:player/trigger/main

# Set player id
execute unless score @s {ns}.id matches 1.. run function {ns}:player/set_id

# Check if player reconnected
execute unless score @s {ns}.reconnect = #score {ns}.reconnect run function {ns}:player/joined
scoreboard players operation @s {ns}.last_total_games = total_games {ns}.last_total_games

# 1 money per kill
execute if score @s {ns}.kill matches 1.. run scoreboard players operation #add {ns}.money = @s {ns}.kill
execute if score @s {ns}.kill matches 1.. run function {ns}:engine/gain_money
execute if score @s {ns}.kill matches 1.. at @s run function {ns}:sounds/kill
execute if score @s {ns}.kill matches 1.. run scoreboard players operation #kills {ns}.community += @s {ns}.kill
execute if score @s {ns}.kill matches 1.. run scoreboard players reset @s {ns}.kill

# The audience of a prestige ceremony floats above the lobby, whose displays wake up when it is counted there
execute if entity @s[tag={ns}.prestige.seated] run return run scoreboard players add #players_in_lobby {ns}.data 1

# Detach tick at spawn
execute if dimension minecraft:overworld if entity @s[tag=detached,x=0,y=69,z=0,distance=..200] run function {ns}:player/tick_detach

# Noteblock
execute at @s if score @s {ns}.music.progress matches 1.. run function {ns}:music/player_tick

# Learn where the player moved the items of their kit
execute if entity @s[tag={ns}.layout.dirty] run function {ns}:player/layout/tick
""")

	write_tick_detach()

	write_trigger_attach()

	write_trigger_coupdetat()

	write_triggers()

	write_trigger_rating()

	write_trigger_stats()

	write_trigger_succes()

	write_tutorial()

	write_stats_storage()

	write_username_change()

