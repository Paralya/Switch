""" The items a stage throws at the board, one per vote or per purchase, each landing at the end of the bar of its game.

A flight is the sum of tables of storage flight, by age in ticks: `x` from the lane it leaves, `tip` toward the end of the bar, `y` for the row, `z`.
"""
# Imports
import json
import math
from itertools import pairwise

from stewbeet import JsonDict, Mem, write_function

from ...utils.easing import ease_in, steps
from ..definitions import PALACE_Z
from ..texts import ATTACHED, LANGS, per_lang
from ..vote import SLOTS
from .definitions import CENTER, FLIGHT_TICKS, FRONT, FULL, LAYOUTS, LEFT, LONGEST_WAVES, RANK_TICK, SETTLE_TICKS, STAGES, WIDTH, Stage

# Constants
LANES: tuple[float, ...] = tuple(CENTER + offset for offset in (-6.5, 4.5, -2.5, 7, -4.5, 2.5, -7.5, 6))
""" Where the items leave from, one after the other, under the view of the camera. """
START_Y: float = 104
START_Z: float = PALACE_Z - 27.5
ARC: float = 2.6
""" Blocks the middle of a flight is above the straight line. """

TIPS: int = 20
""" Places the end of a bar is rounded to. """

NOTES: tuple[int, ...] = (0, 2, 4, 7, 9, 12, 14, 16, 19, 21, 24)
""" Semitones above F#3 that the hits of a stage climb. """

CUT_FALL: float = 9
CUT_TICKS: int = 15
CUT_STEP: int = 3
""" How far what a bar loses falls, for how long, and each of the straight lines its fall is made of. """


# Functions
def write_flight() -> None:
	write_stages()
	write_launch()
	write_step()
	write_landing()


def flight_tables() -> str:
	""" SNBT of the storage flight, faster and faster toward the board. """
	parts: list[float] = [ease_in(age / FLIGHT_TICKS) for age in range(FLIGHT_TICKS + 1)]
	arcs: list[float] = [ARC * math.sin(math.pi * age / FLIGHT_TICKS) for age in range(FLIGHT_TICKS + 1)]
	tables: dict[str, object] = {
		"x": [[round(lane * (1 - part), 3) for part in parts] for lane in LANES],
		"tip": [[round((LEFT + WIDTH * tip / TIPS) * part, 3) for part in parts] for tip in range(TIPS + 1)],
		"rows": [
			[[round(START_Y * (1 - part) + layout.middle(row) * part + arc, 3) for part, arc in zip(parts, arcs, strict=True)] for row in range(layout.count)]
			for layout in LAYOUTS
		],
		"z": [round(START_Z * (1 - part) + FRONT * part, 3) for part in parts],
		"pitch": [round(2 ** ((note - 12) / 12), 3) for note in NOTES],
	}
	return json.dumps(tables, separators=(",", ":"))


def write_stages() -> None:
	""" Write reveal/stage_<number>, which starts one or goes on to the next when it changes nothing, and reveal/flight/tick until it is over. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal"
	competitive: str = f"{ns}.competitive"
	tally: str = f"{competitive}.tally"
	slots: range = range(1, SLOTS + 1)
	victims: str = f"@a[tag=!detached,scores={{{competitive}.cursed=1..,{ns}.trigger.game_vote=..-1}}]"
	for number, stage in enumerate(STAGES):
		differs: list[str] = [
			f"execute if data storage {ns}:main selections[{slot - 1}] unless score #{number}_{slot} {tally} = #shown_{slot} {competitive} run" for slot in slots
		]
		skip: str = f"\nexecute if score #waves {competitive} matches 0 run return run function {path}/next" if number else ""
		write_function(f"{path}/stage_{number}", f"""
# The game with the most items to receive sets the pace
scoreboard players set #waves {competitive} 0
{chr(10).join(f"scoreboard players operation #sent_{slot} {competitive} = #shown_{slot} {competitive}" for slot in slots)}
{chr(10).join(f"{differs[slot - 1]} function {path}/flight/count {{stage:{number},slot:{slot},unit:{stage.unit}}}" for slot in slots)}{skip}

scoreboard players operation #load {competitive} = #waves {competitive}
scoreboard players add #load {competitive} {LONGEST_WAVES - 1}
scoreboard players operation #load {competitive} /= #longest {competitive}
execute if score #load {competitive} matches 0 run scoreboard players set #load {competitive} 1
scoreboard players operation #waves {competitive} /= #load {competitive}
scoreboard players set #unit {competitive} {stage.unit}
execute if score #load {competitive} matches 2.. run scoreboard players operation #unit {competitive} *= #load {competitive}

