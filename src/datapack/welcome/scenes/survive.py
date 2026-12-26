""" The market street of Ancienne Egypte 2013: an infected catches the friend beside the player, and the friend turns on them.

The player runs away from the three of them, to two archers who come to help.
"""
# Imports
from stewbeet import Mem

from ...utils.score import Cue
from .cast import ARTIGRRR, ENLANIEL, MIZANATHOS, RAGIEL, TREEKOZ, Regular
from .curve import Key, flight
from .physics import Box
from .player import AHEAD, Blow, Floor, Move, Place, Script, Take, record
from .scene import Act, Actor, Prop, Scene
from .shoot import DRAW, arrow
from .stage import lay

# Constants
FLOOR: float = 120
SHOT_TICK: int = 38
DRAW_TICKS: int = 20
ARROW_TICKS: int = 2
""" Time an arrow takes to reach an infected. """
SWORD_TICK: int = 44
""" The player puts their bow away. """
CAUGHT_TICK: int = 45
""" The friend is hit, and stands still until they turn. """
GUARD_TICK: int = 54
""" The player hits the infected who comes down the street. """
STUNG_TICK: int = 59
""" The one of the alley hits the player, who hits back at `REPLY_TICK`. """
REPLY_TICK: int = 64
TURNED_TICK: int = 66
STRUCK_TICK: int = 82
""" The friend hits the player. """
HELP_TICK: int = 101
""" The two archers shoot. """
LAST_TICK: int = 116
INFECTED_SPEED: float = 1.15
AUDIENCE: str = "@a[distance=..64]"
SWING: str = "swing @s mainhand whack 6"

SOLIDS: tuple[Box, ...] = (
	(6030, 110, 10040, 6100, FLOOR, 10073), (6063, 110, 10073, 6100, FLOOR, 10080), (6030, 110, 10073, 6058, FLOOR, 10080),
	(6063, 119, 10053, 6080, 126, 10059), (6063, 119, 10062, 6071, 121, 10071), (6064, 119, 10063, 6070, 126, 10070),
	(6050, 119, 10053, 6057, 124, 10065), (6057, 119, 10058, 6058, 121, 10059), (6059, 119, 10046, 6066, 121, 10048),
)
""" Ground, houses, minaret, stall, gravel and hedge around the street. """


# Functions
def spot(x: float, z: float) -> Place:
	return x, FLOOR, z


def actors() -> tuple[Actor, ...]:
	takes: dict[str, Take] = record(SCRIPTS, SOLIDS, Floor("sand", "sand"), last=LAST_TICK)
	helped: int = HELP_TICK + ARROW_TICKS
	return (
		survivor(takes["you"], "", "iron", "bow", is_viewer=True, acts=(
			*shoot(takes["you"], takes["runner"], SHOT_TICK),
			Act(SWORD_TICK, "item replace entity @s weapon.mainhand with diamond_sword"),
			*(Act(tick, SWING) for hit in (GUARD_TICK, REPLY_TICK) for tick in (hit - 3, hit)),
			*(Act(tick, sound("entity.player.attack.strong")) for tick in (GUARD_TICK, REPLY_TICK)),
			*(hurt(tick, "entity.player.hurt") for tick in (STUNG_TICK, STRUCK_TICK)),
		)),
		survivor(takes["friend"], TREEKOZ.profile, "leather", "stone_sword", acts=(
			hurt(CAUGHT_TICK, "entity.player.hurt"),
			*(Act(tick, f"""
damage @s 1
{sound("entity.zombie.hurt")}
particle lava ~ ~1 ~ 0.35 0.5 0.35 0 5 force {AUDIENCE}""") for tick in (CAUGHT_TICK + 5, CAUGHT_TICK + 12)),
			Act(TURNED_TICK, f"""
{clothes()}
particle firework ~ ~1 ~ 0 0 0 0.25 50 force {AUDIENCE}
{sound("entity.firework_rocket.twinkle")}"""),
			*(Act(tick, SWING) for tick in (CAUGHT_TICK + 3, CAUGHT_TICK + 7, STRUCK_TICK, STRUCK_TICK + 15, STRUCK_TICK + 20)),
		)),
		infected(takes["runner"], ARTIGRRR, (
			hurt(SHOT_TICK + ARROW_TICKS, "entity.arrow.hit"),
			hurt(GUARD_TICK, "entity.player.hurt"),
			*(Act(tick, SWING) for tick in (GUARD_TICK - 1, REPLY_TICK + 8, REPLY_TICK + 12)),
			hurt(helped, "entity.arrow.hit"),
		)),
		infected(takes["ambusher"], MIZANATHOS, (
			*(Act(tick, SWING) for tick in (CAUGHT_TICK, STUNG_TICK - 3, STUNG_TICK, STUNG_TICK + 3, STRUCK_TICK + 2)),
			hurt(REPLY_TICK, "entity.player.hurt"),
			hurt(helped, "entity.arrow.hit"),
		)),
		survivor(takes["west"], ENLANIEL.profile, "diamond", "bow", shoot(takes["west"], takes["runner"], HELP_TICK)),
		survivor(takes["east"], RAGIEL.profile, "golden", "bow", shoot(takes["east"], takes["ambusher"], HELP_TICK)),
	)


