""" The relics: what a hero owns, their Sapphires and their purchases, which flies out of them, climbs with them and falls back into them. """
# Imports
import math
from collections.abc import Callable
from dataclasses import dataclass

from stewbeet import Mem, write_function

from ..utils.camera import Point
from ..utils.easing import ease_in
from ..utils.rotation import STILL, Quaternion, spun
from .definitions import BEAT_TICKS, CONVERGE_TICK, IMPLODE_TICK, LIFT_RAMP, ORBIT_TICK, SEAT_TICK
from .props import cube, display_nbt, ease, share, stage_entity, viewers

# Constants
GEMS: int = 12
""" Sapphires flying with the purchases, then as many turning around the badge. """

RELICS: int = GEMS + 24
""" Slots of the relics of a hero: the Sapphires, then the first purchases of a longer list. A short list leaves the last slots empty. """

BANDS: int = 12
""" Relics whose slots follow each other move alike, by bands of three: the golden angle sets them on different sides of the hero. """

HOVER_SIZE: float = 0.38
""" Of the relics around the climbing hero: a camera passes close to them. """

THROW_BENDS: tuple[int, ...] = (2, 4, 6, 9, 12, 16, 21, 27, 34, 42, 50, 57)
RETURN_BENDS: tuple[int, ...] = (6, 12, 17, 22, 26, 30)
""" Bends of what is thrown on the second heartbeat, up to the cut, then of what falls back into the hero from CONVERGE_TICK to IMPLODE_TICK. """

ROOF: float = 5
""" Blocks above the spawn of the top of the roof. """


# Classes
@dataclass(frozen=True)
class Pose:
	size: float
	place: Point
	""" Blocks from where the relic was summoned, or has climbed to since along with its hero. Its own east points away from them. """
	turned: Quaternion = STILL


@dataclass(frozen=True)
class Flight:
	""" A course of the relics, flown along short straight lines. """
	name: str
	bends: tuple[int, ...]
	""" Ticks after the start at which the lines end, closest together where the course turns the most. """
	pose: Callable[[int, float], Pose]
	""" How a band is, counted from 0, some ticks after the start. """
	bands: int = BANDS

	def write(self) -> None:
		""" Write one function per line, `events` tells when each one runs. """
		relics: str = stage_entity("relic")
		each: int = RELICS // self.bands
		for start, end in zip((0, *self.bends), self.bends, strict=False):
			lines: list[str] = []
			for band in range(self.bands):
				pose: Pose = self.pose(band, end)
				slots: str = f"{Mem.ctx.project_id}.data={band * each}..{band * each + each - 1}"
				lines.append(
					f"execute as {relics.replace(']', f',scores={{{slots}}}]')} "
					f"run data merge entity @s {ease(end - start, cube(pose.size), pose.place, pose.turned)}"
				)
			write_function(f"{self.path}/{start}", "\n".join(lines))

	def events(self, start: int) -> list[tuple[int, str]]:
		return [(start + bend, f"function {self.path}/{bend}") for bend in (0, *self.bends[:-1])]

	@property
	def path(self) -> str:
		return f"{Mem.ctx.project_id}:prestige/stage/{self.name}"


# Functions
def write_relics(path: str) -> None:
	""" Write what the relics of every hero do, whatever the level. """
	ns: str = Mem.ctx.project_id
	body, relics = stage_entity("body"), stage_entity("relic")
	for flight in (RING, FOUNTAIN, HOVER, RETURN):
		flight.write()

	# /relic (macro: slot, yaw, height, icon): a relic is found again by its slot, its score in {ns}.data
	numbered: str = f"execute positioned ~ ~$(height) ~ as @e[type=item_display,tag={ns}.prestige.relic,distance=..0.01] unless score @s {ns}.data matches 0.."
	write_function(f"{path}/relic", f"""
$summon item_display ~ ~$(height) ~ {display_nbt('relic', '$(icon)', scale=(0, 0, 0), rotation='0f,0f')}
${numbered} run rotate @s ~$(yaw) ~
${numbered} run scoreboard players set @s {ns}.data $(slot)
""")

	# /take_off: the cut hides where the relics were, so that none is seen coming back down
	write_function(f"{path}/take_off", f"""
{lift_off()}
{spin(6)}
execute as {relics} run data merge entity @s {ease(2, cube(HOVER_SIZE), (2.3, 0, 0))}
execute at {body} run particle end_rod ~ ~0.2 ~ 0.6 0.1 0.6 0.2 60 force {viewers()}
""")
	write_function(f"{path}/implode", f"""
kill {relics}
execute at {body} run particle reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.4 120 force {viewers()}
""")


