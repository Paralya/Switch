""" The points of a game: who took part, when each player went out, what the rule of the mode gives, then the multipliers.

A game is worth points from the tick its end begins, so one that is cancelled or skipped gives none.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from .scoring import LOSING_POINTS, point_rules
from .texts import dumps, per_lang, points_unit, tell, unit, value
from .topaz import TOPAZ

# Constants
MAX_KILL_POINTS: int = 5
PODIUM_POINTS: tuple[int, ...] = (10, 8, 7)
""" The other places share 6 to 1 evenly, so the last always gets a point. """
SHARED_POINTS: int = 6


# Functions
def write_points() -> None:
	write_tracking()
	write_capture()
	write_ranking()
	write_report()


def write_tracking() -> None:
	""" Write the engine hooks: begin on the start signal, tick on every tick of the game. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/points"
	out: str = f"{ns}.competitive.out"
	write_function(f"{path}/begin", f"""
# A race whose players vote for another map starts again before its end: it is the same game
execute if score #captured {ns}.competitive matches 1 run function {path}/open_game
scoreboard players set #captured {ns}.competitive 0
scoreboard players set #dealt {ns}.competitive 0
function {ns}:competitive/clock
data modify storage {ns}:competitive played_factor set from storage {ns}:competitive factor

# The games start from the hour and the rules they know, not from those of the palace
execute in {ns}:game run function {ns}:utils/reset_gamerules
execute in {ns}:game run gamerule minecraft:send_command_feedback false
function {ns}:utils/set_dynamic_time

scoreboard players operation @a[tag=!detached] {ns}.competitive.game = #game {ns}.competitive
scoreboard players set @a[tag=!detached] {out} 0
execute as @a[tag=!detached] run scoreboard players operation @s {ns}.competitive.kills = @s {ns}.stats.kills
function {ns}:competitive/squads/begin
""")
	write_function(f"{path}/open_game", f"""
scoreboard players add #game {ns}.competitive 1
function {ns}:competitive/history/open_game with storage {ns}:competitive
""")
	write_function(f"{path}/tick", f"""
execute if score #captured {ns}.competitive matches 1 run return 0
execute if score #process_end {ns}.data matches 1.. run return run function {path}/capture
execute if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/tick

# {out} is the tick a player last became a spectator, 0 while they play: the intro and a lost life make them one for a while.
# In MLG à Coudre everyone but the jumper is a spectator, so only the lives count
execute if data storage {ns}:main {{current_game:"mlg_a_coudre"}} run return run function {path}/track_lives
scoreboard players set @a[tag=!detached,gamemode=!spectator,scores={{{out}=1..}}] {out} 0
scoreboard players operation @a[tag=!detached,gamemode=spectator,scores={{{out}=0}}] {out} = #game_ticks {ns}.data
""")
	write_function(f"{path}/track_lives", f"""
scoreboard players set @a[tag=!detached,scores={{{ns}.temp.lives=1..,{out}=1..}}] {out} 0
execute as @a[tag=!detached,scores={{{out}=0}}] unless score @s {ns}.temp.lives matches 1.. run scoreboard players operation @s {out} = #game_ticks {ns}.data
""")


def write_capture() -> None:
	""" Write points/capture, which gives the points while the scores of the mode still exist. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/points"
	store: str = f"storage {ns}:competitive"
	earned: str = f"{ns}.competitive.earned"
	players: str = f"@a[tag={ns}.competitive.player]"

	write_function(f"{path}/capture", f"""
scoreboard players set #captured {ns}.competitive 1
scoreboard players set #results {ns}.competitive 1
tag @a remove {ns}.competitive.player
execute as @a[tag=!detached,scores={{{ns}.competitive.group=1..}}] if score @s {ns}.competitive.game = #game {ns}.competitive run tag @s add {ns}.competitive.player
execute store result score #players {ns}.competitive if entity {players}