def survivor(take: Take, profile: str, metal: str, hand: str, acts: tuple[Act, ...], *, is_viewer: bool = False) -> Actor:
	equipment: str = f'equipment:{{mainhand:{{id:"{hand}"}},chest:{{id:"{metal}_chestplate"}}}}'
	return Actor(take.path, f"{profile},{equipment}".lstrip(","), acts=(*take.acts, *acts), is_viewer=is_viewer)


def infected(take: Take, who: Regular, acts: tuple[Act, ...]) -> Actor:
	return Actor(take.path, who.profile, acts=(Act(1, clothes()), *take.acts, *acts))


def clothes() -> str:
	""" Commands that put on somebody what the mode gives to the infected, who keep their own head. """
	asset: str = f"{Mem.ctx.project_id}:zombie_armor"
	return "\n".join(("item replace entity @s weapon.mainhand with air", *(
		f'item replace entity @s armor.{slot} with rotten_flesh[equippable={{slot:"{slot}",asset_id:"{asset}"}}]'
		for slot in ("chest", "legs", "feet")
	)))


def hurt(tick: int, noise: str) -> Act:
	""" A hit, with the blood of the mode. """
	return Act(tick, f"""
damage @s 1
particle block{{block_state:"redstone_wire"}} ~ ~1 ~ 0.35 0.5 0.35 0 100 force {AUDIENCE}
{sound(noise)}""")


def sound(name: str) -> str:
	return f"playsound minecraft:{name} ambient {AUDIENCE} ~ ~ ~ 1"


def shoot(archer: Take, target: Take, tick: int) -> tuple[Act, ...]:
	""" The bow is drawn during `DRAW_TICKS`, then lets a real arrow go. """
	hand, goal = archer.path[tick], target.path[tick + ARROW_TICKS]
	shot: Prop = arrow((hand.x, hand.y + 1.5, hand.z), (goal.x, goal.y + 1.2, goal.z))
	return (
		*(Act(tick - DRAW_TICKS + delay, f"""
item replace entity @s weapon.mainhand with \
crossbow[charged_projectiles=[{{id:"arrow"}}],item_model="{Mem.ctx.project_id}:welcome/{look}"]""") for delay, look in DRAW.items()),
		Act(tick, f"""
item replace entity @s weapon.mainhand with bow
{lay(shot)}
playsound minecraft:entity.arrow.shoot ambient {AUDIENCE} ~ ~ ~ 0.6"""),
	)


