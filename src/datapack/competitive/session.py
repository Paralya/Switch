""" The life of a session, in the score #state {ns}.competitive: 0 none, 1 groups forming on the map, 2 playing, 3 final ranking on the board.

Between two games every member stands on the map in adventure, where the vote takes place.
"""
# Imports
from stewbeet import Mem, write_function

from .definitions import AUTO, PALACE, PALACE_Z, PODIUM, PODIUM_SPOTS, PODIUM_Z, Trigger
from .groups import GROUP_SCORES
from .palace import ARRIVAL_FLOOR, FALL_Y, LOADED_AREAS
from .texts import ATTACHED, chat_button, points_unit, tell, unit

# Constants
QUARTER_MULTIPLIERS: tuple[int, ...] = (100, 110, 125, 150)
""" Percents applied to the points of a game, by the quarter of the session it starts in. """


# Functions
def write_session() -> None:
	write_opening()
	write_hooks()
	write_intermission()
	write_ending()


def write_opening() -> None:
	""" Write open, which gathers the players on the map, copied first if need be, launch, which names the ones without a group, and force_launch, which starts the clock. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	join: tuple[str, str] = ("Une session compétitive se prépare ! ", "A competitive session is being prepared! ")

	def join_button(label: str, hover: str) -> dict[str, object]:
		return {
			"text": f"[{label}]", "color": "green", "click_event": {"action": "run_command", "command": f"/trigger {ns}.trigger.attach"},
			"hover_event": {"action": "show_text", "value": hover},
		}

	write_function(f"{path}/open", f"""
execute if score #state {ns}.competitive matches 1.. run return fail

execute in {ns}:game run forceload add 0 {PALACE_Z + 11}
execute store success score #copied {ns}.competitive in {ns}:game unless block {ARRIVAL_FLOOR} air
execute if score #copied {ns}.competitive matches 0 run dialog clear @s
execute if score #copied {ns}.competitive matches 0 run return run function {path}/palace/copy

# End the current game or vote
execute in {ns}:game run function {ns}:engine/disable
function {path}/palace/settle
scoreboard players set #state {ns}.competitive 1
scoreboard players set #engine_state {ns}.data 1

data modify storage {ns}:competitive members set value []
scoreboard players reset * {ns}.competitive.group
{chr(10).join(f"scoreboard players reset * {ns}.competitive.{name}" for name in GROUP_SCORES)}
scoreboard players reset * {ns}.competitive.game
scoreboard players reset * {ns}.competitive.small
scoreboard players reset * {ns}.competitive.ask
scoreboard players reset * {ns}.competitive.ask_ticks
data modify storage {ns}:competitive refusals set value []
function {path}/config/read
function {path}/signs/choose
function {path}/board/build
function {path}/shop/prices/reset
function {path}/banners/load
execute in {ns}:game run function {path}/stalls/build
function {path}/banners/update

function {path}/gather
execute if entity @s[tag=detached] run function {ns}:player/trigger/attach/real_attach
{tell("@a[tag=detached]", [join[0], join_button("Rejoindre", "Aller sur la map de la session")], [join[1], join_button("Join", "Go to the map of the session")])}
dialog clear @s
{tell("@s", ["Quand tout le monde est là : ", chat_button("Menu", Trigger.HOME, "Ouvrir le menu de la session")], ["Once everyone is here: ", chat_button("Menu", Trigger.HOME, "Open the menu of the session")])}
""")

	# Alone in their groups, the players have nothing to choose
	write_function(f"{path}/launch", f"""
execute unless score #state {ns}.competitive matches 1 run return fail
function {path}/group/trim
function {path}/banners/refresh
data modify storage {ns}:competitive temp.names set value []
execute if score #size {ns}.competitive matches 2.. as {ATTACHED} unless score @s {ns}.competitive.group matches 1.. run function {path}/group/name_undecided
execute if data storage {ns}:competitive temp.names[0] run return run function {path}/dialog/launch/main
function {path}/force_launch
""")
	write_function(f"{path}/force_launch", f"""
execute unless score #state {ns}.competitive matches 1 run return fail
execute unless entity {ATTACHED} run return fail
function {path}/group/complete
dialog clear {ATTACHED}

