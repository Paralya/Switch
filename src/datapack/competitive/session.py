""" The life of a session, in the score #state {ns}.competitive: 0 none, 1 groups forming on the map, 2 playing, 3 final ranking on the board.

Between two games every member stands on the map in adventure, where the vote takes place.
"""
# Imports
from stewbeet import Mem, write_function

from .definitions import ARRIVAL, PODIUM, PODIUM_SPOTS, PODIUM_Z, Trigger
from .groups import GROUP_SCORES
from .texts import ATTACHED, chat_button, dumps, tell

# Constants
QUARTER_MULTIPLIERS: tuple[int, ...] = (100, 110, 125, 150)
""" Percents applied to the points of a game, by the quarter of the session it starts in. """

ARRIVAL_AREA: str = "0 11 1 4 under 104 false"
""" spreadplayers arguments of the arrival, below the roof. """


# Functions
def write_session() -> None:
	write_opening()
	write_places()
	write_intermission()
	write_ending()


def write_opening() -> None:
	""" Write open, which gathers the players on the map, and launch, which starts the clock. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	error: dict[str, object] = {"nbt": "ParalyaError", "storage": f"{ns}:main", "interpret": True}
	missing: tuple[str, str] = (
		"La map de la session n'est pas là : redémarrez le serveur pour créer sa dimension, puis collez la schématique en 0 101 0.",
		"The map of the session is missing: restart the server to create its dimension, then paste the schematic at 0 101 0.",
	)
	join: tuple[str, str] = ("Une session compétitive se prépare ! ", "A competitive session is being prepared! ")

	def join_button(label: str, hover: str) -> dict[str, object]:
		return {
			"text": f"[{label}]", "color": "green", "click_event": {"action": "run_command", "command": f"/trigger {ns}.trigger.attach"},
			"hover_event": {"action": "show_text", "value": hover},
		}

	write_function(f"{path}/open", f"""
execute if score #state {ns}.competitive matches 1.. run return fail

# A dimension that does not exist yet makes the command fail, which counts as a missing map
execute in {ns}:competitive run forceload add -16 -48 15 15
execute in {ns}:competitive run forceload add 16 -16 63 15
scoreboard players set #pasted {ns}.competitive 0
execute store success score #pasted {ns}.competitive in {ns}:competitive unless block 0 100 11 air
execute if score #pasted {ns}.competitive matches 0 run dialog clear @s
execute if score #pasted {ns}.competitive matches 0 run return run function {path}/missing_map

# End the current game or vote
execute in {ns}:game run function {ns}:engine/disable
scoreboard players set #state {ns}.competitive 1
scoreboard players set #engine_state {ns}.data 1

data modify storage {ns}:competitive members set value []
scoreboard players reset * {ns}.competitive.group
{chr(10).join(f"scoreboard players reset * {ns}.competitive.{name}" for name in GROUP_SCORES)}
scoreboard players reset * {ns}.competitive.game
scoreboard players reset * {ns}.competitive.ask
scoreboard players reset * {ns}.competitive.ask_ticks
data modify storage {ns}:competitive refusals set value []
function {path}/config/read
execute in {ns}:competitive run gamerule minecraft:pvp false
execute in {ns}:competitive run gamerule minecraft:fall_damage false
execute in {ns}:competitive run gamerule minecraft:mob_griefing false
execute in {ns}:competitive run gamerule minecraft:immediate_respawn true
execute in {ns}:competitive run gamerule minecraft:spawn_mobs false
execute in {ns}:competitive run gamerule minecraft:send_command_feedback false
execute in {ns}:competitive run gamerule minecraft:random_tick_speed 0
function {path}/board/build
function {path}/shop/prices/reset
execute in {ns}:competitive run function {path}/stalls/build
function {path}/banners/update