# Scripts
SCRIPTS: dict[str, Script] = {
	"you": Script(
		start=Key(0, 6060.4, FLOOR, 10062.6, 0, 3),
		moves=(
			Move(0, to=(spot(6060.3, 10058),), at="runner", keys="use"),
			Move(SHOT_TICK, to=(spot(6063, 10064),), keys=""),
			Move(43, to=(spot(6057, 10064),)),
			Move(CAUGHT_TICK + 1, at="friend"),
			Move(CAUGHT_TICK + 3, at="runner"),
			Move(51, to=(spot(6059.5, 10067),), keys="sprint"),
			Move(GUARD_TICK + 1, to=(spot(6064, 10060),), at="ambusher", keys=""),
			Move(STUNG_TICK + 2, to=(spot(6064, 10060),), keys="sprint"),
			Move(REPLY_TICK + 1, to=(spot(6058.8, 10056),), keys=""),
			Move(TURNED_TICK + 3, to=(spot(6062, 10057),), at="friend"),
			Move(TURNED_TICK + 8, to=(spot(6058.8, 10055),)),
			Move(TURNED_TICK + 13, to=(spot(6060.5, 10055),)),
			Move(STRUCK_TICK + 2, to=(spot(6059.7, 10053), spot(6059.7, 10046)), at=AHEAD, keys="sprint"),
		),
		jumps=(48, STRUCK_TICK + 11),
		blows=(
			Blow(STUNG_TICK, source=spot(6062, 10060.6), power=0.2, rise=0.2),
			Blow(STRUCK_TICK, source=spot(6060.4, 10062.5), power=0.6, rise=0.33),
		),
	),
	"friend": Script(
		start=Key(0, 6062.2, FLOOR, 10061.4, 0, 3),
		moves=(
			Move(0, to=(), at="runner", keys=""),
			Move(20, to=(spot(6062.2, 10065),)),
			Move(27, to=(spot(6062.2, 10058),)),
			Move(34, to=(spot(6062.2, 10065),)),
			Move(40, to=(spot(6062.2, 10058),)),
			Move(CAUGHT_TICK, to=(spot(6062.4, 10066),), at="ambusher"),
			Move(CAUGHT_TICK + 9, to=(spot(6066, 10062),), at=(6060.8, 119, 10060)),
			Move(CAUGHT_TICK + 13, to=(spot(6061, 10066),)),
			Move(CAUGHT_TICK + 17, to=(spot(6066, 10061),)),
			Move(TURNED_TICK, to=(spot(6059, 10063),)),
			Move(TURNED_TICK + 3, at="you"),
			Move(TURNED_TICK + 6, to=(spot(6060.8, 10055),), keys="sprint"),
			Move(STRUCK_TICK, to=(spot(6057, 10058),), keys=""),
			Move(STRUCK_TICK + 3,to=(spot(6060.8, 10048),), keys="sprint"),
		),
		jumps=(STRUCK_TICK + 13,),
		blows=(Blow(CAUGHT_TICK, source=spot(6063.7, 10060.6), power=0.25, rise=0.35),),
	),
	"runner": Script(
		start=Key(0, 6065.5, FLOOR, 10072.2, 90, 3),
		moves=(
			Move(0, to=(), at="you"),
			Move(3, to=(spot(6062.6, 10071), spot(6058.6, 10067.5), spot(6059, 10061)), keys="sprint"),
			Move(SHOT_TICK + ARROW_TICKS + 2, to=(spot(6063, 10064),)),
			Move(48, to=(spot(6057, 10061),)),
			Move(GUARD_TICK + 2, to=(spot(6063.5, 10065),)),
			Move(GUARD_TICK + 8, to=(spot(6056.5, 10063.5),)),
			Move(REPLY_TICK + 3, to=(spot(6062, 10061),), keys=""),
			Move(REPLY_TICK + 7, to=(spot(6055, 10062),)),
			Move(REPLY_TICK + 10, to=(spot(6058.4, 10057), spot(6058.2, 10047)), keys="sprint"),
		),
		jumps=(11, 74, 90),
		blows=(
			Blow(SHOT_TICK + ARROW_TICKS, source=spot(6059.6, 10059), power=0.25, rise=0.3),
			Blow(GUARD_TICK, source=spot(6059.4, 10062), power=0.4, rise=0.33),
			Blow(HELP_TICK + ARROW_TICKS, source=spot(6057.6, 10050), power=0.3, rise=0.36),
		),
		speed=INFECTED_SPEED,
	),
	"ambusher": Script(
		start=Key(0, 6072, FLOOR, 10060.5, 90, 3),
		moves=(
			Move(0, to=(), at="friend"),
			Move(17, to=(spot(6060, 10060.4),), keys="sprint"),
			Move(CAUGHT_TICK, to=(spot(6068, 10060),), at="you", keys=""),
			Move(CAUGHT_TICK + 4, to=(spot(6058, 10060.3),), keys="sprint"),
			Move(STUNG_TICK, to=(spot(6067, 10060),), keys=""),
			Move(STRUCK_TICK - 4, to=(spot(6061.6, 10059.9), spot(6062.3, 10047)), keys="sprint"),
		),
		jumps=(30, 52, 93),
		blows=(
			Blow(REPLY_TICK, source=spot(6060.1, 10061.5), power=0.5, rise=0.36),
			Blow(HELP_TICK + ARROW_TICKS, source=spot(6062, 10050), power=0.3, rise=0.36),
		),
		speed=INFECTED_SPEED,
	),
	"west": Script(
		start=Key(0, 6046, FLOOR, 10050.5, -90, 3),
		moves=(
			Move(0, to=(), at=AHEAD),
			Move(38, to=(spot(6057.4, 10050.2),), keys="sprint"),
			Move(HELP_TICK - DRAW_TICKS, to=(spot(6060, 10051),), at="runner", keys="use"),
			Move(HELP_TICK + 2, to=(spot(6057.8, 10060),), keys="sprint"),
		),
	),
	"east": Script(
		start=Key(0, 6074, FLOOR, 10050.5, 90, 3),
		moves=(
			Move(0, to=(), at=AHEAD),
			Move(38, to=(spot(6062.2, 10050.4),), keys="sprint"),
			Move(HELP_TICK - DRAW_TICKS, to=(spot(6060, 10051),), at="ambusher", keys="use"),
			Move(HELP_TICK + 2, to=(spot(6063, 10060),), keys="sprint"),
		),
	),
}

