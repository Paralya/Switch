""" Pillars of Fortune on the snowy map: everybody receives an item, and a bucket of water saves somebody from a long fall. """
# Imports
from collections.abc import Iterator
from dataclasses import dataclass

from stewbeet import Mem

from ...utils.score import Cue
from .cast import AIRDOX, ARTIGRRR, REDEMOLES, THITANAS, TREEKOZ
from .curve import Key, flight
from .physics import Block, Box
from .player import Blow, Floor, Move, Place, Script, Take, record
from .scene import Act, Actor, Prop, Scene
from .stage import lay

# Constants
GIFT_TICK: int = 26
""" Everybody receives an item, as they do every three seconds of a game. """
TAKEN_TICK: int = 40
""" The items are in their hands. """
SHOT_TICK: int = 33
THROW_TICK: int = 42
BLOW_TICK: int = 47
""" The wind charge bursts on the player who watches. """
POUR_TICK: int = 80
SPLASH_TICK: int = 82
""" The game shows them in the water, two ticks after they land. """
SCOOP_TICK: int = 86

TOP: int = 140
""" Height of the last block of the pillars. """
ICE: int = 111
""" Height of the feet of somebody who stands on the ground. """
LANDING: Place = (10047.5, ICE, -11951.5)
BURST: Place = (10050.9, 142, -11948.8)
LENS: Place = (10042.6, 112.5, -11951.6)
""" Where the camera is once the player has something to show it. """
SPOTS: tuple[tuple[int, int], ...] = (
	(10050, -11941), (10041, -11946), (10041, -11955), (10050, -11960), (10058, -11955), (10058, -11946),
)
""" Where the mode puts the pillars of six players, x and z. """
SOLIDS: tuple[Box, ...] = (
	(10000, 100, -12000, 10100, ICE, -11900), *((x, ICE, z, x + 1, TOP + 1, z + 1) for x, z in SPOTS),
)


# Classes
@dataclass(frozen=True)
class Placed:
	""" A block that somebody placed, at tick 0 when it was there before. """
	block: str
	tick: int
	place: Block


# Functions
def line(start: Block, step: Block, **ticks: int) -> tuple[Placed, ...]:
	""" Blocks placed one after the other in a direction, each with its tick. """
	return tuple(
		Placed(block, tick, (start[0] + rank * step[0], start[1] + rank * step[1], start[2] + rank * step[2]))
		for rank, (block, tick) in enumerate(ticks.items())
	)


BRIDGE: tuple[Placed, ...] = line(
	(10050, TOP, -11942), (0, 0, -1),
	hay_block=0, bookshelf=0, melon=0, emerald_ore=0, jukebox=5, sponge=12, target=19, tnt=26, jack_o_lantern=33,
)
PATH: tuple[Placed, ...] = line(
	(10042, TOP, -11946), (1, 0, 0), crafting_table=0, pink_wool=0, coal_ore=15, beehive=30, loom=44,
)
TOWER: tuple[Placed, ...] = line(
	(10058, TOP + 1, -11955), (0, 1, 0), note_block=0, red_wool=12, chiseled_bookshelf=27, honeycomb_block=43,
)
PORCH: tuple[Placed, ...] = line((10050, TOP, -11959), (0, 0, 1), cobblestone=0, pumpkin=0, moss_block=17)
STEP: tuple[Placed, ...] = line((10057, TOP, -11946), (-1, 0, 0), oak_planks=0, bamboo_block=11)
LEDGE: tuple[Placed, ...] = line((10042, TOP, -11955), (1, 0, 0), barrel=0)
BLOCKS: tuple[Placed, ...] = (*BRIDGE, *PATH, *TOWER, *PORCH, *STEP, *LEDGE)


def back(*ticks: int) -> Iterator[Move]:
	""" Steps of somebody who builds backwards: a few strides from each tick on, then crouched up to the edge. """
	for tick in ticks:
		yield Move(tick, keys="back")
		yield Move(tick + 4, keys="back sneak")


