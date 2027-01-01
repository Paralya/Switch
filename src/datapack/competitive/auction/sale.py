""" The end of an auction: going once, twice, three times, then the hammer falls and the object flies to the player who bid last. """
# Imports
import math

from stewbeet import JsonDict, Mem, TextComponent, write_function

from ...utils.easing import ease_in, ease_in_out, ease_out, overshoot, tween
from ...utils.score import Cue, Part, play, score_events
from ...utils.timeline import timeline_start, write_timeline
from ..ceremony.displays import floats
from ..definitions import Trigger
from ..history import note
from ..objects.common import group_name
from ..objects.definitions import OBJECTS
from ..signs import on_signs
from ..texts import ATTACHED, LANGS, QUIET, chat_button, dumps, per_lang, tell, value
from ..topaz import TOPAZ
from .bids import CALL_SIZE, bid_item
from .definitions import CALLS, STAND, shrine_middle
from .displays import LIT, moving, pose, shown, tags
from .opening import SOLD_SIZE, flight

# Constants
CALL_WORDS: dict[str, tuple[str, ...]] = {"fr": ("Une fois...", "Deux fois...", "Trois fois..."), "en": ("Going once...", "Going twice...", "Going three times...")}

SWING_TICKS: int = 4
HIT_TICK: int = 14
GIVE_TICK: int = 30
GIVE_TICKS: int = 14
END_TICK: int = 98
""" The hammer strikes, the object leaves for its owner, for this long, then the players go back to the vote. """

RETURN_TICK: int = 6
RETURN_TICKS: int = 22
UNSOLD_TICKS: int = 60
""" An object nobody wants leaves for its shrine, for this long, then the players go back to the vote. """

HAMMER_SIZE: float = 3.2
RAISED: tuple[float, float, float] = (-55, 2.6, 2.4)
STRUCK: tuple[float, float, float] = (45, 0.76, 0.95)
LIFTED: tuple[float, float, float] = (-30, 2.6, 2.2)
""" (degrees, x, y) of the hammer before it strikes, as it does, then as it goes away. """


# Functions
def hammer_pose(degrees: float, x: float, y: float, size: float = HAMMER_SIZE) -> str:
	""" The hammer, whose head points up at -45 degrees and to its left at 45, as a display shows the picture of an item mirrored.
	It turns to face each player, who all see it strike sideways.

	Args:
		x: Blocks from the middle of the stand to the one of the hammer, toward the right of the screen.
		y: Blocks above the top of the stand.
	"""
	half: float = math.radians(degrees) / 2
	return f"transformation:{{translation:{floats(x, y, 0)},left_rotation:{floats(0, 0, math.sin(half), math.cos(half))},right_rotation:{floats(0, 0, 0, 1)},scale:{floats(size, size, size)}}}"


def write_sale() -> None:
	""" Write auction/sale/call_<rank>, then auction/sale/start, run when the clock is at 0. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/sale"
	for rank in range(len(CALLS)):
		texts: dict[str, JsonDict] = {lang: {"text": words[rank], "color": "gold", "bold": True} for lang, words in CALL_WORDS.items()}
		effect: str = shown("effect", ",limit=1")
		write_function(f"{path}/say_{rank}", f"scoreboard players set @s {ns}.competitive.note {CALLS[0] - CALLS[1]}\n{per_lang('title @s actionbar TEXT', **texts)}")
		write_function(f"{path}/call_{rank}", f"""
execute if score #bidder {ns}.competitive matches 0 run return 0
scoreboard players set #called {ns}.competitive 1
{on_signs(f"data modify entity {effect} text set value TEXT", **texts)}
data merge entity {effect} {moving(3, pose(CALL_SIZE))}
execute as {ATTACHED} run function {path}/say_{rank}
{play(ATTACHED, "block.note_block.basedrum", 1, 0.7 + 0.15 * rank)}
{play(ATTACHED, "block.wood.place", 1, 0.6 + 0.1 * rank)}
""")

	write_function(f"{path}/start", f"""
scoreboard players set #auction {ns}.competitive 3
clear {ATTACHED} {bid_item()}
title {ATTACHED} actionbar ""
{chr(10).join(f"bossbar remove {ns}:auction/{lang}" for lang in LANGS)}
tag {shown("prize")} remove {ns}.auction.hovering
execute store result storage {ns}:competitive temp.group int 1 run scoreboard players get #bidder {ns}.competitive
scoreboard players set #sold {ns}.competitive 0
function {path}/deliver with storage {ns}:competitive temp
execute if score #sold {ns}.competitive matches 0 run return run function {path}/start_unsold
{timeline_start("auction_sold")}
""")
	write_function(f"{path}/deliver", f"""