# Scenes
SURVIVE: Scene = Scene(
	id="survive",
	camera=flight(
		Key(0, 6056, 131, 10044, -15, 32),
		Key(13, 6058.2, 126, 10050, -18, 22),
		Key(26, 6058.2, 122, 10059.2, -36, 9),
		Key(38, 6057.8, 121.6, 10060, -48, 5),
		Key(52, 6057.9, 121.4, 10059.8, -50, 3),
		Key(64, 6058.1, 121.3, 10059.4, -48, 1),
		Key(74, 6058.6, 121.2, 10057.6, -34, -1),
		Key(84, 6059.2, 121.2, 10055.7, -14, -3),
		Key(94, 6059.8, 121.2, 10052.8, -4, -5),
		Key(104, 6059.8, 121.6, 10047.7, 0, 0),
		Key(LAST_TICK, 6059.8, 121.8, 10047.4, 0, 2),
	),
	actors=actors,
	center=(6062, 120, 10062),
	cues=(
		Cue(tick=20, sound="entity.zombie.ambient", volume=0.7, pitch=0.8),
		Cue(tick=74, sound="entity.zombie.ambient", volume=1, pitch=1),
		Cue(tick=94, sound="entity.zombie.ambient", volume=0.8, pitch=1.1),
	),
	chunks="5984 10000 6111 10127",
)