scoreboard players set {players} {ns}.competitive.key 0
scoreboard players set {players} {ns}.competitive.rank 0
scoreboard players set {players} {earned} {LOSING_POINTS}
function {path}/find_rule with storage {ns}:main
function {path}/run_rule with {store} temp
function {ns}:competitive/objects/outcomes
execute as {players} run function {path}/award
function {ns}:competitive/objects/settle
scoreboard players add #since_auction {ns}.competitive 1
function {ns}:competitive/topaz/gain
function {ns}:competitive/shop/prices/fall
""")
	write_function(f"{path}/find_rule", f'$data modify {store} temp.rule set from {store} entries[{{id:"$(current_game)"}}].rule')
	write_function(f"{path}/run_rule", f"$function {path}/rule/$(rule)")
	for name, commands in point_rules(ns).items():
		write_function(f"{path}/rule/{name}", commands)

	# /points/award: a group short of players counts as if it were full, so that nobody pays for an absent teammate
	write_function(f"{path}/award", f"""
scoreboard players operation #kills {ns}.competitive = @s {ns}.stats.kills
scoreboard players operation #kills {ns}.competitive -= @s {ns}.competitive.kills
scoreboard players operation #kills {ns}.competitive < #{MAX_KILL_POINTS} {ns}.data
scoreboard players operation @s {ns}.competitive.kills = #kills {ns}.competitive
scoreboard players operation @s {earned} += #kills {ns}.competitive

scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
function {ns}:competitive/group/count
scoreboard players operation #full {ns}.competitive = #members {ns}.competitive
scoreboard players operation #full {ns}.competitive > #size {ns}.competitive

# Rounded to the nearest: earned * factor * full / (100 * members)
scoreboard players operation #factor {ns}.competitive = #multiplier {ns}.competitive
function {ns}:competitive/objects/multiply with {store} temp
scoreboard players operation #divisor {ns}.competitive = #members {ns}.competitive
scoreboard players operation #divisor {ns}.competitive *= #100 {ns}.data
scoreboard players operation #half {ns}.competitive = #divisor {ns}.competitive
scoreboard players operation #half {ns}.competitive /= #2 {ns}.data
scoreboard players operation @s {earned} *= #factor {ns}.competitive
scoreboard players operation @s {earned} *= #full {ns}.competitive
scoreboard players operation @s {earned} += #half {ns}.competitive
scoreboard players operation @s {earned} /= #divisor {ns}.competitive

scoreboard players operation @s {ns}.competitive.points += @s {earned}
function {path}/add_to_group with {store} temp
""")
	write_function(f"{path}/add_to_group", "\n".join(
		f"$scoreboard players operation #group_$(group) {ns}.competitive.{score} += @s {earned}" for score in ("points", "won")
	))
	write_function(f"{path}/read_total", f"$execute store result score #my_total {ns}.competitive run scoreboard players get #group_$(group) {ns}.competitive.points")


def write_ranking() -> None:
	""" Write points/rank, which gives the points of a place to every player of the game, the best {ns}.competitive.key first. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/points"
	key: str = f"{ns}.competitive.key"
	unranked: str = f"{ns}.competitive.unranked"
	same: str = f"{ns}.competitive.same"
	write_function(f"{path}/rank", f"""
tag @a[tag={ns}.competitive.player] add {unranked}
execute if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/keep_captains
scoreboard players set #rank {ns}.competitive 1
execute if entity @a[tag={unranked}] run function {path}/rank_next
execute if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/share_places
""")
	write_function(f"{path}/rank_next", f"""
# The players tied for the best key left share this place, and the next one starts after all of them
scoreboard players set #best {ns}.competitive -2147483648
scoreboard players operation #best {ns}.competitive > @a[tag={unranked}] {key}
execute as @a[tag={unranked}] if score @s {key} = #best {ns}.competitive run tag @s add {same}
function {path}/place
scoreboard players operation @a[tag={same}] {ns}.competitive.rank = #rank {ns}.competitive
scoreboard players operation @a[tag={same}] {ns}.competitive.earned = #place_points {ns}.competitive

execute store result score #tied {ns}.competitive if entity @a[tag={same}]
scoreboard players operation #rank {ns}.competitive += #tied {ns}.competitive
tag @a[tag={same}] remove {unranked}
tag @a remove {same}
execute if entity @a[tag={unranked}] run function {path}/rank_next
""")
	podium: str = "\n".join(
		f"execute if score #rank {ns}.competitive matches {rank} run return run scoreboard players set #place_points {ns}.competitive {points}"
		for rank, points in enumerate(PODIUM_POINTS, start=1)
	)
	write_function(f"{path}/place", f"""
# #place_points of the place #rank among #players
{podium}
scoreboard players operation #others {ns}.competitive = #players {ns}.competitive
scoreboard players remove #others {ns}.competitive {len(PODIUM_POINTS)}
scoreboard players operation #lost {ns}.competitive = #rank {ns}.competitive
scoreboard players remove #lost {ns}.competitive {len(PODIUM_POINTS) + 1}
scoreboard players operation #lost {ns}.competitive *= #{SHARED_POINTS} {ns}.data
scoreboard players operation #lost {ns}.competitive /= #others {ns}.competitive
scoreboard players set #place_points {ns}.competitive {SHARED_POINTS}
scoreboard players operation #place_points {ns}.competitive -= #lost {ns}.competitive
""")