# 4 ticks between two launches, 2 for a crowd
scoreboard players set #pace {competitive} 4
execute if score #waves {competitive} matches 9.. run scoreboard players set #pace {competitive} 2
execute if score #waves {competitive} matches 19.. run scoreboard players set #pace {competitive} 1
scoreboard players set #until_wave {competitive} 1
scoreboard players set #launching {competitive} 1
scoreboard players set #landed {competitive} 0
scoreboard players set #settle {competitive} {SETTLE_TICKS}
execute as {ATTACHED} run function {path}/label_{number}{f"{chr(10)}execute as {victims} run function {path}/tell_victim" if number == 2 else ""}
""")
		players: dict[str, list[JsonDict]] = {
			lang: [{"nbt": f"immunities[].label_{lang}", "storage": f"{ns}:competitive", "interpret": True, "separator": ", "}] if stage.key == "immunity" else []
			for lang in LANGS
		}
		write_function(f"{path}/label_{number}", "title @s times 0 60 10\n" + per_lang("title @s actionbar TEXT", **{
			lang: ["", {"text": text, "color": stage.color, "bold": True}, *players[lang]] for lang, text in (("fr", stage.fr), ("en", stage.en))
		}))

	write_function(f"{path}/tell_victim", per_lang(
		"title @s actionbar TEXT",
		fr={"text": "Quelqu'un a rendu votre vote négatif !", "color": STAGES[2].color, "bold": True},
		en={"text": "Someone turned your vote negative!", "color": STAGES[2].color, "bold": True},
	))
	write_function(f"{path}/flight/count", f"""
$scoreboard players operation #items {competitive} = #$(stage)_$(slot) {tally}
$scoreboard players operation #items {competitive} -= #shown_$(slot) {competitive}
execute if score #items {competitive} matches ..-1 run scoreboard players operation #items {competitive} *= #-1 {ns}.data
$scoreboard players set #unit {competitive} $(unit)
scoreboard players operation #items {competitive} += #unit {competitive}
scoreboard players remove #items {competitive} 1
scoreboard players operation #items {competitive} /= #unit {competitive}
scoreboard players operation #waves {competitive} > #items {competitive}
""")
	write_function(f"{path}/flight/tick", f"""
execute as @e[type=item_display,tag={ns}.reveal.thrown] at @s run function {path}/flight/step
execute if score #launching {competitive} matches 1 run return run function {path}/flight/launch
execute if entity @e[type=item_display,tag={ns}.reveal.thrown,limit=1] run return 0

scoreboard players remove #settle {competitive} 1
execute if score #settle {competitive} matches {RANK_TICK} run function {path}/rows/rank
execute if score #settle {competitive} matches 0 run function {path}/next
""")


def write_launch() -> None:
	""" Write reveal/flight/launch, which throws an item at each game that still has votes to receive. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/flight"
	competitive: str = f"{ns}.competitive"
	slots: range = range(1, SLOTS + 1)
	write_function(f"{path}/launch", f"""
scoreboard players remove #until_wave {competitive} 1
execute if score #until_wave {competitive} matches 1.. run return 0
scoreboard players operation #until_wave {competitive} = #pace {competitive}
scoreboard players set #launching {competitive} 0
{chr(10).join(
	f"execute if score #stage {competitive} matches {number} if data storage {ns}:main selections[{slot - 1}] unless score #{number}_{slot} {competitive}.tally = #sent_{slot} {competitive} "
	f"run function {path}/throw_{number} {{slot:{slot}}}"
	for number in range(len(STAGES)) for slot in slots
)}
execute if score #launching {competitive} matches 1 as {ATTACHED} at @s run playsound minecraft:entity.snowball.throw ambient @s ~ ~ ~ 0.4 0.8
""")
	for number, stage in enumerate(STAGES):
		write_throw(number, stage)

	# The next lane, the end of the bar as it is now, and what the item carries
	write_function(f"{path}/prepare", f"""
tag @s remove {ns}.reveal.new
scoreboard players set @s {competitive}.orb_age 0
$scoreboard players set @s {competitive}.orb_slot $(slot)
scoreboard players operation @s {competitive}.orb_votes = #carried {competitive}
scoreboard players add #lane {competitive} 1
scoreboard players operation #lane {competitive} %= #lanes {competitive}
scoreboard players operation @s {competitive}.orb_lane = #lane {competitive}
$function {ns}:competitive/reveal/rows/measure {{slot:$(slot)}}
scoreboard players operation #width {competitive} /= #tip_width {competitive}
scoreboard players operation @s {competitive}.orb_tip = #width {competitive}
""")


