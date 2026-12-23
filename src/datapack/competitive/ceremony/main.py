""" The thaw, which ends a session: the ranking was frozen, and the third, the second then the first group come out of the ice.

It reads the rows of the board, kept in storage {ns}:competitive podium, and leads to competitive/results.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from ....resource_pack.competitive import PART_STARTS, thaw_effect_path
from ....resource_pack.intro.bars import HOLD_EFFECT
from ...utils.timeline import timeline_start, write_timeline
from ..texts import per_lang
from .definitions import COLUMNS, CRACK_DELAYS, DANCE_TICKS, ORIGIN, RAMP, REVEAL_TICK, SEAT_TICK, SHOWS, STEP_BLOCKS, Act, Show
from .lighting import lighting_events
from .shots import make_shots
from .soundtrack import soundtrack_events
from .stage import write_stage
from .waves import wave_events

# Constants
PLACES: dict[str, tuple[str, str, str]] = {"fr": ("Victoire", "2ème place", "3ème place"), "en": ("Victory", "2nd place", "3rd place")}

LEFT: dict[str, tuple[str, str, str]] = {
	"fr": ("Et les vainqueurs de la session...", "Il en reste deux.", "Le classement était gelé jusqu'à maintenant."),
	"en": ("And the winners of the session...", "Two groups left.", "The ranking was frozen until now."),
}
""" What is said while the columns climb, by row of the group they reveal. """


# Functions
def write_ceremony() -> None:
	""" Write the start, the timelines and the end of the ceremony. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/ceremony"
	store: str = f"storage {ns}:competitive"
	here: str = f"execute in {ns}:game"
	write_stage()
	write_subtitles(path)

	write_function(f"{path}/start", f"""
data modify {store} podium set from {store} temp.rows
data modify {store} crowd set value []
data modify {store} crowd append from {store} podium[].members[]
{chr(10).join(f"execute if data {store} podium[{row}] run function {path}/leave_crowd with {store} podium[{row}]" for row in range(len(COLUMNS)))}
execute store result score #finale_groups {ns}.data if data {store} podium[]
execute if score #finale_groups {ns}.data matches 0 run return run function {ns}:competitive/results
execute if score #finale_groups {ns}.data matches {len(COLUMNS)}.. run scoreboard players set #finale_groups {ns}.data {len(COLUMNS)}

tag @a[tag=!detached] add {viewer()}
tag @a[tag={ns}.competitive.spectator,gamemode=spectator] add {viewer()}
scoreboard players set #finale_count {ns}.data 0
stopsound @a[tag={viewer()}]
{timeline_start("finale")}
""")
	write_function(f"{path}/leave_crowd", f"$data remove {store} crowd[{{group:$(group)}}]")

	# /main (every tick of the show)
	write_function(f"{path}/main", f"""
{chr(10).join(f"execute if score #finale_groups {ns}.data matches {groups} run function {path}/show_{groups}/tick" for groups in SHOWS)}
execute as @a[tag={viewer()},gamemode=spectator] run spectate @e[type=item_display,tag={ns}.finale.camera,limit=1] @s
{here} run function {path}/stage/tick

scoreboard players operation #finale_dance {ns}.data = #finale_ticks {ns}.data
scoreboard players operation #finale_dance {ns}.data %= #{2 * DANCE_TICKS} {ns}.data
execute if score #finale_dance {ns}.data matches 0 as @e[type=mannequin,tag={ns}.finale.dancing] run data modify entity @s pose set value "crouching"
execute if score #finale_dance {ns}.data matches {DANCE_TICKS} as @e[type=mannequin,tag={ns}.finale.dancing] at @s run function {path}/stand_up
""")
	write_function(f"{path}/stand_up", """
data modify entity @s pose set value "standing"

# The game lowers a mannequin that grows by 0.15 blocks when nothing solid is below it, as on the back row
tp @s ~ ~ ~
""")
	for groups, show in SHOWS.items():
		write_timeline("finale", f"{path}/show_{groups}", show_events(groups, show, path))

	write_function(f"{path}/seat", f"""
function #cinemalya:v1/stop {{with:{{restore:false}}}}
attribute @s waypoint_receive_range base set 0
gamemode spectator @s
{here} run tp @s {" ".join(map(str, make_shots(SHOWS[1])[0].pose(REVEAL_TICK)))}
""")
	effects: str = "\n".join(f"posteffect remove @s {ns}:{thaw_effect_path(groups, part)}" for groups in SHOWS for part in PART_STARTS)
	write_function(f"{path}/leave", f"""
tag @s remove {viewer()}
attribute @s waypoint_receive_range base reset
execute if entity @s[gamemode=spectator] run spectate
gamemode adventure @s[tag=!{ns}.competitive.spectator]
{effects}
posteffect remove @s {ns}:{HOLD_EFFECT}
""")

	# A player who comes back in the middle of it only gets the bars, since the clock of the effect would start over
	write_function(f"{path}/join", f"""
tag @s add {viewer()}
function {path}/seat
posteffect add @s {ns}:{HOLD_EFFECT}
""")

	# /clean (at the end, or as soon as the show is cut short)
	write_function(f"{path}/clean", f"""
scoreboard players set #finale_active {ns}.data 0
execute as @a[tag={viewer()}] run function {path}/leave
{here} run function {path}/stage/clear
""")