execute as {ATTACHED} run function {path}/arrive
execute if entity @s[tag=detached] run function {ns}:player/trigger/attach/real_attach
{tell("@a[tag=detached]", [join[0], join_button("Rejoindre", "Aller sur la map de la session")], [join[1], join_button("Join", "Go to the map of the session")])}
dialog clear @s
{tell("@s", ["Quand tout le monde est là : ", chat_button("Menu", Trigger.HOME, "Ouvrir le menu de la session")], ["Once everyone is here: ", chat_button("Menu", Trigger.HOME, "Open the menu of the session")])}
""")
	write_function(f"{path}/missing_map", "\n".join(
		f"tellraw @s[scores={{{ns}.lang={score}}}] {dumps([error, f' {text}'])}" for score, text in enumerate(missing)
	))

	write_function(f"{path}/launch", f"""
execute unless score #state {ns}.competitive matches 1 run return fail
execute unless entity {ATTACHED} run return fail
function {path}/group/complete
dialog clear {ATTACHED}

scoreboard players set #state {ns}.competitive 2
scoreboard players set #game {ns}.competitive 0
scoreboard players set #results {ns}.competitive 0
scoreboard players set #captured {ns}.competitive 1
scoreboard players set #last_game {ns}.competitive 0
data remove storage {ns}:competitive last
data modify storage {ns}:competitive seen set value {{}}
stopwatch create {ns}:competitive
stopwatch restart {ns}:competitive
execute as {ATTACHED} at @s run playsound minecraft:item.goat_horn.sound.0 ambient @s
function {path}/intermission
""")


def write_places() -> None:
	""" Write how a player reaches the map, and what the ones outside the session see. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	outside: tuple[str, str] = (
		"Une session compétitive est en cours, vous la regardez en spectateur. Un organisateur peut vous y ajouter.",
		"A competitive session is running, you are watching it as a spectator. An organizer can add you to it.",
	)
	write_function(f"{path}/arrive", f"""
execute if entity @s[tag={ns}.competitive.viewer] run function {path}/ceremony/leave
execute if score #finale_active {ns}.data matches 1 run return run function {path}/ceremony/join
function #cinemalya:v1/stop {{with:{{restore:false}}}}
clear @s
effect clear @s
gamemode adventure @s
effect give @s saturation infinite 0 true
effect give @s resistance infinite 4 true
execute in {ns}:competitive run spawnpoint @s 0 101 11
function {path}/to_arrival
execute if score #state {ns}.competitive matches 1 run function {path}/banners/propose
execute if score #engine_state {ns}.data matches 2 if score #voting_timer {ns}.data matches 1.. run function {ns}:engine/voting_time/message
""")
	write_function(f"{path}/to_arrival", f"""
execute in {ns}:competitive run tp @s {ARRIVAL} 180 0
execute in {ns}:competitive run spreadplayers {ARRIVAL_AREA} @s
execute at @s run tp @s ~ ~ ~ 180 0
""")
	write_function(f"{path}/spectate", f"""
function {ns}:player/practice/disable
tag @s add detached
tag @s add {ns}.competitive.spectator
clear @s
gamemode spectator @s
execute in {ns}:competitive run tp @s {ARRIVAL} 180 0
tp @s @r[tag=!detached]
{tell("@s", [outside[0]], [outside[1]])}
""")

	write_function(f"{path}/tick", f"""
execute if score #finale_active {ns}.data matches 1 run function {path}/ceremony/main
execute in {ns}:competitive as @a[tag=!detached,gamemode=adventure,x=-300,y=-64,z=-300,dx=600,dy=70,dz=600] run function {path}/to_arrival
execute if score #state {ns}.competitive matches 1 run function {path}/banners/tick
execute if score #state {ns}.competitive matches 1 as @a[tag=!detached,scores={{{ns}.competitive.ask_ticks=1..}}] run function {path}/request/wait
execute if score #state {ns}.competitive matches 2 if score #engine_state {ns}.data matches 2 run function {path}/vote/tick
execute if score #state {ns}.competitive matches 1.. run function {path}/stalls/tick
""")

	# Engine hook: run in place of engine/start, with the engine stopped
	write_function(f"{path}/engine_start", f"""
execute if score #state {ns}.competitive matches 2 run return run function {path}/intermission
scoreboard players set #engine_state {ns}.data 1
execute as {ATTACHED} run function {path}/arrive
""")


