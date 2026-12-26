""" Life of a tier: reached by its counter, announced at once while the players are in the lobby or 30 seconds into the next game, then granted to every player registered before it fell.

A tier reached freezes `#next_id switch.id`, the number of the newest registered player.
A player whose `switch.id` is at most that number receives the advancement and its Sapphires, online at the announcement or at their next login.
"""
# Imports
from beet import Advancement
from stewbeet import Mem, set_json_encoder, write_function

from ..advancements.utils import reward_function
from .objectives import OBJECTIVES, REWARDS, TIER_COLORS, TIERS, Objective, format_number

# Constants
NEVER: int = 2147483647
""" Next tier value of a finished objective, which no counter reaches. """
BRANCHES: dict[str, tuple[str, str, str]] = {
	"play": ("grass_block", "Play", "The games and the hours the server plays together"),
	"fight": ("shield", "Fight", "Every kill, and every death it costs"),
	"win": ("gold_nugget", "Win", "Victories, and how many players taste one"),
	"gather": ("campfire", "Gather", "Who joins, how many at once, and what they think of the games"),
	"achieve": ("experience_bottle", "Achieve", "Advancements, lobby jumps and the Sapphires the shops take"),
}
""" Themes under the root of the Community tab, by advancement id: icon, title and description. """


# Functions
def write_tiers() -> None:
	""" Write the per-objective tier tables, the reach, announce and grant functions, and the advancements. """
	ns: str = Mem.ctx.project_id
	for objective in OBJECTIVES:
		write_objective_tiers(objective)
		write_bossbar(objective)

	# /reach (macro: o = objective id), from community/second when a counter passes its next tier
	write_function(f"{ns}:community/reach", f"""
$scoreboard players add #tier_$(o) {ns}.community 1
$execute store result storage {ns}:community reached.tier int 1 run scoreboard players get #tier_$(o) {ns}.community
$data modify storage {ns}:community reached.o set value "$(o)"
function {ns}:community/freeze with storage {ns}:community reached

$function {ns}:community/$(o)/tiers
$bossbar set {ns}:community/$(o)/fr visible false
$bossbar set {ns}:community/$(o)/en visible false
""")
	write_function(f"{ns}:community/freeze", f"""
$data modify storage {ns}:community pending append from storage {ns}:community tiers.$(o)_$(tier)
execute store result storage {ns}:community pending[-1].frozen int 1 run scoreboard players get #next_id {ns}.id
""")

	# /announce_ready, in the lobby or 30 seconds into a game: one chat message per tier, and the advancement to its online players
	write_function(f"{ns}:community/announce_ready", f"""
function {ns}:community/announce with storage {ns}:community ready[0]
data remove storage {ns}:community ready[0]
execute if data storage {ns}:community ready[0] run function {ns}:community/announce_ready
""")
	see_tiers: str = f'"click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.succes set 401"}}'
	write_function(f"{ns}:community/announce", f"""
$scoreboard players set #frozen_$(id) {ns}.community $(frozen)

$tellraw @a[scores={{{ns}.lang=0}}] [{{"text":"★ ","color":"gold"}},{{"text":"La communauté $(fr) !","color":"yellow"}},{{"text":"\\nLes $(frozen) premiers inscrits reçoivent ","color":"gray"}},{{"text":"$(reward) Saphirs","color":"aqua"}},{{"text":". ","color":"gray"}},{{"text":"[Voir les paliers]","color":"light_purple",{see_tiers},"hover_event":{{"action":"show_text","value":"Ouvrir les objectifs communautaires"}}}}]
$tellraw @a[scores={{{ns}.lang=1}}] [{{"text":"★ ","color":"gold"}},{{"text":"The community $(en)!","color":"yellow"}},{{"text":"\\nThe first $(frozen) registered players receive ","color":"gray"}},{{"text":"$(reward) Sapphires","color":"aqua"}},{{"text":". ","color":"gray"}},{{"text":"[See the tiers]","color":"light_purple",{see_tiers},"hover_event":{{"action":"show_text","value":"Open the community goals"}}}}]

# The advancement toast plays the challenge sound for those who receive it
$execute as @a[scores={{{ns}.lang=0..}}] unless score @s {ns}.id matches ..$(frozen) at @s run playsound minecraft:ui.toast.challenge_complete master @s
$execute as @a if score @s {ns}.id matches ..$(frozen) run advancement grant @s only {ns}:community/$(id)
""")

	# /grant, at each login: the tiers announced while the player was away
	write_function(f"{ns}:community/grant", "\n".join(
		f"execute if score @s {ns}.id <= #frozen_{tier.id} {ns}.community run advancement grant @s only {ns}:community/{tier.id}"
		for tier in TIERS
	))

	for money in sorted(set(REWARDS)):
		reward_function(f"community/{money}", money)
	write_advancements()


def tier_table() -> str:
	""" SNBT of storage switch:community tiers, the arguments of community/announce for each tier. """
	entries: str = ",".join(
		f'{tier.id}:{{id:"{tier.id}",fr:"{tier.reached_fr}",en:"{tier.reached_en}",reward:{tier.reward},frozen:0}}'
		for tier in TIERS
	)
	return f"{{{entries}}}"