def relic_lines() -> str:
	""" Commands summoning the relics of a hero, spread evenly around them over six heights.

	#share is their level when they are alone: 3 Sapphires and 6 purchases for the first one, everything for the last. A group shares those numbers.
	"""
	ns: str = Mem.ctx.project_id
	lines: list[str] = []
	for slot in range(RELICS):
		place: str = f'{{slot:{slot},yaw:{round(slot * 137.5 % 360, 1)},height:{relic_height(slot)},icon:"{ns}:sapphire"}}'
		summon: str = f"function {ns}:prestige/stage/relic with storage {ns}:prestige relic"
		lines.append(f"data modify storage {ns}:prestige relic set value {place}")
		if slot < GEMS:
			lines.append(f"execute if score #share {ns}.data matches {slot - 1}.. run {summon}")
			continue
		bought: int = slot - GEMS
		lines.append(f"data modify storage {ns}:prestige relic.icon set from storage {ns}:prestige relics[{bought}]")
		lines.append(f"execute if score #share {ns}.data matches {(bought - 2) // 2}.. if data storage {ns}:prestige relics[{bought}] run {summon}")
	return "\n".join(lines)


def relic_height(slot: int) -> float:
	""" Blocks above the feet of its hero a relic is summoned at. """
	return round(0.35 + slot % 6 * 0.42, 2)


def tumbled(band: int, since: float) -> Quaternion:
	""" How relics have turned on themselves since they were thrown: fast at first, then as they float. """
	return spun((share(band, 0.755) - 0.5, 0.4, share(band, 0.618) - 0.5), 150 * (1 - math.exp(-since / 8)) + 1.6 * since)


def floated(band: int, since: float) -> float:
	""" How many blocks relics are above their own height as they float, once the air has stopped them. """
	return 0.16 * (1 - math.exp(-since / 14)) * math.sin(0.14 * since + 6.3 * share(band, 0.382))


def thrown_around(band: int, since: float) -> Pose:
	""" Out of the hero and up, then down to a ring where they float. """
	hop: float = (0.5 + 0.9 * share(band, 0.755)) * since / 5 * math.exp(1 - since / 5)
	out: float = (1.8 + 0.8 * share(band, 0.618)) * (1 - math.exp(-since / 5))
	return Pose(0.55 * min(since / 3, 1), (out, hop + floated(band, since), 0), tumbled(band, since))


def thrown_up(band: int, since: float) -> Pose:
	""" Straight up through the open roof, then out around the kiosk once they are over it. """
	up: float = (7.5 + 2 * share(band, 0.618)) * (1 - math.exp(-since / 7))
	out: float = 0.4 + (3.8 + 1.8 * share(band, 0.755)) * (1 - math.exp(-max(since - 6, 0) / 8))
	return Pose(1.4 * min(since / 6, 1), (out, up + 2 * floated(band, since), 0), tumbled(band, since))


def hovering(band: int, since: float) -> Pose:
	""" Around the climbing hero, never quite still, and nearer and nearer to leave room for the camera that comes closer. """
	out: float = 2.3 - 0.012 * since + 0.3 * (1 - math.exp(-since / 10)) * math.sin(0.10 * since + 6.3 * share(band, 0.618))
	return Pose(HOVER_SIZE, (out, 2 * floated(band, since), 0), tumbled(band, 60 + since))