def write_intermission() -> None:
	""" Write the return to the map between two games, and the clock of the session. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	write_function(f"{path}/intermission", f"""
gamerule minecraft:send_command_feedback false
scoreboard players set #engine_state {ns}.data 2
scoreboard players set #voting_timer {ns}.data -1
execute as @a[tag={ns}.competitive.waiting] run function {path}/end_wait
execute as {ATTACHED} run function {path}/arrive

function {path}/clock
execute if score #results {ns}.competitive matches 1 as @a[tag=!detached,tag={ns}.competitive.player] if score @s {ns}.competitive.game = #game {ns}.competitive run function {path}/points/report
scoreboard players set #results {ns}.competitive 0
execute if score #left {ns}.competitive matches ..0 run return run function {path}/finish
execute if score #last_game {ns}.competitive matches 1 run return run function {path}/finish

function {path}/board/build
function {path}/vote/start
""")
	write_function(f"{path}/end_wait", f"""
tag @s remove {ns}.competitive.waiting
function {ns}:player/trigger/attach/real_attach
""")

	# /clock: #left in seconds, the #multiplier of the next game in percents, written in storage factor, and whether the ranking is #hidden
	quarters: str = "\n".join(
		f"execute if score #quarter {ns}.competitive matches {quarter}.. run scoreboard players set #multiplier {ns}.competitive {percent}\n"
		f'execute if score #quarter {ns}.competitive matches {quarter}.. run data modify storage {ns}:competitive factor set value "{percent / 100:g}"'
		for quarter, percent in enumerate(QUARTER_MULTIPLIERS)
	)
	write_function(f"{path}/clock", f"""
scoreboard players operation #total {ns}.competitive = #duration {ns}.competitive
scoreboard players operation #total {ns}.competitive *= #60 {ns}.data
execute store result score #elapsed {ns}.competitive run stopwatch query {ns}:competitive 1
scoreboard players operation #left {ns}.competitive = #total {ns}.competitive
scoreboard players operation #left {ns}.competitive -= #elapsed {ns}.competitive

scoreboard players operation #quarter {ns}.competitive = #elapsed {ns}.competitive
scoreboard players operation #quarter {ns}.competitive *= #4 {ns}.data
scoreboard players operation #quarter {ns}.competitive /= #total {ns}.competitive
{quarters}

# The last hour hides the ranking, or the last third of a session shorter than three hours
scoreboard players operation #hide_at {ns}.competitive = #total {ns}.competitive
scoreboard players operation #hide_at {ns}.competitive /= #3 {ns}.data
scoreboard players operation #hide_at {ns}.competitive < #3600 {ns}.data
scoreboard players set #hidden {ns}.competitive 0
execute if score #left {ns}.competitive <= #hide_at {ns}.competitive run scoreboard players set #hidden {ns}.competitive 1

