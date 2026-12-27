""" The bridge of Traitor Original: five friends run over it, and the last one shares a secret with whoever follows them. """
# Imports
from dataclasses import replace
from itertools import pairwise
from math import cos, sin

from stewbeet import Mem

from ....resource_pack.welcome.stage_items import HORN_LENGTH, HORNS
from ...utils.score import Cue
from .cast import GOLDVISION98, LUXIO, OFCHARA, STOUPY51, Regular
from .curve import Key, flight
from .physics import Box
from .player import Floor, Move, Place, Script, Take, record
from .scene import Act, Actor, Scene

# Constants
RAISE_TICK: int = 33
""" The hand of the traitor leaves for their mouth, where it stays from 26 to 39 ticks later. """
HUSH_TICKS: tuple[int, int] = (59, 77)
""" The emoji with a finger on its lips comes, then goes. """
HUSH_SIZE: float = 4
LINE_MIDDLE: float = 0.1625
""" Height of the middle of an emoji over the foot of its text display, at a size of 1. """
DRAW_TICK: int = 82
CAUGHT_TICK: int = 96
""" The friend turns around. """
HORN_STAGES: tuple[tuple[int, int], ...] = (
	(49, 1), (50, 2), (51, 3), (52, 4), (54, 6), (55, 7), (56, 8), (57, HORN_LENGTH),
	(CAUGHT_TICK, 6), (CAUGHT_TICK + 1, 3), (CAUGHT_TICK + 2, 0),
)
""" Pixels of horn out of the head of the traitor, from each of these ticks on. """
LAST_TICK: int = 116

LENS: Place = (2074.2, 123.8, 2080.1)
""" Where the camera waits for the secret, low enough for the horns to stand out against the sky. """

STEPS: tuple[tuple[int, float], ...] = (
	(2059, 126), (2062, 125), (2065, 124), (2074, 123), (2076, 122.5), (2078, 122), (2080, 122.5),
	(2084, 123), (2086, 123.5), (2088, 124), (2090, 123.5), (2095, 123),
)
""" Down the meadow, then over the bridge: where each step ends along x, and its height. """
HANDRAILS: tuple[Box, ...] = ((2068, 119, 2078.4, 2095, 126, 2078.6), (2068, 119, 2082.4, 2095, 126, 2082.6))


# Functions
def actors() -> tuple[Actor, ...]:
	path: tuple[Box, ...] = tuple((start, 119, 2078, end, height, 2083) for (start, _), (end, height) in pairwise(((2056, 0), *STEPS)))
	takes: dict[str, Take] = record({
		"archer": Script(start=Key(0, 2068.8, 123, 2080.6, -90), moves=(
			Move(0, to=((2078, 122, 2080.9), (2088.4, 123.5, 2080.4)), keys="sprint jump"),
			Move(60, at=(2110, 132, 2050), keys=""),
			Move(84, at="fighter"),
		)),
		"fighter": Script(start=Key(0, 2067.1, 123, 2079.8, -90), moves=(
			Move(0, to=((2076, 122, 2079.6), (2086.8, 124, 2079.4)), keys="sprint"),
			Move(5, keys="sprint jump"),
			Move(56, at="archer", keys=""),
		), jumps=(66, 90)),
		"porter": Script(start=Key(0, 2066.0, 123, 2081.4, -90), moves=(
			Move(0, to=((2077, 122, 2081.5), (2083.6, 124, 2081.3)), keys="sprint jump"),
			Move(58, at="archer", keys=""),
			Move(74, at=(2090, 123, 2060)),
		)),
		"victim": Script(start=Key(0, 2064.6, 124, 2080.2, -90), moves=(
			Move(0, to=((2074, 123, 2080.6), (2080.2, 123, 2080.9)), keys="sprint"),
			Move(7, keys="sprint jump"),
			Move(46, at="fighter", keys=""),
			Move(64, keys="sneak"),
			Move(67, keys=""),
			Move(70, keys="sneak"),
			Move(73, keys=""),
			Move(CAUGHT_TICK - 4, at="traitor"),
			Move(CAUGHT_TICK + 8, keys="sneak"),
			Move(CAUGHT_TICK + 11, keys=""),
		)),
		"traitor": Script(start=Key(0, 2063.4, 124, 2081.1, -90), moves=(
			Move(0, to=((2077, 122, 2080.9),), keys="sprint jump"),
			Move(38, to=(), at=LENS, keys=""),
			Move(48, at=(LENS[0], LENS[1] - 1, LENS[2])),
			Move(55, at=LENS),
			Move(74, at="victim"),
			Move(DRAW_TICK, to=((2077.4, 122, 2080.1), (2079.2, 122.5, 2079.9)), keys="sprint"),
			Move(CAUGHT_TICK, to=(), keys=""),
			Move(CAUGHT_TICK + 3, keys="sneak"),
			Move(CAUGHT_TICK + 6, keys=""),
			Move(CAUGHT_TICK + 7, at=(2077.4, 125, 2083.7)),
		)),
	}, solids=(*path, *HANDRAILS), floor=Floor("spruce_planks", "wood"), last=LAST_TICK)

	return (
		friend(takes["archer"], STOUPY51, gear("diamond", "iron", "iron", '{id:"bow",components:{enchantments:{power:1}}}')),
		friend(takes["fighter"], LUXIO, gear("iron", "diamond", "iron", '{id:"iron_sword",components:{enchantments:{sharpness:2}}}')),
		friend(takes["porter"], GOLDVISION98, gear("iron", "iron", "diamond", '{id:"water_bucket"}')),
		friend(takes["victim"], OFCHARA, gear("diamond", "diamond", "iron", '{id:"golden_apple"}')),
		traitor(takes["traitor"]),
		hush(),
	)