scoreboard players set #state {ns}.competitive 2
scoreboard players set #game {ns}.competitive 0
scoreboard players set #results {ns}.competitive 0
scoreboard players set #captured {ns}.competitive 1
scoreboard players set #last_game {ns}.competitive 0
scoreboard players set #since_auction {ns}.competitive 0
data remove storage {ns}:competitive last
data remove storage {ns}:competitive recap
data modify storage {ns}:competitive seen set value {{}}
{chr(10).join(f"data modify storage {ns}:competitive {name} set value []" for name in ("auction_bag", "history", "pending"))}
stopwatch create {ns}:competitive
stopwatch restart {ns}:competitive
execute as {ATTACHED} at @s run playsound minecraft:item.goat_horn.sound.0 ambient @s
function {path}/intermission
""")


def write_hooks() -> None:
	""" Write what every tick of a session runs, and what takes the place of a normal game. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	write_function(f"{path}/tick", f"""
execute if score #finale_active {ns}.data matches 1 run function {path}/ceremony/main
execute in {ns}:game as @a[tag=!detached,gamemode=adventure,x=-300,y=-64,z={PALACE_Z - 300},dx=600,dy={FALL_Y + 63},dz=600] run function {path}/to_arrival
execute if score #state {ns}.competitive matches 1 run function {path}/banners/tick
execute if score #state {ns}.competitive matches 1 as @a[tag=!detached,scores={{{ns}.competitive.ask_ticks=1..}}] run function {path}/request/wait
execute if score #state {ns}.competitive matches 2 if score #engine_state {ns}.data matches 2 run function {path}/vote/tick
execute if score #auction {ns}.competitive matches 1.. run function {path}/auction/tick
execute if score #coup_active {ns}.data matches 1 run function {path}/objects/coup/tick
execute if score #state {ns}.competitive matches 1.. run function {path}/stalls/tick
""")

	# Engine hook: run in place of engine/start, with the engine stopped
	write_function(f"{path}/engine_start", f"""
execute if score #state {ns}.competitive matches 2 run return run function {path}/intermission
scoreboard players set #engine_state {ns}.data 1
function {path}/palace/settle
function {path}/gather
""")


def write_intermission() -> None:
	""" Write the return to the map between two games, and the clock of the session. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	write_function(f"{path}/intermission", f"""
function {path}/palace/settle
function {path}/auction/clear
scoreboard players set #engine_state {ns}.data 2
scoreboard players set #voting_timer {ns}.data -1
execute as @a[tag={ns}.competitive.waiting] run function {path}/end_wait
function {path}/gather

function {path}/signs/choose
execute unless score #sign_lang {ns}.competitive = #stalls_lang {ns}.competitive in {ns}:game run function {path}/stalls/build
function {path}/clock
execute if score #results {ns}.competitive matches 1 run function {path}/objects/tell_broken
execute if score #results {ns}.competitive matches 1 as @a[tag=!detached,tag={ns}.competitive.player] if score @s {ns}.competitive.game = #game {ns}.competitive run function {path}/points/report
scoreboard players set #results {ns}.competitive 0
execute if score #left {ns}.competitive matches ..0 run return run function {path}/finish
execute if score #last_game {ns}.competitive matches 1 run return run function {path}/finish

function {path}/board/build
execute if function {path}/auction/is_due run return run function {path}/auction/start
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

# The ranking hides #hide minutes before the end, or by itself for the last hour, the last third of a session shorter than three hours
scoreboard players operation #hide_at {ns}.competitive = #total {ns}.competitive
scoreboard players operation #hide_at {ns}.competitive /= #3 {ns}.data
scoreboard players operation #hide_at {ns}.competitive < #3600 {ns}.data
execute unless score #hide {ns}.competitive matches {AUTO} run scoreboard players operation #hide_at {ns}.competitive = #hide {ns}.competitive
execute unless score #hide {ns}.competitive matches {AUTO} run scoreboard players operation #hide_at {ns}.competitive *= #60 {ns}.data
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
function {path}/auction/clear
scoreboard players set #state {ns}.competitive 3
scoreboard players set #engine_state {ns}.data 1
scoreboard players set #hidden {ns}.competitive 1
function {path}/topaz/convert_all
function {path}/history/build
function {path}/board/build
function {path}/ceremony/start
""")

	# /results (after the ceremony, or in place of it when nobody has a group)
	write_function(f"{path}/results", f"""
function {path}/gather
scoreboard players set #hidden {ns}.competitive 0
function {path}/details/measure
function {path}/board/build
function {path}/details/start