def drawn_in(pose: Pose, since: float) -> Pose:
	""" What a pose at CONVERGE_TICK has become some ticks later, on the way back into the hero, faster and faster until IMPLODE_TICK. """
	left: float = 1 - ease_in(since / (IMPLODE_TICK - CONVERGE_TICK))
	east, up, south = pose.place
	return Pose(0.05 + (pose.size - 0.05) * left, (east * left, up * left, south * left), pose.turned)


RING: Flight = Flight("ring", THROW_BENDS, thrown_around)
FOUNTAIN: Flight = Flight("fountain", THROW_BENDS, thrown_up)
HOVER: Flight = Flight("hover", (8, 16, 24, 32, 40, 48), hovering)
RETURN: Flight = Flight("return", RETURN_BENDS, lambda band, since: drawn_in(hovering(band, 48), since))
""" What several levels share: out of the hero on the second heartbeat, seen from close or from afar, then around them from the cut on, and back into them. """


def downfall_events() -> list[tuple[int, str]]:
	""" Ticks and commands of the common downfall: the relics fly out of the roof, then climb with the hero and fall back into them. """
	return [
		*FOUNTAIN.events(BEAT_TICKS[1]),
		(BEAT_TICKS[1], f"particle end_rod ~ ~2 ~ 0.3 1.5 0.3 0.12 60 force {viewers()}"),
		*climb_events(),
	]


def ring_events() -> list[tuple[int, str]]:
	""" Ticks and commands of a downfall seen from close: the relics leave the hero for a ring that turns around them, at their height. """
	return [
		*RING.events(BEAT_TICKS[1]),
		(BEAT_TICKS[1], f"execute at {stage_entity('body')} run particle end_rod ~ ~1.2 ~ 0.3 0.6 0.3 0.1 30 force {viewers()}"),
		(BEAT_TICKS[1], spin(5)),
	]


def climb_events() -> list[tuple[int, str]]:
	""" Ticks and commands of the common climb, for relics that are already out. """
	return [
		(ORBIT_TICK, f"function {Mem.ctx.project_id}:prestige/stage/take_off"), *HOVER.events(ORBIT_TICK + 2),
		*RETURN.events(CONVERGE_TICK), *quickening_events(),
	]


def quickening_events() -> list[tuple[int, str]]:
	""" Ticks and commands that turn the relics faster and faster on their way back into the hero. """
	return [(CONVERGE_TICK + delay, spin(degrees)) for delay, degrees in ((0, 8), (8, 11), (15, 14), (22, 18))]


def roof_events() -> list[tuple[int, str]]:
	""" Ticks and commands that stand the heroes on the roof until the cut, each on a slab: the roof is open in the middle. """
	ns: str = Mem.ctx.project_id
	slab: str = f'Tags:["{ns}.prestige.stage","{ns}.prestige.slab"],block_state:"stone_brick_slab",brightness:{{sky:12,block:12}}'
	return [
		(SEAT_TICK + 1, leap(ROOF)),
		(SEAT_TICK + 1, f"execute at {stage_entity('body')} run summon block_display ~-0.5 ~-0.5 ~-0.5 {{{slab}}}"),
		(ORBIT_TICK, f"kill @e[type=block_display,tag={ns}.prestige.slab]"),
	]


def spin(degrees: float) -> str:
	""" Command that sets how much the relics turn around their hero every tick. """
	return f"data modify storage {Mem.ctx.project_id}:prestige stage.spin set value {degrees:g}"


def lift_off() -> str:
	""" Command that starts the climb of the heroes, and of the relics that are not anchored. """
	return f"scoreboard players set #lift_left {Mem.ctx.project_id}.data {2 * LIFT_RAMP}"


def leap(height: float) -> str:
	""" Command that takes the heroes and their relics up over the roof in one move, for a climb that starts there. """
	return f"function {Mem.ctx.project_id}:prestige/stage/leap {{height:{height:g}}}"