def friend(take: Take, who: Regular, equipment: str) -> Actor:
	return Actor(path=take.path, nbt=f"{who.profile},{equipment}", acts=take.acts)


def traitor(take: Take) -> Actor:
	return Actor(
		path=take.path,
		nbt=gear("iron", "diamond", "iron", '{id:"oak_planks"}'),
		acts=(
			*take.acts,
			# Whoever swings a spear lifts their hand to their face: this one is not drawn
			Act(RAISE_TICK, """
item replace entity @s weapon.mainhand with iron_spear[item_model="air"]
swing @s mainhand whack 72"""),
			*(Act(tick, f"item replace entity @s armor.head with {horns(length)}") for tick, length in HORN_STAGES),
			Act(DRAW_TICK - 4, """
item replace entity @s weapon.mainhand with diamond_sword[enchantments={sharpness:1}]
swing @s mainhand whack 30"""),
			Act(CAUGHT_TICK + 2, "item replace entity @s weapon.mainhand with apple"),
		),
		is_viewer=True,
	)


def horns(length: int) -> str:
	return f'stone[item_model="{Mem.ctx.project_id}:{HORNS}_{length}"]' if length else "air"


def gear(chest: str, legs: str, feet: str, hand: str) -> str:
	""" NBT of the kit of the mode, each piece of armour in iron or in diamond: only the iron ones are enchanted. """
	return "equipment:{" + ",".join((
		f"mainhand:{hand}",
		f"chest:{piece(chest, 'chestplate', 1)}", f"legs:{piece(legs, 'leggings', 2)}", f"feet:{piece(feet, 'boots', 2)}",
	)) + "}"


def piece(metal: str, name: str, protection: int) -> str:
	enchantments: str = f",components:{{enchantments:{{protection:{protection}}}}}" if metal == "iron" else ""
	return f'{{id:"{metal}_{name}"{enchantments}}}'


def hush() -> Actor:
	""" The emoji beside the head of the traitor. """
	place: Key = Key(0, 2075.8, 124.3, 2081.9)
	come, go = HUSH_TICKS
	return Actor(
		path=(place, replace(place, tick=go + 4)),
		nbt=f'text:"\U0001f92b",billboard:"center",background:0,brightness:{{sky:15,block:15}},{shape(0, tilt=0)}',
		acts=(
			Act(come, pose(1.25 * HUSH_SIZE, tilt=0.35, ticks=3)), Act(come + 3, pose(HUSH_SIZE, tilt=0.14, ticks=3)),
			Act(come + 7, pose(HUSH_SIZE, tilt=-0.17, ticks=4)), Act(come + 12, pose(HUSH_SIZE, tilt=0.17, ticks=4)),
			Act(go, pose(0, tilt=0.5, ticks=3)),
		),
		entity="text_display",
	)


def pose(size: float, tilt: float, ticks: int) -> str:
	return f"data merge entity @s {{start_interpolation:0,interpolation_duration:{ticks},{shape(size, tilt)}}}"


def shape(size: float, tilt: float) -> str:
	""" Transformation of a line of text that grows and turns around its middle.

	Args:
		tilt: Radians, to the left of whoever reads it.
	"""
	middle: float = LINE_MIDDLE * size
	return f"""
transformation:{{translation:[{middle * sin(tilt):.3f}f,{-middle * cos(tilt):.3f}f,0f],scale:[{size}f,{size}f,{size}f],\
left_rotation:{{axis:[0f,0f,1f],angle:{tilt}f}},right_rotation:{{axis:[0f,0f,1f],angle:0f}}}}""".strip()


# Scenes
BETRAY: Scene = Scene(
	id="betray",
	camera=flight(
		Key(0, 2055.0, 131.0, 2083.0, -103, 16),
		Key(12, 2061.0, 128.8, 2081.6, -97, 12),
		Key(26, 2066.4, 126.6, 2080.6, -92, 8),
		Key(36, 2070.4, 125.3, 2080.2, -89, 4),
		Key(44, 2073.0, 124.3, 2080.1, -87, -6),
		Key(50, 2073.95, 123.9, 2080.1, -85, -20),
		Key(56, *LENS, -84, -26),
		Key(70, 2074.3, 123.8, 2080.15, -83, -26),
		Key(76, 2074.2, 123.9, 2080.95, -92, -24),
		Key(82, 2074.35, 124.2, 2082.35, -118, -11),
		Key(88, 2075.3, 124.6, 2083.4, -137, -2),
		Key(96, 2076.8, 124.7, 2083.8, -147, -2),
		Key(LAST_TICK, 2077.5, 124.5, 2083.35, -145, -2),
	),
	actors=actors,
	center=(2076, 123, 2080),
	cues=(
		Cue(tick=45, sound="block.chorus_flower.grow", pitch=1.1),
		Cue(tick=54, sound="block.sniffer_egg.hatch", volume=0.45, pitch=0.9),
		Cue(tick=60, sound="entity.baby_cat.hiss", volume=0.5, pitch=0.75),
		Cue(tick=DRAW_TICK, sound="block.grindstone.use", pitch=1.7),
		Cue(tick=CAUGHT_TICK, sound="entity.villager.ambient", volume=0.8, pitch=1.1),
	),
	chunks="2000 2000 2191 2159",
)