{chr(10).join(f"execute as @a[tag=!detached,scores={{{ns}.competitive.place={place}}}] in {ns}:game run function {path}/podium_{place}" for place in range(1, len(PODIUM) + 1))}
title {ATTACHED} times 10 100 20
execute as {ATTACHED} run function {path}/final_title
execute as {ATTACHED} at @s run playsound minecraft:ui.toast.challenge_complete ambient @s
execute in {ns}:game positioned 0 106 {PALACE_Z - 30} run particle minecraft:totem_of_undying ~ ~ ~ 4 2 2 0.4 300 force
""")
	for place, (x, y) in enumerate(PODIUM, start=1):
		group: str = f"@a[scores={{{ns}.competitive.place={place}}},distance=..0.3]"
		write_function(f"{path}/podium_{place}", "\n".join(
			f"execute positioned {x + dx:.1f} {y} {PODIUM_Z + dz:.1f} unless entity {group} run return run tp @s ~ ~ ~ 0 0"
			for dx, dz in PODIUM_SPOTS
		))
	points: dict[str, object] = {"score": {"name": "#my_total", "objective": f"{ns}.competitive"}, "color": "yellow"}
	rank: dict[str, object] = {"score": {"name": "@s", "objective": f"{ns}.competitive.place"}, "color": "gold"}
	nth: dict[str, object] = {"nbt": "temp.nth", "storage": f"{ns}:competitive", "interpret": True, "color": "gold"}
	write_function(f"{path}/final_title", f"""
{chr(10).join((
	title_line(ns, 0, "Fin de la session", "0..", "aqua"), title_line(ns, 1, "End of the session", "0..", "aqua"),
	title_line(ns, 0, "Victoire !", "1", "gold"), title_line(ns, 1, "Victory!", "1", "gold"),
))}
execute if score @s {ns}.competitive.place matches 1.. run function {path}/final_rank
{tell(
	"@s",
	["Qui a utilisé quoi, et sur qui ? ", chat_button("Récapitulatif", Trigger.HISTORY, "Lire toutes les actions de la session", "gold")],
	["Who used what, and on whom? ", chat_button("Recap", Trigger.HISTORY, "Read every action of the session", "gold")],
)}
""")
	write_function(f"{path}/final_rank", f"""
execute store result storage {ns}:competitive temp.group int 1 run scoreboard players get @s {ns}.competitive.group
function {path}/points/read_total with storage {ns}:competitive temp
{points_unit(f"#my_total {ns}.competitive")}
data modify storage {ns}:competitive temp.nth set value "ème"
execute if score @s {ns}.competitive.place matches 1 run data modify storage {ns}:competitive temp.nth set value "er"
{tell(
	"@s", ["Votre groupe finit ", rank, nth, " avec ", points, " ", unit()],
	["Your group finishes ", {"text": "#", "color": "gold"}, rank, " with ", points, " ", unit()],
)}
function {path}/details/tell with storage {ns}:competitive temp
""")

	write_function(f"{path}/ask_last_game", f"""
dialog clear @s
execute unless score #state {ns}.competitive matches 2 run return fail
scoreboard players set #last_game {ns}.competitive 1
execute if score #auction {ns}.competitive matches 1.. run return run function {path}/finish
execute if score #engine_state {ns}.data matches 2 unless score #voting_timer {ns}.data matches -1 run return run function {path}/finish
{tell(ATTACHED, ["C'est la dernière partie de la session !"], ["This is the last game of the session!"])}
""")

	# Outside a game, engine/stop takes the attached players back to the lobby
	unloaded: str = "\n".join(f"execute in {ns}:game run forceload remove {area}" for area in LOADED_AREAS)
	write_function(f"{path}/close", f"""
execute unless score #state {ns}.competitive matches 1.. run return fail
scoreboard players set #state {ns}.competitive 0
dialog clear @a
function {path}/auction/clear
scoreboard players set #coup_active {ns}.data 0
function {path}/board/clear
{unloaded}
function {path}/stalls/clear
tag @a remove {ns}.competitive.waiting
tag @a remove {ns}.competitive.host
execute as @a[tag={ns}.competitive.spectator,tag=detached,gamemode=spectator] run function {ns}:player/trigger/detach/basic_stuff
tag @a remove {ns}.competitive.spectator
execute in {ns}:game run function {ns}:engine/stop
function {ns}:maps/survival/{PALACE}/regenerate
{tell("@a", ["La session compétitive est fermée."], ["The competitive session is closed."])}
""")


def title_line(ns: str, lang: int, text: str, places: str, color: str) -> str:
	return f'title @s[scores={{{ns}.lang={lang},{ns}.competitive.place={places}}}] title {{"text":"{text}","color":"{color}","bold":true}}'