def show_events(groups: int, show: Show, path: str) -> list[tuple[int, str]]:
	""" What happens at each tick of a show, in order. """
	ns: str = Mem.ctx.project_id
	here: str = f"execute in {ns}:game"
	seated: str = f"@a[tag={viewer()}]"
	events: list[tuple[int, str]] = [
		(SEAT_TICK - 6, f"{here} run function {path}/stage/prepare"),
		(SEAT_TICK, f"""
execute as {seated} run function {path}/seat
{here} run function {path}/stage/build
"""),
		(REVEAL_TICK + 14, f"function {path}/subtitle/left_2"),
		*(
			(max(start, 1), "\n".join((
				*(f"posteffect remove {seated} {ns}:{thaw_effect_path(groups, other)}" for other in PART_STARTS if other != part),
				f"posteffect add {seated} {ns}:{thaw_effect_path(groups, part)}",
			)))
			for part, start in PART_STARTS.items()
		),
		*soundtrack_events(show, seated),
		*lighting_events(show, f"{path}/stage"),
		*wave_events(show, f"{path}/stage"),
		(show.end, f"function {path}/clean\nfunction {ns}:competitive/results"),
	]
	for act in show.acts:
		events += act_events(act, path)
	for number, shot in enumerate(make_shots(show)):
		tag: str = f"{ns}.finale.shot_{number}"
		events += [
			(shot.launch_tick, f'{here} run function #cinemalya:v1/launch_path {{with:{shot.cinemalya(tags=[f"{ns}.finale", "global.ignore.kill", tag])}}}'),
			(shot.start, f"""
tag @e[type=item_display,tag={ns}.finale.camera] remove {ns}.finale.camera
tag @e[type=item_display,tag={tag}] add {ns}.finale.camera
"""),
		]
	return sorted(events, key=lambda event: event[0])