def write_throw(number: int, stage: Stage) -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/flight"
	competitive: str = f"{ns}.competitive"
	write_function(f"{path}/throw_{number}", f"""
scoreboard players set #launching {competitive} 1
$scoreboard players operation #carried {competitive} = #{number}_$(slot) {competitive}.tally
$scoreboard players operation #carried {competitive} -= #sent_$(slot) {competitive}
scoreboard players operation #carried {competitive} < #unit {competitive}
scoreboard players operation #least {competitive} = #unit {competitive}
scoreboard players operation #least {competitive} *= #-1 {ns}.data
scoreboard players operation #carried {competitive} > #least {competitive}
$scoreboard players operation #sent_$(slot) {competitive} += #carried {competitive}

summon item_display {CENTER} {START_Y} {START_Z} {{Tags:["{competitive}.board","global.ignore.kill","{ns}.reveal.thrown","{ns}.reveal.new"],Rotation:[180f,0f],teleport_duration:1,brightness:{{sky:15,block:15}},item:{stage.snbt()},transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[{stage.size}f,{stage.size}f,{stage.size}f]}}}}
$execute as @e[type=item_display,tag={ns}.reveal.new,limit=1] run function {path}/prepare {{slot:$(slot)}}
""")


def write_step() -> None:
	""" Write reveal/flight/step, which moves an item to where its age puts it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/flight"
	competitive: str = f"{ns}.competitive"
	orb: str = f"storage {ns}:competitive temp.orb"
	write_function(f"{path}/step", f"""
scoreboard players add @s {competitive}.orb_age 1
execute if score @s {competitive}.orb_age matches {FLIGHT_TICKS}.. run return run function {path}/land
{chr(10).join(f"execute store result {orb}.{name} int 1 run scoreboard players get @s {competitive}.orb_{name}" for name in ("age", "slot", "lane", "tip"))}
{chr(10).join(f"execute if score @s {competitive}.orb_slot matches {slot} store result {orb}.row int 1 run scoreboard players get #row_{slot} {competitive}" for slot in range(1, SLOTS + 1))}
{chr(10).join(f"execute if score #stage {competitive} matches {number} run data modify {orb}.spin set value {stage.spin}" for number, stage in enumerate(STAGES))}
function {path}/read with {orb}
function {path}/place with {orb}
{chr(10).join(f"execute if score #stage {competitive} matches {number} at @s run particle {dust(stage, 0.8)} ~ ~ ~ 0.05 0.05 0.05 0 2 force" for number, stage in enumerate(STAGES))}
""")
	flight: str = f"storage {ns}:competitive flight"
	write_function(f"{path}/read", f"""
