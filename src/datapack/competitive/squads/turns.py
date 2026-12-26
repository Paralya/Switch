""" The games where one member of a group plays while the others watch through their eyes.

The watchers have the tag {ns}.watcher, and the mode leaves them out of its own players. When a turn ends, it runs squads/turns/pass,
then hands over what the player held to the one tagged {ns}.next_turn. It also writes turn/take_over, for a player who left the server.
"""
# Imports
from stewbeet import Mem, write_function

from ...maps.generation.survival import MAP_TITLE_TICKS, TRAVEL_TICKS
from ..texts import ATTACHED, as_macro, per_lang
from .absent import ABSENT_TICKS
from .definitions import SQUAD_GAMES


# Functions
def write_turns() -> None:
	write_start()
	write_pass()
	write_watch()


def write_start() -> None:
	""" Write turns/begin, which picks the first player of each group, turns/finish for a group that is done, turns/rejoin and turns/end. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads/turns"
	ours: str = f"predicate={ns}:competitive/same_group"
	write_function(f"{path}/begin", f"""
# A player who was away when the last game ended still has the tag of a ball that is over
tag {ATTACHED} remove {ns}.turns_done
scoreboard players set {ATTACHED} {ns}.competitive.turns 0
scoreboard players set {ATTACHED} {ns}.competitive.idle 0
tag {ATTACHED} add {ns}.watcher
execute as @a[tag=!detached,sort=random] run function {path}/take_first
execute as @a[tag={ns}.watcher] run gamemode spectator @s
""")
	write_function(f"{path}/take_first", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute if entity @a[tag=!detached,tag=!{ns}.watcher,{ours}] run return 0
tag @s remove {ns}.watcher
scoreboard players set @s {ns}.competitive.turns 1
""")

	# /turns/reach_player (as a watcher, before the flight that opens a game, which ends where they are)
	write_function(f"{path}/reach_player", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
tp @s @a[tag=!detached,tag=!{ns}.watcher,{ours},limit=1]
""")

	write_function(f"{path}/finish", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
tag @a[tag=!detached,{ours}] add {ns}.turns_done
""")
	write_function(f"{path}/rejoin", "\n".join(
		f'execute if data storage {ns}:main {{current_game:"{game}"}} run tag @s add {ns}.watcher' for game, rules in SQUAD_GAMES.items() if rules.takes_turns
	))
	write_function(f"{path}/end", "\n".join(f"tag @a remove {ns}.{tag}" for tag in ("watcher", "in_head", "turns_done", "next_turn", "absent")))


def write_pass() -> None:
	""" Write turns/pass, run as the player whose turn ends, which tags the present teammate who played the least and fails without one. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads/turns"
	turns: str = f"{ns}.competitive.turns"
	candidate: str = f"{ns}.competitive.candidate"
	mates: str = f"@a[tag=!detached,tag={ns}.watcher,tag=!{ns}.absent,tag=!{ns}.turns_done,predicate={ns}:competitive/same_group]"
	write_function(f"{path}/pass", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute unless entity {mates} run return fail

scoreboard players set #least {ns}.competitive 2147483647
scoreboard players operation #least {ns}.competitive < {mates} {turns}
execute as {mates} if score @s {turns} = #least {ns}.competitive run tag @s add {candidate}
tag @a[tag={candidate},sort=random,limit=1] add {ns}.next_turn
tag @a remove {candidate}

scoreboard players add @a[tag={ns}.next_turn] {turns} 1
tag @a[tag={ns}.next_turn] remove {ns}.watcher
tag @s add {ns}.watcher
title @s actionbar ""
execute if score @s {ns}.competitive.idle matches {ABSENT_TICKS}.. run function {path}/leave_out
return 1
""")

	# /turns/welcome {fr,en} (as the player whose turn begins, once they hold everything)
	title: str = per_lang("title @s title TEXT", fr={"text": "$(fr)", "color": "yellow"}, en={"text": "$(en)", "color": "yellow"})
	write_function(f"{path}/welcome", f"""
tag @s remove {ns}.next_turn
tag @s remove {ns}.in_head
scoreboard players set @s {ns}.competitive.idle 0
title @s times 0 25 5
title @s subtitle ""
{as_macro(title)}
execute at @s run playsound minecraft:block.note_block.pling ambient @s ~ ~ ~ 1 2
""")


def write_watch() -> None:
	""" Write squads/turns/tick, which keeps the watchers in the head of the teammate who plays. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads/turns"
	playing: str = f"@a[tag=!detached,tag=!{ns}.watcher,predicate={ns}:competitive/same_group"
	write_function(f"{path}/tick", f"""
# The flight that opens a game holds everyone
execute if score #game_ticks {ns}.data matches ..{MAP_TITLE_TICKS + TRAVEL_TICKS + 19} if score #entities cinemalya.data matches 1.. in {ns}:game if entity @e[type=item_display,tag=cinemalya.cinematic,distance=0..] run return 0
execute as @a[tag={ns}.absent] if predicate {ns}:presses_a_key run tag @s remove {ns}.absent
execute as @a[tag=!detached,tag={ns}.watcher] run function {path}/watch
""")
	write_function(f"{path}/watch", f"""
execute if entity @s[tag={ns}.turns_done] run return run function {path}/look_around
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute unless entity {playing}] run return run function {path}/replace
tag @s add {ns}.in_head
execute unless entity @s[gamemode=spectator] run gamemode spectator @s
spectate {playing},limit=1] @s
""")
	write_function(f"{path}/look_around", f"""
execute unless entity @s[tag={ns}.in_head] run return 0
tag @s remove {ns}.in_head
spectate
""")

	# The one who played left the server
	write_function(f"{path}/replace", f"""
tag @s remove {ns}.watcher
scoreboard players add @s {ns}.competitive.turns 1
function {path}/look_around
{chr(10).join(
	f'execute if data storage {ns}:main {{current_game:"{game}"}} run function {ns}:modes/{game}/turn/take_over' for game, rules in SQUAD_GAMES.items() if rules.takes_turns
)}
""")

