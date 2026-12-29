""" Life of a tier: reached by its counter, announced at once while the players are in the lobby or 30 seconds into the next game, then granted to every player registered before it fell.

A tier reached freezes `#next_id switch.id`, the number of the newest registered player.
A player whose `switch.id` is at most that number receives the advancement and its Sapphires, online at the announcement or at their next login.
"""
# Imports
from beet import Advancement
from stewbeet import Mem, set_json_encoder, write_function

from .objectives import OBJECTIVES, TIER_COLORS, TIERS, Objective, format_number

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

	write_announcements()
	write_advancements()


def write_announcements() -> None:
	""" Write what gives the tiers to the players, each of them reading a single line however many tiers they get. """
	ns: str = Mem.ctx.project_id

	# /announce_ready, in the lobby or 30 seconds into a game
	write_function(f"{ns}:community/announce_ready", f"""
data modify storage {ns}:community announced set from storage {ns}:community ready
function {ns}:community/open_ready
execute as @a[scores={{{ns}.lang=0..}}] at @s run function {ns}:community/announce
""")
	write_function(f"{ns}:community/open_ready", f"""
function {ns}:community/open with storage {ns}:community ready[0]
data remove storage {ns}:community ready[0]
execute if data storage {ns}:community ready[0] run function {ns}:community/open_ready
""")
	write_function(f"{ns}:community/open", f"$scoreboard players set #frozen_$(id) {ns}.community $(frozen)")

	# /announce, whose players registered after the tiers fell read them without a reward
	write_function(f"{ns}:community/announce", f"""
data modify storage {ns}:community start set value {{fr:"La communauté ",en:"The community "}}
execute if function {ns}:community/receive_all run return 1

data modify storage {ns}:community told set from storage {ns}:community announced
function {ns}:community/tell
playsound minecraft:ui.toast.challenge_complete master @s
""")

	# /grant, at each login: the tiers announced while the player was away
	write_function(f"{ns}:community/grant", f"""
data modify storage {ns}:community start set value {{fr:"En votre absence, la communauté ",en:"While you were away, the community "}}
function {ns}:community/receive_all
""")

	# /receive_all, which fails when the player already has every tier open to them
	write_function(f"{ns}:community/receive_all", f"""
data modify storage {ns}:community told set value []
scoreboard players set #add {ns}.money 0
""" + "\n".join(
		f"execute if score @s {ns}.id <= #frozen_{tier.id} {ns}.community unless entity @s[advancements={{{ns}:community/{tier.id}=true}}] "
		f"run function {ns}:community/receive with storage {ns}:community tiers.{tier.id}"
		for tier in TIERS
	) + f"""
execute unless data storage {ns}:community told[0] run return fail

function {ns}:engine/gain_money
function {ns}:community/tell
playsound entity.player.levelup ambient @s ^ ^ ^ .2
function {ns}:stats/util_update_player
execute if score @s {ns}.money matches 400.. run advancement grant @s only {ns}:visible/3
return 1
""")
	write_function(f"{ns}:community/receive", f"""
$advancement grant @s only {ns}:community/$(id)
$scoreboard players add #add {ns}.money $(reward)
$data modify storage {ns}:community told append from storage {ns}:community tiers.$(id)
""")

	# /tell, the tiers of storage switch:community told in one line: the only one by its name, several by their count with their names on hover
	def line(lang: str, hover: str, end: str, reserved: str) -> str:
		player: str = f"@s[scores={{{ns}.lang={('fr', 'en').index(lang)}}}]"
		sapphire: str = f'{{"nbt":"Sapphire{lang.upper()}","storage":"{ns}:main","interpret":true}}'
		start: str = (
			f'{{"text":"★ ","color":"gold","click_event":{{"action":"run_command","command":"/trigger {ns}.trigger.succes set 401"}},'
			f'"hover_event":{{"action":"show_text","value":[{{"text":"{hover}\\n★ ","color":"yellow"}},'
			f'{{"nbt":"told[].{lang}","storage":"{ns}:community","interpret":true,"separator":"\\n★ "}}]}}}},'
			f'{{"nbt":"start.{lang}","storage":"{ns}:community","interpret":true,"color":"yellow"}},'
			f'{{"nbt":"what.{lang}","storage":"{ns}:community","interpret":true,"color":"yellow"}}'
		)
		return f"""
execute if score #add {ns}.money matches 1.. run tellraw {player} [{start},{{"text":"{end}","color":"yellow"}},{{"text":"+","color":"aqua"}},{{"score":{{"name":"#add","objective":"{ns}.money"}},"color":"aqua"}},{sapphire},{{"text":" (total ","color":"gray"}},{{"score":{{"name":"@s","objective":"{ns}.money"}},"color":"gray"}},{sapphire},{{"text":")","color":"gray"}}]
execute if score #add {ns}.money matches 0 run tellraw {player} [{start},{{"text":"{end}","color":"yellow"}},{{"text":"{reserved}","color":"gray"}}]"""

	write_function(f"{ns}:community/tell", f"""
execute store result score #count {ns}.community run data get storage {ns}:community told
data modify storage {ns}:community what set from storage {ns}:community told[0]
execute store result storage {ns}:community count int 1 run scoreboard players get #count {ns}.community
execute if score #count {ns}.community matches 2.. run function {ns}:community/tell_count with storage {ns}:community
""" + line("fr", "La communauté :", " ! ", "(réservé aux joueurs déjà inscrits)") + line("en", "The community:", "! ", "(for the players already registered)"))
	write_function(f"{ns}:community/tell_count", f"""
$data modify storage {ns}:community what set value {{fr:"a atteint $(count) objectifs",en:"reached $(count) goals"}}
""")


def tier_table() -> str:
	""" SNBT of storage switch:community tiers, the arguments of community/open and community/receive for each tier. """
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
bossbar set {ns}:community/{o}/fr players @a[scores={{{ns}.lang=0}},tag=!{ns}.prestige.seated]
bossbar set {ns}:community/{o}/en players @a[scores={{{ns}.lang=1}},tag=!{ns}.prestige.seated]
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
			"parent": f"{ns}:community/{objective.id}_{tier.rank - 1}" if tier.rank > 1 else f"{ns}:community/{objective.parent}",
		}), max_level=2)

	# A hidden child every player has under each last tier, so the client draws whole chains and not only the tiers next to obtained ones
	for objective in OBJECTIVES:
		advancements[f"community/ends/{objective.id}"] = set_json_encoder(Advancement({
			"criteria": {"requirement": {"trigger": "minecraft:tick"}},
			"requirements": [["requirement"]],
			"parent": f"{ns}:community/{objective.tiers[-1].id}",
		}), max_level=2)