def actors() -> tuple[Actor, ...]:
	ns: str = Mem.ctx.project_id
	takes: dict[str, Take] = record({
		"hero": Script(start=Key(0, 10050.5, 141, -11944.7, 0, 78), moves=(
			# Far below: whoever looks there while they walk backwards sees the edge they build from
			Move(0, at=(10050.5, 44, -11928), keys="back sneak"),
			*back(6, 13, 20, 27),
			# Back and forth along what they have built, to dodge the next arrow
			Move(SHOT_TICK + 5, to=((10050.5, 141, -11944),), at="archer", keys=""),
			Move(SHOT_TICK + 10, to=((10050.5, 141, -11954),)),
			Move(BLOW_TICK - 1, to=()),
			Move(BLOW_TICK + 3, at="enemy"),
			Move(BLOW_TICK + 9, at=(LANDING[0], 60, LANDING[2] + 0.1)),
			Move(SCOOP_TICK + 2, to=((10045.8, ICE, -11951.9),), at="enemy"),
			Move(94, at=LENS),
			Move(100, at=(LENS[0], LENS[1], LENS[2] - 1.5)),
			Move(104, at=(LENS[0], LENS[1], LENS[2] + 1.2)),
			Move(108, at=LENS),
		), blows=(Blow(BLOW_TICK - 1, source=BURST, power=0.54, rise=0.2),)),
		"archer": Script(start=Key(0, 10041.6, 141, -11954.4, -60, 0), moves=(
			Move(0, to=((10048, 141, -11954.3),), at="hero", keys="use"),
			Move(13, to=((10036, 141, -11954.7),)),
			Move(SHOT_TICK, to=(), keys=""),
		)),
		"crosser": Script(start=Key(0, 10043.7, 141, -11945.5, 90, 78), moves=(
			Move(0, at=(10026, 44, -11945.5), keys="back sneak"),
			*back(17, 32, 46),
		)),
		"climber": Script(start=Key(0, 10058.5, 142, -11954.5, 100, 86), moves=(
			Move(0, at=(10058.4, 100, -11954.5)),
			Move(14, at="hero"),
			Move(21, at=(10058.4, 100, -11954.5)),
			Move(30, at="newbie"),
			Move(37, at=(10058.4, 100, -11954.5)),
			Move(46, at="hero"),
		), jumps=(8, 23, 39, 54)),
		"newbie": Script(start=Key(0, 10050.5, 141, -11957.6, 180, 78), moves=(
			Move(0, at=(10050.5, 44, -11976), keys="back sneak"),
			*back(19),
			Move(GIFT_TICK + 5, to=((10050.5, 141, -11964),), at="climber", keys=""),
			Move(44, to=((10050.5, 141, -11951),), at="hero"),
			Move(50, to=(), keys="sneak"),
		)),
		"enemy": Script(start=Key(0, 10057.7, 141, -11945.5, -90, 78), moves=(
			Move(0, at=(10074, 44, -11945.5), keys="back sneak"),
			*back(13),
			Move(GIFT_TICK + 3, at="hero", keys="sneak"),
			Move(GIFT_TICK + 7, at=(10026, 141, -11945.5), keys="back"),
			Move(THROW_TICK - 4, to=((10050, 141, -11945.5),), at="hero", keys=""),
			Move(THROW_TICK - 1, to=((10063, 141, -11945.5),)),
			Move(THROW_TICK + 9, to=()),
		), jumps=(THROW_TICK + 10,)),
	}, solids=SOLIDS, floor=Floor("oak_planks", "wood"), blocks=frozenset(each.place for each in BLOCKS if not each.tick),
		placed={each.place: each.tick for each in BLOCKS})

	return (
		hero(takes["hero"]),
		Actor(takes["archer"].path, f'{ARTIGRRR.profile},{gear("bow", chest="golden_chestplate")}', (
			*takes["archer"].acts, bow(1, is_drawn=True), bow(SHOT_TICK, is_drawn=False), *gift("cake"),
			# Into the target that the player has just placed
			*fly(SHOT_TICK, 4, (10042.1, 142.4, -11953.9), (10049.7, 140.6, -11947.7), ARROW),
		)),
		Actor(takes["crosser"].path, f'{TREEKOZ.profile},{gear("coal_ore")}', (
			*takes["crosser"].acts, *build(PATH, then="diamond_ore"), *gift("trident"),
		)),
		Actor(takes["climber"].path, f'{AIRDOX.profile},{gear("red_wool", head="turtle_helmet")}', (
			*takes["climber"].acts, *build(TOWER, then="gold_block"), *gift("golden_apple"),
		)),
		Actor(takes["newbie"].path, f'{REDEMOLES.profile},{gear("moss_block", legs="leather_leggings")}', (
			*takes["newbie"].acts, *build(PORCH, then="air"), *gift("dead_bush"), hold(TAKEN_TICK, "dead_bush"),
		)),
		Actor(takes["enemy"].path, f'{THITANAS.profile},{gear("bamboo_block", feet="diamond_boots")}', (
			*takes["enemy"].acts, *build(STEP, then="air"), *gift("wind_charge"), hold(TAKEN_TICK, "wind_charge"),
			Act(THROW_TICK, "swing @s mainhand whack 6"), hold(THROW_TICK, "air"),
			*fly(THROW_TICK, BLOW_TICK - THROW_TICK, (10055.6, 142.4, -11945.4), BURST, WIND_CHARGE),
			Act(BLOW_TICK, f"particle gust_emitter_small {BURST[0]} {BURST[1]} {BURST[2]} 0 0 0 0 1 force @a[distance=..64]"),
			Act(BLOW_TICK, f"kill @e[type=item_display,tag={ns}.welcome.prop,x={BURST[0]},y={BURST[1]},z={BURST[2]},distance=..0.5]"),
		)),
	)