def write_report() -> None:
	""" Write points/report, what a player reads of their own points back on the map. """
	ns: str = Mem.ctx.project_id
	store: str = f"storage {ns}:competitive"

	def mine(objective: str) -> JsonDict:
		return {"score": {"name": "@s", "objective": f"{ns}.competitive.{objective}"}, "color": "yellow"}

	def detail(condition: str, fr: str, en: str) -> str:
		""" Both languages of a part of the detail, held as text components in storage parts_fr and parts_en. """
		return "\n".join(f"execute {condition} run data modify {store} parts_{lang} append value {text}" for lang, text in (("fr", fr), ("en", en)))

	rank: str = f'{{score:{{name:"@s",objective:"{ns}.competitive.rank"}}}}'
	kills: str = f'{{score:{{name:"@s",objective:"{ns}.competitive.kills"}}}}'
	players: str = f'{{score:{{name:"#players",objective:"{ns}.competitive"}}}}'
	factor: str = f'{{nbt:"played_factor",storage:"{ns}:competitive",interpret:true}}'

	def parts(lang: str) -> JsonDict:
		return {"nbt": f"parts_{lang}[]", "storage": f"{ns}:competitive", "interpret": True, "separator": "", "color": "gray"}

	# The list of the vote pushes the detail out of the chat at once, so the points are on the screen too
	earned: list[JsonDict | str] = [{"text": "+"}, mine("earned"), " ", unit()]
	write_function(f"{ns}:competitive/points/report", f"""
{points_unit(f"@s {ns}.competitive.earned")}
title @s times 5 50 15
{per_lang("title @s subtitle TEXT", fr=["et ", mine("topaz"), TOPAZ, " pour votre groupe"], en=["and ", mine("topaz"), TOPAZ, " for your group"])}
title @s title {dumps(["", {"text": "", "color": "yellow", "extra": earned}])}

data modify {store} parts_fr set value []
data modify {store} parts_en set value []
{detail(f"if score @s {ns}.competitive.rank matches 1..", f'[", place ",{rank}," sur ",{players}]', f'[", place ",{rank}," of ",{players}]')}
{detail(f"if score @s {ns}.competitive.kills matches 1..", f'[", dont ",{kills}," pour les kills"]', f'[", ",{kills}," of them for kills"]')}
{detail(f'unless data {store} {{played_factor:"1"}}', f'[", points x",{factor}]', f'[", points x",{factor}]')}
{tell("@s", [*earned, parts("fr")], [*earned, parts("en")])}

function {ns}:competitive/topaz/read
{tell(
	"@s",
	["Votre groupe gagne ", mine("topaz"), TOPAZ, " et en possède ", value("#topaz"), TOPAZ],
	["Your group earns ", mine("topaz"), TOPAZ, " and now has ", value("#topaz"), TOPAZ],
)}
function {ns}:competitive/objects/report
""")

