""" Community advancements: server counters, their tiers, and the Community category of /trigger succes.

Every counter lives in the objective switch.community and starts at zero with it.
Resetting the feature is `scoreboard objectives remove switch.community`, `data remove storage switch:community pending`
and `data remove storage switch:community ready`, then a reload.
"""
# Imports
from stewbeet import Mem, write_function

from ..advancements.shared_memory import ALL_ADVANCEMENTS
from ..modes.catalogue import MODES
from .objectives import ANNOUNCE_DELAY_TICKS, OBJECTIVES, TIERS, format_number
from .panel import write_panel
from .tiers import tier_table, write_tiers


# Functions
def main() -> None:
	ns: str = Mem.ctx.project_id
	write_tiers()
	write_panel()

	write_function(f"{ns}:community/load", f"""
scoreboard objectives add {ns}.community dummy
execute unless data storage {ns}:community pending run data modify storage {ns}:community pending set value []
execute unless data storage {ns}:community ready run data modify storage {ns}:community ready set value []
data modify storage {ns}:community tiers set value {tier_table()}
""" + "\n".join(f"""
scoreboard players add #{o.id} {ns}.community 0
scoreboard players add #tier_{o.id} {ns}.community 0
function {ns}:community/{o.id}/tiers
bossbar add {ns}:community/{o.id}/fr ""
bossbar add {ns}:community/{o.id}/en ""
bossbar set {ns}:community/{o.id}/fr color purple
bossbar set {ns}:community/{o.id}/en color purple""" for o in OBJECTIVES) + "\n\n" + "\n".join(
		f"scoreboard players add #played_{mode.id} {ns}.community 0" for mode in MODES
	))

	write_function(f"{ns}:community/second", f"""
# Counters measured rather than counted
execute store result score #online {ns}.community if entity @a
scoreboard players operation #online_record {ns}.community > #online {ns}.community
scoreboard players operation #seconds {ns}.community += #online {ns}.community
scoreboard players operation #hours {ns}.community = #seconds {ns}.community
scoreboard players operation #hours {ns}.community /= #3600 {ns}.data

# A counter past its next tier reaches it, one tier per second
""" + "\n".join(
		f'execute if score #{o.id} {ns}.community >= #next_{o.id} {ns}.community run function {ns}:community/reach {{o:"{o.id}"}}' for o in OBJECTIVES
	) + "\n\n" + "\n".join(
		f"execute if score #{o.id} {ns}.community >= #warn_{o.id} {ns}.community run function {ns}:community/{o.id}/bossbar" for o in OBJECTIVES
	) + f"""

# Tiers reached before this game started
execute if score #engine_state {ns}.data matches 3 if score #game_ticks {ns}.data matches {ANNOUNCE_DELAY_TICKS}.. if data storage {ns}:community ready[0] run function {ns}:community/announce_ready

# No game to wait for: the tiers reached are announced to whoever is in the lobby
execute unless score #engine_state {ns}.data matches 3 if score #players_in_lobby {ns}.data matches 1.. if data storage {ns}:community pending[0] run function {ns}:community/announce_in_lobby
""")
	write_function(f"{ns}:community/release_pending", f"""
data modify storage {ns}:community ready append from storage {ns}:community pending[]
data modify storage {ns}:community pending set value []
""")
	write_function(f"{ns}:community/announce_in_lobby", f"""
function {ns}:community/release_pending
function {ns}:community/announce_ready
""")

	# /game_started, from engine/signals/start
	write_function(f"{ns}:community/game_started", f"""
function {ns}:community/release_pending

execute if score #test_mode {ns}.data matches 1.. run return 0
scoreboard players add #games {ns}.community 1
function {ns}:community/count_mode with storage {ns}:main

# The world tour moves with the least played minigame of the vote
scoreboard players set #world_tour {ns}.community 2147483647
""" + "\n".join(f"scoreboard players operation #world_tour {ns}.community < #played_{mode.id} {ns}.community" for mode in MODES))
	write_function(f"{ns}:community/count_mode", f"$scoreboard players add #played_$(current_game) {ns}.community 1")

	# Jump rewards: a player counts once, when their fifth lobby jump is done
	jumps: list[str] = [str(adv["id"]) for adv in ALL_ADVANCEMENTS if adv["category"] == "jump" and "practice" not in str(adv["id"])]
	write_function(f"{ns}:community/count_jumper", f"scoreboard players set #jumps {ns}.community 0\n" + "\n".join(
		f"execute if entity @s[advancements={{{ns}:visible/{jump}=true}}] run scoreboard players add #jumps {ns}.community 1" for jump in jumps
	) + f"\nexecute if score #jumps {ns}.community matches 5 run scoreboard players add #jumpers {ns}.community 1")
	for jump in jumps:
		write_function(f"{ns}:advancements/jumps/{jump.removeprefix('jump_')}", f"function {ns}:community/count_jumper")

	write_function(f"{ns}:community/format", f"""
# storage {ns}:community number = #value {ns}.community as text components, digits grouped by thousands
data modify storage {ns}:community number set value [{{text:""}},{{text:""}},{{text:""}}]
execute store result storage {ns}:community digits int 1 run scoreboard players get #value {ns}.community
execute if score #value {ns}.community matches ..999 run return run data modify storage {ns}:community number[2].text set string storage {ns}:community digits

scoreboard players operation #thousands {ns}.community = #value {ns}.community
scoreboard players operation #thousands {ns}.community /= #1000 {ns}.data
execute store result storage {ns}:community digits int 1 run scoreboard players get #thousands {ns}.community
data modify storage {ns}:community number[0].text set string storage {ns}:community digits
data modify storage {ns}:community number[1].text set value " "

# The last three digits of 1000 + units keep their leading zeros
scoreboard players operation #units {ns}.community = #value {ns}.community
scoreboard players operation #units {ns}.community %= #1000 {ns}.data
execute store result storage {ns}:community digits int 1 run scoreboard players add #units {ns}.community 1000
data modify storage {ns}:community number[2].text set string storage {ns}:community digits 1
""")
	write_function(f"{ns}:community/format_all", "\n".join(f"""
scoreboard players operation #value {ns}.community = #{o.id} {ns}.community
function {ns}:community/format
data modify storage {ns}:community values.{o.id} set from storage {ns}:community number""" for o in OBJECTIVES))

	write_menu()