def hero(take: Take) -> Actor:
	ns: str = Mem.ctx.project_id
	x, y, z = LANDING
	water: Prop = Prop(x, y + 0.5, z, f'item:{{id:"stone",components:{{item_model:"{ns}:welcome/water"}}}}', entity="item_display")
	return Actor(
		path=take.path,
		nbt=gear("jukebox", feet="chainmail_boots"),
		acts=(
			Act(1, "\n".join(lay(pillar(*spot)) for spot in SPOTS)),
			*take.acts, *build(BRIDGE, then="slime_block"), *gift("water_bucket"),
			Act(BLOW_TICK, "damage @s 1"),
			hold(BLOW_TICK + 8, "water_bucket"),
			Act(POUR_TICK, f"swing @s mainhand whack 6\n{lay(water)}"),
			hold(POUR_TICK, "bucket"),
			Act(SPLASH_TICK, "particle splash ~ ~0.9 ~ 0.3 0.1 0.3 0.1 90 force @a[distance=..64]"),
			Act(SCOOP_TICK, f"swing @s mainhand whack 6\nkill @e[type=item_display,tag={ns}.welcome.prop,distance=..2]"),
			hold(SCOOP_TICK, "water_bucket"),
		),
		is_viewer=True,
	)


def gear(hand: str, **pieces: str) -> str:
	return "equipment:{" + ",".join(f'{slot}:{{id:"{item}"}}' for slot, item in {"mainhand": hand, **pieces}.items()) + "}"


def build(blocks: tuple[Placed, ...], then: str) -> Iterator[Act]:
	""" The arm of somebody who places blocks, the blocks, and the one they take in hand after each.

	Args:
		then: What they hold after the last one.
	"""
	placed: list[Placed] = [each for each in blocks if each.tick]
	for each, following in zip(placed, [*(each.block for each in placed[1:]), then], strict=True):
		yield Act(each.tick, f"swing @s mainhand whack 6\n{lay(prop(each))}")
		yield hold(each.tick + 2, following)


def prop(placed: Placed) -> Prop:
	return Prop(*placed.place, f'block_state:"minecraft:{placed.block}"')


def pillar(x: int, z: int) -> Prop:
	return Prop(x + 0.5, 110, z + 0.5, f"""
item:{{id:"stone",components:{{item_model:"{Mem.ctx.project_id}:welcome/pillar"}}}},width:3f,height:32f,view_range:8f,\
transformation:{{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}""".strip(),
		entity="item_display")


def hold(tick: int, item: str) -> Act:
	return Act(tick, f"item replace entity @s weapon.mainhand with {item}")


def bow(tick: int, *, is_drawn: bool) -> Act:
	model: str = f"{Mem.ctx.project_id}:welcome/drawn_bow" if is_drawn else "minecraft:bow"
	return hold(tick, f'crossbow[charged_projectiles=[{{id:"arrow"}}],item_model="{model}"]')


def gift(item: str) -> tuple[Act, ...]:
	""" An item appears over the head of a player, follows them, then falls into their hands. """
	ns: str = Mem.ctx.project_id

	def change(tick: int, look: str) -> Act:
		return Act(tick, f"execute on passengers run data merge entity @s {{start_interpolation:0,interpolation_duration:3,{look}}}")

	return (
		Act(GIFT_TICK - 1, f"""
summon item_display ~ ~ ~ {{Tags:["global.ignore.kill","{ns}.welcome.prop"],item:{{id:"{item}"}},item_display:"gui",billboard:"center",\
brightness:{{sky:15,block:15}},{shape(0)}}}
ride @e[type=item_display,tag={ns}.welcome.prop,distance=..0.1,limit=1] mount @s"""),
		change(GIFT_TICK, shape(1.7, 0.95)),
		change(TAKEN_TICK - 3, shape(0.3, -0.8)),
		Act(TAKEN_TICK, "execute on passengers run kill @s"),
	)