def write_objective_tiers(objective: Objective) -> None:
	""" Write community/<objective>/tiers, which sets the next tier, its warning value and its texts from the tiers reached. """
	ns: str = Mem.ctx.project_id
	o: str = objective.id
	star: str = f'data modify storage {ns}:community stars.{o} set value {{text:"★",color:"%s",extra:[{{score:{{name:"#tier_{o}",objective:"{ns}.community"}}}}]}}'
	lines: list[str] = []
	for tier in objective.tiers:
		reached: str = f"execute if score #tier_{o} {ns}.community matches {tier.rank - 1} run"
		lines.extend((
			f"{reached} {star % TIER_COLORS[tier.rank - 1]}",
			f"{reached} scoreboard players set #next_{o} {ns}.community {tier.value}",
			f"{reached} scoreboard players set #warn_{o} {ns}.community {tier.warning}",
			f'{reached} data modify storage {ns}:community goal.{o} set value {{text:" / {format_number(tier.value)}",color:"gray"}}',
			f"{reached} bossbar set {ns}:community/{o}/fr max {tier.value}",
			f"{reached} bossbar set {ns}:community/{o}/en max {tier.value}",
		))

	finished: str = f"execute if score #tier_{o} {ns}.community matches {len(objective.tiers)}.. run"
	lines.extend((
		f"{finished} {star % TIER_COLORS[len(objective.tiers)]}",
		f"{finished} scoreboard players set #next_{o} {ns}.community {NEVER}",
		f"{finished} scoreboard players set #warn_{o} {ns}.community {NEVER}",
		f'{finished} data modify storage {ns}:community goal.{o} set value {{text:" ✔",color:"green",bold:true,font:"minecraft:uniform"}}',
	))
	write_function(f"{ns}:community/{o}/tiers", "\n".join(lines))


def write_bossbar(objective: Objective) -> None:
	""" Write community/<objective>/bossbar, run each second while its next tier is at 95 % or more. """
	ns: str = Mem.ctx.project_id
	o: str = objective.id
	value: str = f'{{"nbt":"number","storage":"{ns}:community","interpret":true,"color":"yellow"}},{{"nbt":"goal.{o}","storage":"{ns}:community","interpret":true}}'
	write_function(f"{ns}:community/{o}/bossbar", f"""
scoreboard players operation #value {ns}.community = #{o} {ns}.community
function {ns}:community/format

bossbar set {ns}:community/{o}/fr name [{{"text":"★ ","color":"gold"}},{{"text":"Objectif communautaire : {objective.label_fr} ","color":"white"}},{value}]
bossbar set {ns}:community/{o}/en name [{{"text":"★ ","color":"gold"}},{{"text":"Community goal: {objective.label_en} ","color":"white"}},{value}]
execute store result bossbar {ns}:community/{o}/fr value run scoreboard players get #{o} {ns}.community
execute store result bossbar {ns}:community/{o}/en value run scoreboard players get #{o} {ns}.community
bossbar set {ns}:community/{o}/fr players @a[scores={{{ns}.lang=0}}]
bossbar set {ns}:community/{o}/en players @a[scores={{{ns}.lang=1}}]
bossbar set {ns}:community/{o}/fr visible true
bossbar set {ns}:community/{o}/en visible true
""")


def write_advancements() -> None:
	""" Write the Community tab: a root every player has, then one chain of challenges per objective. """
	ns: str = Mem.ctx.project_id
	advancements = Mem.ctx.data[ns].advancements

	# Granted on the first tick so the tab shows, and counted nowhere since only visible/* advancements are
	advancements["community/root"] = set_json_encoder(Advancement({
		"display": {
			"icon": {"id": "minecraft:beacon"},
			"title": {"text": "Community", "color": "light_purple"},
			"description": {"text": "Goals the whole server fills together. Each tier rewards every player registered before it falls.", "color": "aqua"},
			"background": "minecraft:block/amethyst_block",
			"frame": "task",
			"show_toast": False,
			"announce_to_chat": False,
			"hidden": False,
		},
		"criteria": {"requirement": {"trigger": "minecraft:tick"}},
		"requirements": [["requirement"]],
	}), max_level=2)

	for branch, (icon, title, description) in BRANCHES.items():
		advancements[f"community/{branch}"] = set_json_encoder(Advancement({
			"display": {
				"icon": {"id": f"minecraft:{icon}"},
				"title": {"text": title, "color": "light_purple"},
				"description": {"text": description, "color": "aqua"},
				"frame": "goal",
				"show_toast": False,
				"announce_to_chat": False,
				"hidden": False,
			},
			"criteria": {"requirement": {"trigger": "minecraft:tick"}},
			"requirements": [["requirement"]],
			"parent": f"{ns}:community/root",
		}), max_level=2)

	for tier in TIERS:
		objective: Objective = tier.objective
		last: int = len(objective.tiers)
		advancements[f"community/{tier.id}"] = set_json_encoder(Advancement({
			"display": {
				"icon": {"id": f"minecraft:{objective.icons[tier.rank - 1]}"},
				"title": {"text": f"{objective.label_en}: {format_number(tier.value)}", "color": tier.color},
				"description": {"text": f"The community {tier.reached_en}.\n+{tier.reward} Sapphires to every player registered before.", "color": "aqua"},
				"frame": "task" if 3 * tier.rank <= last else "challenge" if tier.rank > last - 2 else "goal",
				"show_toast": True,
				"announce_to_chat": False,
				"hidden": False,
			},
			"criteria": {"requirement": {"trigger": "minecraft:impossible"}},
			"requirements": [["requirement"]],
			"rewards": {"function": f"{ns}:advancements/community/{tier.reward}"},
			"parent": f"{ns}:community/{objective.id}_{tier.rank - 1}" if tier.rank > 1 else f"{ns}:community/{objective.parent}",
		}), max_level=2)

	# A hidden child every player has under each last tier, so the client draws whole chains and not only the tiers next to obtained ones
	for objective in OBJECTIVES:
		advancements[f"community/ends/{objective.id}"] = set_json_encoder(Advancement({
			"criteria": {"requirement": {"trigger": "minecraft:tick"}},
			"requirements": [["requirement"]],
			"parent": f"{ns}:community/{objective.tiers[-1].id}",
		}), max_level=2)