# Nobody bid, or the host removed the group that did
$execute unless data storage {ns}:competitive members[{{group:$(group)}}] run return fail
scoreboard players set #sold {ns}.competitive 1
{chr(10).join(f"$execute if score #lot {ns}.competitive matches {rank} run scoreboard players add #group_$(group) {ns}.competitive.own_{thing.key} 1" for rank, thing in enumerate(OBJECTS))}
execute store result storage {ns}:competitive temp.rank int 1 run scoreboard players get #bag_rank {ns}.competitive
function {path}/take_out with storage {ns}:competitive temp

data modify storage {ns}:competitive temp.aimed set from storage {ns}:competitive auction.object
execute as @a[tag={ns}.auction.leader,limit=1] run function {path}/write_deed
""")
	write_function(f"{path}/write_deed", note("auction", aimed=True, amount="#bid"))
	write_function(f"{path}/take_out", f"$data remove storage {ns}:competitive auction_bag[$(rank)]")
	write_sold()
	write_unsold()


def write_sold() -> None:
	""" Write the hammer, the word of the end and the gift of the object. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/sale"
	x, y, z = STAND
	prize, leader = shown("prize", ",limit=1"), f"@a[tag={ns}.auction.leader,tag=!detached,limit=1]"
	middle: str = f"{x} {y - 0.9} {z}"

	write_function(f"{path}/raise_hammer", f"""
kill {shown("sign")}
summon item_display {x} 101 {z} {{{tags("hammer")},billboard:"vertical",{LIT},item:{{id:"minecraft:mace"}},item_display:"gui",{hammer_pose(*RAISED, size=0)}}}
""")
	hammer: str = shown("hammer", ",limit=1")

	def swung(part: float) -> str:
		degrees, right, up = (here + (there - here) * part for here, there in zip(RAISED, STRUCK, strict=True))
		return hammer_pose(degrees, right, up)

	sold: dict[str, JsonDict] = {"fr": {"text": "ADJUGÉ !", "color": "gold", "bold": True}, "en": {"text": "SOLD!", "color": "gold", "bold": True}}
	owner: dict[str, list[object]] = {lang: ["", group_name("auction.leader", lang), {"text": " pour " if lang == "fr" else " for ", "color": QUIET}, value("#bid"), TOPAZ] for lang in LANGS}
	write_function(f"{path}/say_sold", f"""
title @s times 1 60 14
{per_lang("title @s subtitle TEXT", **owner)}
{per_lang("title @s title TEXT", **sold)}
""")
	write_function(f"{path}/hit", f"""
execute as {ATTACHED} run function {path}/say_sold
particle dust_pillar{{block_state:"gold_block"}} {middle} 1.4 0.1 1.4 0.4 90 force
particle item{{item:{{id:"minecraft:paper",components:{{"minecraft:item_model":"{ns}:topaz"}}}}}} {x} {y} {z} 0.9 0.4 0.9 0.16 60 force
particle flash{{color:-13312}} {x} {y} {z} 0 0 0 0 1 force
kill {shown("gem")}
kill {shown("gone")}
function {path}/fireworks with storage {ns}:competitive auction.leader
""")
	write_function(f"{path}/fireworks", "\n".join(
		f'$summon firework_rocket {x + dx} 101 {z + dz} {{Tags:["global.ignore.kill"],Life:0,LifeTime:{life},FireworksItem:{{id:"minecraft:firework_rocket",components:{{"minecraft:fireworks":{{'
		f"flight_duration:1,explosions:[{{shape:\"large_ball\",colors:[I;$(rgb)],fade_colors:[I;16777215],has_trail:true,has_twinkle:true}}]}}}}}}}}"
		for dx, dz, life in ((4.5, 4.5, 16), (-4.5, 4.5, 19), (4.5, -4.5, 22), (-4.5, -4.5, 25))
	))

	# The object flies to the chest of the player who bid last, or fades if they left
	write_function(f"{path}/give", f"""
data merge entity {prize} {{teleport_duration:{GIVE_TICKS},start_interpolation:0,interpolation_duration:{GIVE_TICKS},{pose(0.4)}}}
execute at {leader} run tp {prize} ~ ~1.1 ~
""")
	mine: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"
	own: dict[str, JsonDict] = {lang: {"nbt": f"auction.object.label_{lang}", "storage": f"{ns}:competitive", "interpret": True} for lang in LANGS}
	write_function(f"{path}/given", f"""
kill {prize}
execute at {leader} run particle wax_on ~ ~1 ~ 0.7 0.6 0.7 6 40 force
scoreboard players operation #group {ns}.competitive = #bidder {ns}.competitive
execute as {mine} at @s run playsound minecraft:entity.player.levelup ambient @s ~ ~ ~ 0.6 1.2
{tell(
	ATTACHED,
	[group_name("auction.leader", "fr"), " remporte l'enchère\n", own["fr"], " pour ", value("#bid"), TOPAZ],
	[group_name("auction.leader", "en"), " wins the auction\n", own["en"], " for ", value("#bid"), TOPAZ],
)}
{tell(
	mine,
	["Votre groupe l'utilise au vote de son choix\n", chat_button("Vos objets", Trigger.OBJECTS, "Lire sa règle et l'utiliser", "light_purple")],
	["Your group uses it at the vote of its choice\n", chat_button("Your objects", Trigger.OBJECTS, "Read its rule and use it", "light_purple")],
)}
""")

	cues: list[Cue] = [
		Cue(tick=HIT_TICK, sound="block.anvil.land", volume=0.5, pitch=0.7),
		Cue(tick=HIT_TICK, sound="item.mace.smash_ground_heavy", volume=1, pitch=0.9),
		Cue(tick=HIT_TICK, sound="block.bell.use", volume=1, pitch=1),
		*Part(instrument="trumpet", volume=0.3, start=HIT_TICK + 2, step=4, notes="E4+G#4+B4 E4+G#4+B4 . F#4+A4+C#5 . G#4+B4+E5").cues(),
		*Part(instrument="bass", volume=0.6, start=HIT_TICK + 2, step=8, notes="E2 F#2 E2").cues(),
		*Part(instrument="bell", volume=0.6, start=HIT_TICK + 24, step=3, notes="E6 G#6 B6 E7").cues(),
		Cue(tick=GIVE_TICK, sound="item.trident.riptide_1", volume=0.4, pitch=1.4),
	]
	write_timeline("auction_sold", f"{path}/sold", sorted((
		(1, f"function {path}/raise_hammer"),
		*tween(prize, 1, 8, ease_in_out, lambda part: pose(SOLD_SIZE, y=1.5 * part)),
		*tween(hammer, 2, 8, overshoot, lambda part: hammer_pose(*RAISED, size=HAMMER_SIZE * part)),
		*tween(hammer, HIT_TICK - SWING_TICKS, SWING_TICKS, ease_in, swung),
		(HIT_TICK, f"function {path}/hit"),
		*tween(hammer, HIT_TICK + 9, 8, ease_out, lambda part: hammer_pose(*LIFTED, size=HAMMER_SIZE * (1 - part))),
		(GIVE_TICK, f"function {path}/give"),
		(GIVE_TICK + GIVE_TICKS, f"function {path}/given"),
		(END_TICK, f"scoreboard players set #auction_sold_active {ns}.data 0\nfunction {ns}:competitive/auction/leave"),
		*score_events(ATTACHED, cues),
	), key=lambda event: event[0]))