def shape(size: float, height: float = 0) -> str:
	still: str = "left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]"
	return f"transformation:{{translation:[0f,{height}f,0f],{still},scale:[{size}f,{size}f,{size}f]}}"


ARROW: str = """
item:{id:"arrow"},transformation:{translation:[0f,0f,0f],scale:[1.3f,1.3f,1.3f],\
left_rotation:{axis:[0f,1f,0f],angle:1.5708f},right_rotation:{axis:[0f,0f,1f],angle:0.7854f}},Rotation:[-51f,-10f]""".strip()
WIND_CHARGE: str = f'item:{{id:"wind_charge"}},billboard:"center",{shape(0.9)}'


def fly(tick: int, length: int, start: Place, end: Place, nbt: str) -> tuple[Act, Act]:
	""" An item that somebody shoots or throws, and that stays where it ends.

	Args:
		length: Ticks it takes.
	"""
	x, y, z = start
	flying: str = f"@e[type=item_display,tag={Mem.ctx.project_id}.welcome.prop,distance=..0.5]"
	return (
		Act(tick, lay(Prop(x, y, z, f"teleport_duration:{length},{nbt}", entity="item_display"))),
		Act(tick + 1, f"execute positioned {x} {y} {z} run tp {flying} {end[0]} {end[1]} {end[2]}"),
	)


# Scenes
PILLARS: Scene = Scene(
	id="pillars",
	camera=flight(
		Key(0, 10010, 157, -11951.5, -90, 17),
		Key(12, 10024, 151.8, -11951.0, -90, 16),
		Key(26, 10035.0, 147.3, -11950.4, -86, 11),
		Key(33, 10038.4, 145.4, -11950.3, -88, 7),
		Key(40, 10041.3, 144.3, -11950.3, -93, 6),
		Key(47, 10043.4, 143.8, -11950.2, -91, 7),
		Key(53, 10044.7, 144.3, -11950.4, -96, 22),
		Key(58, 10045.0, 142.5, -11950.7, -99, 33),
		Key(64, 10045.0, 137.6, -11951.1, -96, 38),
		Key(70, 10044.8, 130.3, -11951.4, -94, 35),
		Key(75, 10044.5, 122.3, -11951.5, -93, 26),
		Key(79, 10043.9, 114.9, -11951.5, -93, 13),
		Key(83, 10043.6, 112.8, -11951.5, -93, -4),
		Key(88, 10043.4, 112.4, -11951.5, -93, -15),
		Key(97, 10042.2, 112.4, -11951.6, -92, -15),
		Key(106, *LENS, -92, -7),
		Key(116, 10042.8, 112.5, -11951.6, -92, -7),
	),
	actors=actors,
	center=(10050, 126, -11950),
	cues=(
		Cue(tick=5, sound="block.wood.place"),
		Cue(tick=12, sound="block.sponge.place"),
		Cue(tick=19, sound="block.wood.place", pitch=1.2),
		Cue(tick=26, sound="block.grass.place"),
		Cue(tick=GIFT_TICK, sound="entity.item.pickup", volume=0.7),
		Cue(tick=GIFT_TICK + 1, sound="entity.item.pickup", volume=0.5, pitch=1.3),
		Cue(tick=GIFT_TICK + 2, sound="entity.item.pickup", volume=0.4, pitch=0.8),
		Cue(tick=33, sound="block.wood.place"),
		Cue(tick=SHOT_TICK, sound="entity.arrow.shoot", volume=0.6),
		Cue(tick=SHOT_TICK + 5, sound="entity.arrow.hit", volume=0.8),
		Cue(tick=THROW_TICK, sound="entity.wind_charge.throw", volume=0.6),
		Cue(tick=BLOW_TICK, sound="entity.wind_charge.wind_burst", volume=0.7),
		Cue(tick=BLOW_TICK + 1, sound="entity.player.hurt", volume=0.5),
		# The air of the fall: it grows, then stops right before the water
		Cue(tick=56, sound="entity.breeze.inhale", pitch=0.6),
		Cue(tick=POUR_TICK, sound="item.bucket.empty"),
		Cue(tick=SPLASH_TICK, sound="entity.player.splash.high_speed", volume=0.8),
		Cue(tick=SCOOP_TICK, sound="item.bucket.fill"),
	),
	chunks="9984 -12016 10111 -11889",
	props=tuple(prop(each) for each in BLOCKS if not each.tick),
)

