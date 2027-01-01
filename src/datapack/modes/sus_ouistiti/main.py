""" A free for all inside a giant hollow trunk, that lava fills from the bottom. """
# Imports
from stewbeet import Mem, write_function

from ...kits import Kit, KitItem
from ..emit import write_modes_calls, write_time_xp_bar

# Constants
GAME_SECONDS: int = 1080
""" Time limit, about a minute after the lava reached its last height. """
SLOW_LAVA_Y: int = 180
""" Height of lava from which it rises every 30 seconds instead of every 5. """
TOP_LAVA_Y: int = 201
""" Last height lava reaches, under the barrier ceiling. """
SPAWN_AREA: str = "12021 -3978 0 17 under 128 false"
""" spreadplayers arguments of the arrival: on the beams in the lower part of the trunk. """


# Functions
def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "sus_ouistiti"
	path: str = f"{ns}:modes/{mode}"

	write_modes_calls(mode, targets={"joined": f"{ns}:utils/classic_death"})

	# /give_items
	Kit(mode,
		items=(
			KitItem(loot=f"{ns}:i/sapphire_sword", match="diamond_sword", slot="hotbar.0",
				modify=r'{type:"minecraft:set_enchantments",enchantments:{"minecraft:knockback":2}}'),
			KitItem(item="firework_rocket", count=2, slot="hotbar.1"),
			KitItem(item="bread", count=64, slot="hotbar.8"),
			KitItem(loot=f"{ns}:i/ultimate_elytra", slot="armor.chest"),
			KitItem(loot=f"{ns}:i/ruby_boots", slot="armor.feet",
				modify=r'{type:"minecraft:set_enchantments",enchantments:{"minecraft:feather_falling":2,"minecraft:protection":2}}'),
		),
	).write(f"{path}/give_items")

	# /start
	write_function(f"{path}/start", f"""
# The trunk is restored before anyone lands in it, without the lava of the last game
execute if score #rg_sos_ouistiti {ns}.data matches 1.. run function {ns}:modes/_common/finish_regeneration {{map:"sos_ouistiti"}}
schedule clear {ns}:maps/survival/sos_ouistiti/regenerate

# Adventure, so nobody breaks the trunk
execute as @a[tag=!detached] run gamemode adventure @s
function {ns}:modes/_common/pvp_arena/start_common
# Resistance II for the whole game, and no knockback until the invincibility given by /second ends
effect give @a[tag=!detached] resistance infinite 1 true
execute as @a[tag=!detached] run attribute @s knockback_resistance base set 1
# The map's own spread would put most players near the top of the trunk
scoreboard players set #do_spreadplayers {ns}.data 0
function {ns}:maps/choose_map_for {{id:"{mode}", maps:["sos_ouistiti"]}}

gamerule minecraft:keep_inventory true
gamerule minecraft:natural_health_regeneration true
gamerule minecraft:fall_damage false

function {ns}:translations/common/pvp19_start

scoreboard players set #remaining_time {ns}.data {GAME_SECONDS + 3}
scoreboard players set #sus_ouistiti_seconds {ns}.data -3
scoreboard players set #lava_y {ns}.data 101
scoreboard players set #lava_delay {ns}.data 5
scoreboard players set #firework_delay {ns}.data 30
scoreboard players set #process_end {ns}.data 0
scoreboard objectives setdisplay list {ns}.health

scoreboard objectives add {ns}.temp.kill playerKillCount
scoreboard objectives add {ns}.temp.fireworks_used minecraft.used:minecraft.firework_rocket
scoreboard objectives add {ns}.temp.fireworks_held dummy
scoreboard objectives add {ns}.temp.height dummy
scoreboard objectives add {ns}.temp.top_seconds dummy

execute as @a[tag=!detached] run function {path}/give_items
execute in {ns}:game run spreadplayers {SPAWN_AREA} @a[tag=!detached]
# Second draw for those the lava would reach in the first seconds
execute as @a[tag=!detached] at @s if entity @s[y=101,dy=8] in {ns}:game run spreadplayers {SPAWN_AREA} @s
execute if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/gather
""")

	# /stop
	write_function(f"{path}/stop", f"""
scoreboard objectives remove {ns}.temp.kill
scoreboard objectives remove {ns}.temp.fireworks_used
scoreboard objectives remove {ns}.temp.fireworks_held
scoreboard objectives remove {ns}.temp.height
scoreboard objectives remove {ns}.temp.top_seconds
""")

	# /tick
	write_function(f"{path}/tick", f"""
# Deaths, checked for lava before the shared tick handles the ones left
function {ns}:utils/on_death_run_function {{function:"{path}/death"}}
function {ns}:modes/_common/pvp_arena/combat_tick

# A golden apple for each kill
execute as @a[tag=!detached,gamemode=adventure,scores={{{ns}.temp.kill=1..}}] run give @s golden_apple
scoreboard players remove @a[scores={{{ns}.temp.kill=1..}}] {ns}.temp.kill 1

# Never more than the two rockets of the start, even with one picked up from a dead player
execute as @a[tag=!detached,gamemode=adventure] store result score @s {ns}.temp.fireworks_held run clear @s firework_rocket 0
execute as @a[tag=!detached,gamemode=adventure,scores={{{ns}.temp.fireworks_held=3..}}] run clear @s firework_rocket 1

## End game
function {ns}:modes/_common/count_survivors
execute if score #sus_ouistiti_seconds {ns}.data matches 1.. if score #remaining_players {ns}.data matches ..1 run function {path}/process_end
execute if score #remaining_time {ns}.data matches ..0 run function {path}/process_end
""")

	# /death (as the player who just respawned)
	write_function(f"{path}/death", f"""
function {ns}:utils/classic_death
execute unless score #test_mode {ns}.data matches 1 if score @s {ns}.last_death matches ..2 at @s if block ~ ~ ~ lava run advancement grant @s only {ns}:visible/107
""")

	# /sword_kill
	write_function(f"{path}/sword_kill", f"""
advancement revoke @s only {ns}:{mode}/sword_kill
execute unless score #test_mode {ns}.data matches 1 if score #engine_state {ns}.data matches 3 if data storage {ns}:main {{current_game:"{mode}"}} run advancement grant @s only {ns}:visible/108
""")

	# /second
	write_function(f"{path}/second", f"""
scoreboard players add #sus_ouistiti_seconds {ns}.data 1
scoreboard players remove #remaining_time {ns}.data 1
function {path}/xp_bar
# The map intro holds /second back, so the 10 s of invincibility count from its first call, not from /start
execute if score #sus_ouistiti_seconds {ns}.data matches -2 run effect give @a[tag=!detached] resistance 10 255 true
execute if score #sus_ouistiti_seconds {ns}.data matches 8 as @a[tag=!detached] run attribute @s knockback_resistance base reset
execute if score #sus_ouistiti_seconds {ns}.data matches 15 run gamerule minecraft:fall_damage true

scoreboard players remove #lava_delay {ns}.data 1
execute if score #lava_delay {ns}.data matches ..0 if score #lava_y {ns}.data matches ..{TOP_LAVA_Y - 1} run function {path}/rise_lava

# A rocket every 30 s for those who hold none
scoreboard players remove #firework_delay {ns}.data 1
execute if score #firework_delay {ns}.data matches ..0 as @a[tag=!detached,gamemode=adventure,scores={{{ns}.temp.fireworks_held=0}}] run give @s firework_rocket
execute if score #firework_delay {ns}.data matches ..0 run scoreboard players set #firework_delay {ns}.data 30

execute if score #remaining_players {ns}.data matches 2.. run function {path}/highest_player

# Actionbar
function {ns}:modes/_common/compute_mins_secs
function {ns}:translations/common/actionbar_time_pvp19
""")

	# /highest_player (every second, counts how long a player has been alone above everyone)
	alive: str = "@a[tag=!detached,gamemode=adventure]"
	write_function(f"{path}/highest_player", f"""
execute as {alive} store result score @s {ns}.temp.height run data get entity @s Pos[1]
scoreboard players set #sus_ouistiti_top {ns}.data 0
scoreboard players operation #sus_ouistiti_top {ns}.data > {alive} {ns}.temp.height
scoreboard players set #sus_ouistiti_at_top {ns}.data 0
execute as {alive} if score @s {ns}.temp.height = #sus_ouistiti_top {ns}.data run scoreboard players add #sus_ouistiti_at_top {ns}.data 1

# Two players on the same block reset everyone
execute as {alive} unless score @s {ns}.temp.height = #sus_ouistiti_top {ns}.data run scoreboard players set @s {ns}.temp.top_seconds 0
execute if score #sus_ouistiti_at_top {ns}.data matches 2.. run scoreboard players set {alive} {ns}.temp.top_seconds 0
execute if score #sus_ouistiti_at_top {ns}.data matches 1 as {alive} if score @s {ns}.temp.height = #sus_ouistiti_top {ns}.data run scoreboard players add @s {ns}.temp.top_seconds 1
execute unless score #test_mode {ns}.data matches 1 run advancement grant @a[tag=!detached,gamemode=adventure,scores={{{ns}.temp.top_seconds=30..}}] only {ns}:visible/111
""")

	# /rise_lava
	write_function(f"{path}/rise_lava", f"""
scoreboard players add #lava_y {ns}.data 1
scoreboard players set #lava_delay {ns}.data 5
execute if score #lava_y {ns}.data matches {SLOW_LAVA_Y}.. run scoreboard players set #lava_delay {ns}.data 30
execute store result storage {ns}:temp sus_ouistiti.y int 1 run scoreboard players get #lava_y {ns}.data
function {path}/fill_lava with storage {ns}:temp sus_ouistiti
""")

	# /fill_lava ("strict" leaves the lava still, without the thousands of fluid ticks of a whole layer, until a block next to it changes)
	write_function(f"{path}/fill_lava", """
$fill 12001 $(y) -3998 12041 $(y) -3958 lava strict
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
function {ns}:modes/_common/process_end/winner_by_health
execute unless score #test_mode {ns}.data matches 1 if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 as @a[tag=!detached,gamemode=adventure] unless score @s {ns}.temp.fireworks_used matches 1.. run advancement grant @s only {ns}:visible/109

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /xp_bar
	write_time_xp_bar(f"{path}/xp_bar", GAME_SECONDS, "#sus_ouistiti_seconds")