scoreboard players operation #minutes {ns}.competitive = #left {ns}.competitive
scoreboard players operation #minutes {ns}.competitive /= #60 {ns}.data
scoreboard players operation #hours {ns}.competitive = #minutes {ns}.competitive
scoreboard players operation #hours {ns}.competitive /= #60 {ns}.data
scoreboard players operation #minutes {ns}.competitive %= #60 {ns}.data
""")


def write_ending() -> None:
	""" Write the final ranking, the early end and the return to the normal games. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	write_function(f"{path}/finish", f"""
scoreboard players set #state {ns}.competitive 3
scoreboard players set #engine_state {ns}.data 1
scoreboard players set #hidden {ns}.competitive 1
function {path}/topaz/convert_all
function {path}/board/build
function {path}/ceremony/start
""")

	# /results (after the ceremony, or in place of it when nobody has a group)
	write_function(f"{path}/results", f"""
execute as {ATTACHED} run function {path}/arrive
scoreboard players set #hidden {ns}.competitive 0
function {path}/board/build

{chr(10).join(f"execute as @a[tag=!detached,scores={{{ns}.competitive.place={place}}}] in {ns}:competitive run function {path}/podium_{place}" for place in range(1, len(PODIUM) + 1))}
title {ATTACHED} times 10 100 20
execute as {ATTACHED} run function {path}/final_title
execute as {ATTACHED} at @s run playsound minecraft:ui.toast.challenge_complete ambient @s
execute in {ns}:competitive positioned 0 106 -30 run particle minecraft:totem_of_undying ~ ~ ~ 4 2 2 0.4 300 force
""")
	for place, (x, y) in enumerate(PODIUM, start=1):
		group: str = f"@a[scores={{{ns}.competitive.place={place}}},distance=..0.3]"
		write_function(f"{path}/podium_{place}", "\n".join(
			f"execute positioned {x + dx:.1f} {y} {PODIUM_Z + dz:.1f} unless entity {group} run return run tp @s ~ ~ ~ 0 0"
			for dx, dz in PODIUM_SPOTS
		))
	points: dict[str, object] = {"score": {"name": "#my_total", "objective": f"{ns}.competitive"}, "color": "yellow"}
	rank: dict[str, object] = {"score": {"name": "@s", "objective": f"{ns}.competitive.place"}, "color": "gold"}
	write_function(f"{path}/final_title", f"""
execute store result storage {ns}:competitive temp.group int 1 run scoreboard players get @s {ns}.competitive.group
function {path}/points/read_total with storage {ns}:competitive temp
{chr(10).join((
	title_line(ns, 0, "Victoire !", "1", "gold"), title_line(ns, 1, "Victory!", "1", "gold"),
	title_line(ns, 0, "Fin de la session", "2..", "aqua"), title_line(ns, 1, "End of the session", "2..", "aqua"),
))}
{tell("@s", ["Votre groupe finit à la place ", rank, " avec ", points, " points."], ["Your group finishes at place ", rank, " with ", points, " points."])}
""")

	write_function(f"{path}/ask_last_game", f"""
dialog clear @s
execute unless score #state {ns}.competitive matches 2 run return fail
scoreboard players set #last_game {ns}.competitive 1
execute if score #engine_state {ns}.data matches 2 unless score #voting_timer {ns}.data matches -1 run return run function {path}/finish
{tell(ATTACHED, ["C'est la dernière partie de la session !"], ["This is the last game of the session!"])}
""")

	# Outside a game, engine/stop takes the attached players back to the lobby
	write_function(f"{path}/close", f"""
execute unless score #state {ns}.competitive matches 1.. run return fail
scoreboard players set #state {ns}.competitive 0
dialog clear @a
function {path}/board/clear
execute in {ns}:competitive run forceload remove -16 -48 15 15
execute in {ns}:competitive run forceload remove 16 -16 63 15
function {path}/stalls/clear
tag @a remove {ns}.competitive.waiting
tag @a remove {ns}.competitive.host
execute as @a[tag={ns}.competitive.spectator,tag=detached,gamemode=spectator] run function {ns}:player/trigger/detach/basic_stuff
tag @a remove {ns}.competitive.spectator
execute in {ns}:game run function {ns}:engine/stop
{tell("@a", ["La session compétitive est fermée."], ["The competitive session is closed."])}
""")


def title_line(ns: str, lang: int, text: str, places: str, color: str) -> str:
	return f'title @s[scores={{{ns}.lang={lang},{ns}.competitive.place={places}}}] title {{"text":"{text}","color":"{color}","bold":true}}'