def write_menu() -> None:
	""" Write community/menu, which appends the Community category lines to storage switch:temp succes.entries.

	Each objective lists its tiers reached then its next one, with the player's own state: received, reserved to earlier players, or not announced yet.
	"""
	ns: str = Mem.ctx.project_id
	lines: list[str] = [f"function {ns}:community/format_all"]
	for tier in TIERS:
		o: str = tier.objective.id
		name_fr: str = f"{tier.objective.label_fr} {format_number(tier.value)}"
		name_en: str = f"{tier.objective.label_en} {format_number(tier.value)}"
		frozen: str = f'{{"score":{{"name":"#frozen_{tier.id}","objective":"{ns}.community"}}}}'
		value: str = f'{{"nbt":"values.{o}","storage":"{ns}:community","interpret":true,"color":"yellow"}}'
		owned: str = f"@s[advancements={{{ns}:community/{tier.id}=true}}]"
		append: str = f"data modify storage {ns}:temp succes.entries append value"
		lines.extend((
			"",
			f"""execute if entity {owned} run {append} {{fr:[{{"text":"✔ ","color":"green"}},{{"text":"{name_fr}","color":"yellow"}},{{"text":"  +{tier.reward} Saphirs","color":"aqua"}}],en:[{{"text":"✔ ","color":"green"}},{{"text":"{name_en}","color":"yellow"}},{{"text":"  +{tier.reward} Sapphires","color":"aqua"}}]}}""",
			f"""execute unless entity {owned} if score #frozen_{tier.id} {ns}.community matches 0.. run {append} {{fr:[{{"text":"✔ ","color":"dark_gray"}},{{"text":"{name_fr}","color":"gray"}},{{"text":"  réservé aux ","color":"dark_gray"}},{frozen},{{"text":" premiers inscrits","color":"dark_gray"}}],en:[{{"text":"✔ ","color":"dark_gray"}},{{"text":"{name_en}","color":"gray"}},{{"text":"  for the first ","color":"dark_gray"}},{frozen},{{"text":" registered players","color":"dark_gray"}}]}}""",
			f"""execute if score #tier_{o} {ns}.community matches {tier.rank}.. unless score #frozen_{tier.id} {ns}.community matches 0.. run {append} {{fr:[{{"text":"✔ ","color":"gold"}},{{"text":"{name_fr}","color":"yellow"}},{{"text":"  annoncé dans un instant","color":"gold"}}],en:[{{"text":"✔ ","color":"gold"}},{{"text":"{name_en}","color":"yellow"}},{{"text":"  announced in a moment","color":"gold"}}]}}""",
			f"""execute if score #tier_{o} {ns}.community matches {tier.rank - 1} run {append} {{fr:[{{"text":"✘ ","color":"red"}},{{"text":"{name_fr}","color":"white"}},{{"text":"  "}},{value},{{"text":" / {format_number(tier.value)}","color":"gray"}}],en:[{{"text":"✘ ","color":"red"}},{{"text":"{name_en}","color":"white"}},{{"text":"  "}},{value},{{"text":" / {format_number(tier.value)}","color":"gray"}}]}}""",
		))
	write_function(f"{ns}:community/menu", "\n".join(lines))

