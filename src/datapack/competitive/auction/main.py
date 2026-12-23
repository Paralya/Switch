""" The auction of one object, every third game, before the vote.

The score #auction {ns}.competitive is 0 out of an auction, 1 during its opening, 2 while the players bid, 3 once the clock is at 0.
Storage {ns}:competitive auction_bag holds the ranks of the objects not sold yet, and is filled again once it is empty.
"""
# Imports
import math

from stewbeet import Mem, write_function

from ..definitions import MAX_GROUPS
from ..objects.definitions import OBJECTS
from ..texts import LANGS
from .bids import write_bids
from .circle import write_circle
from .definitions import EVERY, START_BID
from .displays import moving, pose, shown
from .gems import write_gems
from .opening import SOLD_SIZE, write_opening
from .sale import lot_label, write_sale

# Constants
HOVER_STEP: int = 6
HOVER_STEPS: int = 6
HOVER_HEIGHT: float = 0.09
""" The object on its stand goes up and down along a wave made of this many straight lines, each this long in ticks. """

TIMELINES: tuple[str, ...] = ("auction_opening", "auction_sold", "auction_unsold")


# Functions
def write_auction() -> None:
	write_start()
	write_run()
	write_end()
	write_opening()
	write_circle()
	write_gems()
	write_bids()
	write_sale()


def write_start() -> None:
	""" Write auction/is_due, whether the next vote waits for an auction, and auction/start, which draws its object. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/is_due", f"""
execute unless score #since_auction {ns}.competitive matches {EVERY}.. run return fail

# Two groups at least have to be there, and one of them able to open
scoreboard players set #bidders {ns}.competitive 0
scoreboard players set #able {ns}.competitive 0
{chr(10).join(f"execute if entity @a[tag=!detached,scores={{{ns}.competitive.group={group}}}] run function {path}/count_group {{group:{group}}}" for group in range(1, MAX_GROUPS + 1))}
execute unless score #bidders {ns}.competitive matches 2.. run return fail
execute unless score #able {ns}.competitive matches 1.. run return fail
return 1
""")
	write_function(f"{path}/count_group", f"""
scoreboard players add #bidders {ns}.competitive 1
$execute if score #group_$(group) {ns}.competitive.topaz matches {START_BID}.. run scoreboard players add #able {ns}.competitive 1
""")

	write_function(f"{path}/start", f"""
scoreboard players set #since_auction {ns}.competitive 0
execute unless data {store} auction_bag[0] run data modify {store} auction_bag set value {list(range(len(OBJECTS)))}
execute store result score #modulo_rand {ns}.data if data {store} auction_bag[]
function {ns}:utils/get_random/main
scoreboard players operation #bag_rank {ns}.competitive = #random {ns}.data
execute store result {store} temp.rank int 1 run scoreboard players get #random {ns}.data
function {path}/draw with {store} temp
{chr(10).join(f"execute if score #lot {ns}.competitive matches {rank} run data modify {store} auction.object set value {lot_label(rank)}" for rank in range(len(OBJECTS)))}

scoreboard players set #auction {ns}.competitive 1
function {path}/opening/start
""")
	write_function(f"{path}/draw", f"$execute store result score #lot {ns}.competitive run data get {store} auction_bag[$(rank)]")


def write_run() -> None:
	""" Write auction/tick, run from its start to its end, and auction/join, for a player who reaches the map in the middle of it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction"
	here: str = f"in {ns}:game run function {path}"
	heights: list[float] = [HOVER_HEIGHT * math.sin(2 * math.pi * (step + 1) / HOVER_STEPS) for step in range(HOVER_STEPS)]
	write_function(f"{path}/tick", f"""
scoreboard players add #beat {ns}.competitive 1
scoreboard players operation #beat {ns}.competitive %= #{HOVER_STEP * HOVER_STEPS} {ns}.data
{chr(10).join(
	f"execute if score #beat {ns}.competitive matches {HOVER_STEP * step} run data merge entity {shown('hovering', ',limit=1')} {moving(HOVER_STEP, pose(SOLD_SIZE, y=height))}"
	for step, height in enumerate(heights)
)}

execute if score #auction {ns}.competitive matches 1 run return run function {path}/opening/main
execute {here}/gems/tick
execute if score #auction {ns}.competitive matches 2 run return run function {path}/bids/tick
execute if score #auction_sold_active {ns}.data matches 1 {here}/sale/sold/tick
execute if score #auction_unsold_active {ns}.data matches 1 {here}/sale/unsold/tick
""")
	write_function(f"{path}/join", f"""
execute if score #auction {ns}.competitive matches 1 run return run function {path}/opening/seat
function {path}/circle/join
execute if score #auction {ns}.competitive matches 2 run function {path}/bids/give
""")


def write_end() -> None:
	""" Write auction/leave, which goes on to the vote, and auction/clear, which also cuts an auction short: the last bid is then paid back. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction"
	write_function(f"{path}/leave", f"""
function {path}/clear
function {ns}:competitive/gather
function {ns}:competitive/vote/start
""")
	write_function(f"{path}/clear", f"""
execute if score #auction {ns}.competitive matches 2 if score #bidder {ns}.competitive matches 1.. run function {path}/bids/refund
scoreboard players set #auction {ns}.competitive 0
{chr(10).join(f"scoreboard players set #{timeline}_active {ns}.data 0" for timeline in TIMELINES)}
kill @e[tag={ns}.auction]
{chr(10).join(f"bossbar remove {ns}:auction/{lang}" for lang in LANGS)}
tag @a remove {ns}.auction.leader
""")

