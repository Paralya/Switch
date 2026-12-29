
# Imports
import math
from itertools import pairwise

from stewbeet import Mem, write_function

from ..emit import write_modes_calls, write_time_xp_bar
from .translations import write_translations

# Constants
RELOAD_TICKS: int = 40
""" Ticks from a shot to the crossbow being loaded again. """
GAUGE_STEPS: int = 30
""" Steps of the font `mgs:gauge` of MC Guns System, whose resource pack ships with this one: an empty gauge, then one glyph a step. """
GAUGE_FIRST_CHAR: int = 0xE000
GAUGE_COLOR: str = "#c77e36"
""" Color of a reload in MC Guns System. """


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "thunder_spear"
	path: str = f"{ns}:modes/{mode}"
	translations: str = f"{path}/translations"

	# Write /calls/ and /translations/ functions
	write_modes_calls(mode, targets={"joined": f"{ns}:modes/thunder_spear/give_and_teleport"})
	write_translations()


	# /arrow_kill
	write_function(f"{path}/arrow_kill", f"""
advancement revoke @s only {ns}:thunder_spear/arrow_kill
execute unless score #test_mode {ns}.data matches 1 if score #engine_state {ns}.data matches 3 if data storage {ns}:main {{current_game:"{mode}"}} run advancement grant @s only {ns}:visible/92
""")

	# /explode_arrow
	write_function(f"{path}/explode_arrow", f"""
# Explosion damage
execute on origin run tag @s add {ns}.origin
execute as @a[tag=!detached,distance=..15] run damage @s 0.000000001 minecraft:player_explosion by @p[tag={ns}.origin]
execute on origin run tag @s remove {ns}.origin

# Summon tnt
data modify storage {ns}:temp Owner set from entity @s Owner
execute summon tnt run function {path}/on_new_tnt
playsound {ns}:explosion ambient @a[distance=..50]

# Kill the arrow
kill @s
""")

	# /give_and_teleport
	write_function(f"{path}/give_and_teleport", f"""
## Starter kit
# Effects
clear @s
effect clear @s
effect give @s speed infinite 1 true
effect give @s jump_boost infinite 4 true
effect give @s resistance 5 255 true
gamemode survival @s
scoreboard players add @s {ns}.temp.kills 0

# Give items
item replace entity @s hotbar.0 with crossbow[charged_projectiles=[{{id:"minecraft:arrow"}}]]
loot replace entity @s hotbar.1 loot grappling_hook:v1.4.0/items/normal_grappling_hook
item modify entity @s hotbar.1 {ns}:unbreakable

# Teleport player
function {ns}:maps/spread_one_player
""")

	# /on_new_tnt
	write_function(f"{path}/on_new_tnt", f"""
# Modify Owner from storage
data modify entity @s owner set from storage {ns}:temp Owner

# Modify fuse à 0s
data modify entity @s fuse set value 0s
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace

execute if score #process_end {ns}.data matches 1 run tag @a remove {ns}.winner
execute if score #process_end {ns}.data matches 1 run scoreboard players set #max {ns}.data 0
execute if score #process_end {ns}.data matches 1 run scoreboard players operation #max {ns}.data > @a[tag=!detached] {ns}.temp.kills
execute if score #process_end {ns}.data matches 1 as @a[tag=!detached] if score #max {ns}.data = @s {ns}.temp.kills run tag @s add {ns}.winner
execute if score #process_end {ns}.data matches 1 as @a[tag=!detached,tag={ns}.winner] at @s run function {ns}:engine/add_win
execute if score #process_end {ns}.data matches 1 store result score #remaining_players {ns}.data if entity @a[tag=!detached,tag={ns}.winner]
execute unless score #squads {ns}.competitive matches 1 run function {translations}/process_end
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:utils/classic_death
execute if score #process_end {ns}.data matches 1 run tag @a remove {ns}.winner
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /reload
	empty: str = "crossbow[!custom_data,charged_projectiles=[]]"
	load: str = "\n".join(
		f"execute if score @s {ns}.temp.reload matches {RELOAD_TICKS}.. if items entity @s {slot} {empty} "
		f'run item replace entity @s {slot} with crossbow[charged_projectiles=[{{id:"minecraft:arrow"}}]]'
		for slot in ("hotbar.0", "hotbar.1", "weapon.offhand")
	)
	ticks_to_reach: list[int] = [math.ceil(step * RELOAD_TICKS / GAUGE_STEPS) for step in range(GAUGE_STEPS + 1)]
	gauge: str = "\n".join(
		f"execute if score @s {ns}.temp.reload matches {first if step else ''}..{following - 1} run return run title @s actionbar "
		f'{{"text":"{chr(GAUGE_FIRST_CHAR + step)}","font":"mgs:gauge","color":"{GAUGE_COLOR}","shadow_color":0}}'
		for step, (first, following) in enumerate(pairwise(ticks_to_reach))
	)
	write_function(f"{path}/reload", f"""
scoreboard players set #empty {ns}.data 0
execute if items entity @s container.* {empty} run scoreboard players set #empty {ns}.data 1
execute if items entity @s weapon.offhand {empty} run scoreboard players set #empty {ns}.data 1

# Take the gauge off as soon as the crossbow is loaded
execute if score #empty {ns}.data matches 0 if score @s {ns}.temp.reload matches 1.. run title @s actionbar ""
execute if score #empty {ns}.data matches 0 run return run scoreboard players set @s {ns}.temp.reload 0

scoreboard players add @s {ns}.temp.reload 1
{load}
{gauge}
""")

	# /second
	write_function(f"{path}/second", f"""
# Classic timer
scoreboard players add #thunder_spear_seconds {ns}.data 1
scoreboard players remove #remaining_time {ns}.data 1

# XP bar
execute if score #thunder_spear_seconds {ns}.data matches 0.. run function {path}/xp_bar
function {translations}/second
execute if score #thunder_spear_seconds {ns}.data matches 0 run function {ns}:sounds/countdown/go
""")

	# /start
	write_function(f"{path}/start", f"""
execute as @a[tag=!detached] run gamemode survival @s
effect give @a[tag=!detached] blindness 5 255 true
effect give @a[tag=!detached] weakness 5 255 true
effect give @a[tag=!detached] saturation 5 255 true
effect give @a[tag=!detached] resistance 5 255 true
function {ns}:utils/set_dynamic_time

## Téléportation des joueurs
scoreboard players set #do_spreadplayers {ns}.data 1
function {ns}:maps/choose_map_for {{id:"thunder_spear", maps:["adraik_big_ball","vilarles_castillo","zonweeb_highschool","stardust_pvp_zone","sudoku_craft"]}}
execute as @a[tag=!detached] run function {path}/give_and_teleport

gamerule minecraft:keep_inventory true
gamerule minecraft:fall_damage false

scoreboard players set #thunder_spear_seconds {ns}.data -1
scoreboard players set #thunder_spear_ticks {ns}.data 0
scoreboard players set #remaining_time {ns}.data 151
scoreboard players set #process_end {ns}.data 0
scoreboard objectives add {ns}.temp.reload dummy
scoreboard objectives add {ns}.temp.kills playerKillCount {{"text":"Killed players","color":"red"}}
scoreboard objectives setdisplay sidebar {ns}.temp.kills
scoreboard objectives setdisplay list {ns}.health
scoreboard players set @a[tag=!detached] {ns}.temp.kills 0
""")

	# /stop
	write_function(f"{path}/stop", f"""
scoreboard objectives remove {ns}.temp.reload
scoreboard objectives remove {ns}.temp.kills
""")

	# /tick (brace-heavy: plain string)
	write_function(f"{path}/tick", f"""
## Death system
scoreboard players add #thunder_spear_ticks {ns}.data 1
function {ns}:utils/on_death_run_function {{function:"{ns}:modes/thunder_spear/give_and_teleport"}}

# Summon tnt to arrows on ground and remove them & Modify arrow damage & Kill all items
execute as @e[type=arrow,nbt={{inGround:1b}}] at @s run function {ns}:modes/thunder_spear/explode_arrow
execute as @e[type=arrow,nbt=!{{weapon:{{components:{{"minecraft:custom_data":{{grappling_hook:1b}}}}}}}}] run data modify entity @s damage set value 100.0d
execute as @e[type=arrow,nbt={{weapon:{{components:{{"minecraft:custom_data":{{grappling_hook:1b}}}}}}}}] run data modify entity @s damage set value 0.0d
kill @e[type=item,distance=0..]

# Auto reload system
item replace entity @a[tag=!detached] inventory.0 with arrow 1
execute as @a[tag=!detached,gamemode=survival] run function {path}/reload

# Keep reloading the grappling hook
execute as @a[tag=!detached] if items entity @s weapon.offhand *[custom_data~{{grappling_hook:1b}}] run item modify entity @s weapon.offhand {{"type":"minecraft:set_components","components":{{"minecraft:charged_projectiles":[{{"id":"minecraft:arrow"}}]}}}}
execute as @a[tag=!detached] if items entity @s weapon.mainhand *[custom_data~{{grappling_hook:1b}}] run item modify entity @s weapon.mainhand {{"type":"minecraft:set_components","components":{{"minecraft:charged_projectiles":[{{"id":"minecraft:arrow"}}]}}}}

# Advancement, for the kills of a single player
execute unless score #test_mode {ns}.data matches 1 unless score #squads {ns}.competitive matches 1 run advancement grant @a[scores={{{ns}.temp.kills=10..}}] only {ns}:visible/67

## End game
execute if score #remaining_time {ns}.data matches ..0 run function {ns}:modes/thunder_spear/process_end
""")

	# /xp_bar
	write_time_xp_bar(f"{path}/xp_bar", 150, "#thunder_spear_seconds")