def write_unsold() -> None:
	""" Write what happens when nobody bids: the object goes back into its shrine, and into the bag. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/sale"
	texts: dict[str, JsonDict] = {"fr": {"text": "Aucune offre, il reviendra plus tard", "color": "gold"}, "en": {"text": "No bid, it will come back later", "color": "gold"}}
	write_function(f"{path}/say_unsold", per_lang("title @s actionbar TEXT", **texts))
	write_function(f"{path}/start_unsold", f"""
kill {shown("sign")}
execute as {ATTACHED} run function {path}/say_unsold
{timeline_start("auction_unsold")}
""")
	home: int = RETURN_TICK + RETURN_TICKS
	closing: str = "\n".join(
		f"execute if score #lot {ns}.competitive matches {rank} run particle dust{{color:{thing.rgb},scale:1.6}} {' '.join(map(str, shrine_middle(thing)))} 0.5 0.8 0.5 0 40 force"
		for rank, thing in enumerate(OBJECTS)
	)
	write_timeline("auction_unsold", f"{path}/unsold", sorted((
		(RETURN_TICK, play(ATTACHED, "item.trident.riptide_1", 0.35, 0.8)),
		*flight(RETURN_TICK, RETURN_TICKS, lambda thing: (STAND, shrine_middle(thing)), (SOLD_SIZE, 1)),
		(home, f"kill {shown('prize')}\n{closing}\n{play(ATTACHED, 'block.vault.close_shutter', 0.9, 0.8)}"),
		(UNSOLD_TICKS, f"scoreboard players set #auction_unsold_active {ns}.data 0\nfunction {ns}:competitive/auction/leave"),
	), key=lambda event: event[0]))


def lot_label(rank: int) -> str:
	""" SNBT of storage auction.object: the names of the object on sale, alone then in its color, and what it does. """
	thing = OBJECTS[rank]
	names: dict[str, TextComponent] = {f"label_{lang}": {"text": thing.name(lang), "color": thing.color} for lang in LANGS}
	effects: dict[str, TextComponent] = {f"effect_{lang}": {"text": thing.effect(lang), "color": "white"} for lang in LANGS}
	return dumps({"fr": thing.fr, "en": thing.en, "color": thing.color, **names, **effects})