def act_events(act: Act, path: str) -> list[tuple[int, str]]:
	""" The climb of the columns, with the blocks they leave below them, then the burst of the ice. """
	ns: str = Mem.ctx.project_id
	x, drop = COLUMNS[act.row]
	at_top: str = f"execute in {ns}:game positioned {ORIGIN[0] + x} {ORIGIN[1] + drop + act.height} {ORIGIN[2]}"
	data: str = f"{ns}.data"
	events: list[tuple[int, str]] = [
		(act.start, f"""
scoreboard players set #finale_climb {data} {act.climb}
scoreboard players set #finale_left {data} {act.climb}
scoreboard players set #finale_braked {data} {act.climb - RAMP}
scoreboard players set #finale_push {data} {act.push}
scoreboard players set #finale_speed {data} 0
scoreboard players operation #finale_from {data} = #finale_count {data}
execute store result score #finale_gain {data} run data get storage {ns}:competitive podium[{act.row}].points
scoreboard players operation #finale_gain {data} -= #finale_from {data}
"""),
		(act.stop, f"tag @e[tag={ns}.finale.column_{act.row}] remove {ns}.finale.climbing"),
		*((act.stop + delay, f"{at_top} run function {path}/stage/crystals_{creak}") for creak, delay in enumerate(CRACK_DELAYS)),
		*((act.stop + delay + 1, f"function {path}/stage/grow_{creak}") for creak, delay in enumerate(CRACK_DELAYS)),
		(act.burst, f"{at_top} run function {path}/stage/burst_{act.row}"),
		*((tick, f"function {path}/subtitle/place_{act.row}") for tick in range(act.burst, act.end - 20, 40)),
		(act.burst + 1, f"{at_top} run function {path}/stage/scatter_{act.row}"),
		(act.burst + 9, f"{at_top} run function {path}/stage/settle_{act.row}"),
	]
	if act.row < 2:
		events.append((act.start + 8, f"function {path}/subtitle/left_{act.row}"))
	if act.row == 0:
		events += [(act.burst + delay, f"execute in {ns}:game run function {path}/stage/fireworks") for delay in (4, 44, 84, 118, 150)]

	# A layer is placed once the top of the column hides it
	back, front = STEP_BLOCKS
	layer: int = act.base
	for tick in range(act.start, act.stop + 1):
		while layer < act.height and act.lifted(tick) > layer + 0.98:
			fills: list[str] = [
				f"execute in {ns}:game if data storage {ns}:competitive podium[{row}] run "
				f"fill {column_x - 1} {105 + column_drop + layer} {back} {column_x + 1} {105 + column_drop + layer} {front} blue_ice"
				for row, (column_x, column_drop) in enumerate(COLUMNS[:act.row + 1])
			]
			events.append((tick, "\n".join(fills)))
			layer += 1
	assert layer == act.height, f"the columns of row {act.row} stop at {act.lifted(act.stop)} instead of {act.height}"
	return events


def write_subtitles(path: str) -> None:
	""" Write the sentences of the lower cinema bar. """
	ns: str = Mem.ctx.project_id

	def say(name: str, texts: dict[str, list[JsonDict | str]], condition: str = "") -> str:
		""" A line per language, said to every viewer. """
		lines: dict[str, list[JsonDict | str]] = {lang: [{"text": "", "font": f"{ns}:subtitle"}, *content] for lang, content in texts.items()}
		write_function(f"{path}/subtitle/{name}", per_lang("title @s actionbar TEXT", **lines))
		return f"execute {condition}as @a[tag={viewer()}] run function {path}/subtitle/{name}"

	for row in range(len(COLUMNS)):
		write_function(f"{path}/subtitle/left_{row}", say(f"say_left_{row}", {lang: [lines[row]] for lang, lines in LEFT.items()}))

		group: str = f"podium[{row}]"
		names: JsonDict = {"nbt": f"{group}.members[].name", "storage": f"{ns}:competitive", "interpret": True, "separator": ", ", "color": "gold"}
		points: JsonDict = {"nbt": f"{group}.points", "storage": f"{ns}:competitive"}
		write_function(f"{path}/subtitle/place_{row}", "\n".join((
			f"execute store result score #finale_place {ns}.data run data get storage {ns}:competitive {group}.place",
			*(say(
				f"say_place_{row}_{place}", {lang: [f"{titles[place - 1]} : " if lang == "fr" else f"{titles[place - 1]}: ", names, " (", points, " points)"] for lang, titles in PLACES.items()},
				condition=f"if score #finale_place {ns}.data matches {place} ",
			) for place in (1, 2, 3)),
		)))


def viewer() -> str:
	return f"{Mem.ctx.project_id}.competitive.viewer"