$data modify {orb}.x set from {flight}.x[$(lane)][$(age)]
$data modify {orb}.to_tip set from {flight}.tip[$(tip)][$(age)]
$data modify {orb}.y set from {flight}.y[$(row)][$(age)]
$data modify {orb}.z set from {flight}.z[$(age)]
""")
	write_function(f"{path}/place", "$execute positioned $(x) $(y) $(z) run tp @s ~$(to_tip) ~ ~ ~$(spin) ~")


def dust(stage: Stage, scale: float) -> str:
	return f"dust{{color:{int(stage.color[1:], 16)},scale:{scale}}}"


def write_landing() -> None:
	""" Write reveal/flight/land: the votes an item carried reach its game, and each kind hits in its own way. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/flight"
	competitive: str = f"{ns}.competitive"
	write_function(f"{path}/land", "\n".join((
		f"execute store result storage {ns}:competitive temp.hit.slot int 1 run scoreboard players get @s {competitive}.orb_slot",
		f"scoreboard players operation #index {competitive} = @s {competitive}.orb_slot",
		f"execute store result storage {ns}:competitive temp.hit.index int 1 run scoreboard players remove #index {competitive} 1",
		f"scoreboard players operation #carried {competitive} = @s {competitive}.orb_votes",
		f"execute store result storage {ns}:competitive temp.hit.note int 1 run scoreboard players get #landed {competitive}",
		f"execute if score #landed {competitive} matches ..{len(NOTES) - 2} run scoreboard players add #landed {competitive} 1",
		*(f"execute if score #stage {competitive} matches {number} run function {path}/hit_{number} with storage {ns}:competitive temp.hit" for number in range(len(STAGES))),
		"kill @s",
	)))

	effects: tuple[str, ...] = (
		"",
		"particle happy_villager ~ ~ ~0.3 0.3 0.5 0.2 0 8 force",
		'particle item{item:"poisonous_potato"} ~ ~ ~0.2 0.1 0.2 0.1 0.15 18 force\nparticle angry_villager ~ ~ ~0.3 0.4 0.3 0.1 0 4 force',
		"particle flash{color:-26051} ~ ~ ~0.4 0 0 0 0 1 force\nparticle firework ~ ~ ~0.4 0.2 0.2 0.1 0.22 45 force",
		"particle sweep_attack ~ ~ ~0.4 0.2 0.2 0 0 3 force",
		"particle flash{color:-1} ~ ~ ~0.4 0 0 0 0 1 force\nparticle end_rod ~ ~ ~0.4 1.6 0.4 0.1 0.08 40 force",
	)
	for number, (stage, effect) in enumerate(zip(STAGES, effects, strict=True)):
		badge: str = stage.badge.replace("NAMESPACE", ns)
		cut: str = f"\n$function {path}/cut {{slot:$(slot),parts:{stage.falling}}}" if stage.falling else ""
		write_function(f"{path}/hit_{number}", f"""{cut}
$scoreboard players operation #shown_$(slot) {competitive} += #carried {competitive}
$function {ns}:competitive/reveal/rows/update {{slot:$(slot),before:{max(number - 1, 0)},color:"{stage.color}",block:"{stage.block}",badge:'{badge}'}}
{f"$function {ns}:competitive/reveal/rows/cross_out {{slot:$(slot),index:$(index)}}" if stage.key == "immunity" else ""}
{effect}
particle {dust(stage, 1.6)} ~ ~ ~0.2 0.2 0.4 0.1 0 16 force
$data modify storage {ns}:competitive temp.sound set from storage {ns}:competitive flight.pitch[$(note)]
function {path}/ring_{number} with storage {ns}:competitive temp
""")
		pitched: bool = "note_block" in stage.sound
		write_function(f"{path}/ring_{number}", (
			f"$execute as {ATTACHED} at @s run playsound minecraft:{stage.sound} ambient @s ~ ~ ~ 0.9 $(sound)" if pitched
			else f"execute as {ATTACHED} at @s run playsound minecraft:{stage.sound} ambient @s ~ ~ ~ 1 1"
		))

	# What the bar loses, one part out of $(parts), is a second bar, which turns and falls
	write_function(f"{path}/cut", f"""
$function {ns}:competitive/reveal/rows/measure {{slot:$(slot)}}
execute if score #width {competitive} matches 0 run return 0
scoreboard players operation #start {competitive} = #width {competitive}
$scoreboard players set #parts {competitive} $(parts)
scoreboard players operation #width {competitive} /= #parts {competitive}
scoreboard players operation #start {competitive} -= #width {competitive}
execute store result storage {ns}:competitive temp.cut.x double {WIDTH / FULL:.9f} run scoreboard players get #start {competitive}
$data modify storage {ns}:competitive temp.cut.slot set value $(slot)
$execute at @e[tag={ns}.reveal.bar_$(slot),limit=1] run function {path}/cut_bar with storage {ns}:competitive temp.cut
""")
	write_function(f"{path}/cut_bar", f"""
$summon block_display ~$(x) ~ ~0.05 {{Tags:["{competitive}.board","global.ignore.kill","{ns}.reveal.cut"],teleport_duration:{CUT_STEP},brightness:{{sky:15,block:15}},block_state:"stone"}}
$data modify entity @e[tag={ns}.reveal.cut,limit=1,sort=nearest] transformation set from entity @e[tag={ns}.reveal.bar_$(slot),limit=1] transformation
$data modify entity @e[tag={ns}.reveal.cut,limit=1,sort=nearest] block_state set from entity @e[tag={ns}.reveal.bar_$(slot),limit=1] block_state
execute as @e[tag={ns}.reveal.cut] run function {path}/cut_size
schedule function {path}/cut_fall_0 2t replace
""")
	write_function(f"{path}/cut_size", f"execute store result entity @s transformation.scale[0] float {WIDTH / FULL:.9f} run scoreboard players get #width {competitive}")

	fallen: list[float] = [0, *(CUT_FALL * part for _, part in steps(0, CUT_TICKS, ease_in, CUT_STEP))]
	cut: str = f"@e[tag={ns}.reveal.cut]"
	for index, (before, after) in enumerate(pairwise(fallen)):
		turned: float = -0.35 * after / CUT_FALL
		write_function(f"{path}/cut_fall_{index}", f"""
execute as {cut} run data merge entity @s {{start_interpolation:0,interpolation_duration:{CUT_STEP},transformation:{{left_rotation:[0f,0f,{turned:.3f}f,{math.sqrt(1 - turned ** 2):.3f}f]}}}}
execute as {cut} at @s run tp @s ~ ~{before - after:.3f} ~{(after - before) / 6:.3f}
schedule function {path}/{f"cut_fall_{index + 1}" if index + 2 < len(fallen) else "cut_end"} {CUT_STEP}t replace
""")
	write_function(f"{path}/cut_end", f"kill {cut}")

