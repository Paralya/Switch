""" What every game does once it is over: reward and announce the winner, then hand the players to the next vote. """
# Imports
from stewbeet import Mem, write_function

from ..definitions import ALIVE

# Constants
HEALTH_MODES: tuple[str, ...] = (
	"beat_the_kings", "bombardement", "castagne", "cigogne", "creeper_apocalypse", "fish_fight", "infected", "layers_2_teams", "layers_4_teams",
	"panic_chase", "pillars_of_fortune", "pitch_creep", "protect_the_king", "pvpswap", "sheepwars", "spectres_game", "sus_ouistiti",
	"traitors_game", "warden_escape",
)
""" Modes won by surviving damage, whose lone winner is announced with the health they have left. """


# Functions
def write_process_end() -> None:
	""" Write the shared end of game functions at switch:modes/_common/process_end/* """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/_common"

	# /process_end/winner_by_points (shared end-of-game block for point-based modes: tag the highest-switch.temp.points player(s) as the winner, reward + announce.
	# All lines self-guard on #process_end==1, so modes call this unconditionally inside their /process_end.)
	write_function(f"{path}/process_end/winner_by_points", f"""
execute if score #process_end {ns}.data matches 1 run tag @a remove {ns}.winner
execute if score #process_end {ns}.data matches 1 run scoreboard players set #max {ns}.data 0
execute if score #process_end {ns}.data matches 1 run scoreboard players operation #max {ns}.data > @a[tag=!detached] {ns}.temp.points
execute if score #process_end {ns}.data matches 1 as @a[tag=!detached] if score @s {ns}.temp.points = #max {ns}.data run tag @s add {ns}.winner
execute if score #process_end {ns}.data matches 1 as @a[tag=!detached,tag={ns}.winner] at @s run function {ns}:engine/add_win
execute unless score #squads {ns}.competitive matches 1 run function {ns}:translations/common/process_end_winner_points
execute if score #process_end {ns}.data matches 1 run tag @a remove {ns}.winner
""")

	# /process_end/last_survivor (shared full process_end for last-man-standing adventure modes: reward the lone survivor, announce, spectate everyone, run the mode's own death, then loop to restart.
	# The per-mode death function is passed as the {death:"..."} macro argument.)
	write_function(f"{path}/process_end/last_survivor", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace

execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 as @a[tag=!detached,gamemode=adventure] at @s run function {ns}:engine/add_win
function {ns}:translations/common/process_end_winner_adventure
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run gamemode spectator @s
$execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function $(death)
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /process_end/spectate_only (process_end for modes that reward the winner elsewhere, e.g. in
	# detect_end: just spectate everyone, rate the game, then loop to restart.)
	write_function(f"{path}/process_end/spectate_only", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game
execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /count_survivors (#remaining_players: the players left alive, or the groups that have one in a game a competitive session plays in groups)
	write_function(f"{path}/count_survivors", f"""
execute store result score #remaining_players {ns}.data if entity @a[tag=!detached,{ALIVE}]
execute if score #squads {ns}.competitive matches 1 if score #remaining_players {ns}.data matches 2.. run function {ns}:competitive/squads/count_alive
""")

	# /process_end/winner_by_health (shared core for survival last-standing modes): reward the lone survivor and show their health, set everyone to spectator in place, then rate. The caller adds its own restart tail and any extra logic
	write_function(f"{path}/process_end/winner_by_health", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace

execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 as @r[tag=!detached,{ALIVE}] run function {ns}:modes/_common/process_end/hearts
execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 as @a[tag=!detached,{ALIVE}] at @s run function {ns}:engine/add_win
execute unless score #squads {ns}.competitive matches 1 run function {ns}:translations/common/process_end_winner_health
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:utils/to_spectator
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game
""")

	# /process_end/grace (first line of every adopting process_end: on the first tick it tells the engine the game is over, so it runs process_end/stage in place of the mode's tick and second,
	# and it sets the tick (#end_at) where everyone is made spectator: 5 seconds later when the last player won an elimination, at once for a time-up)
	write_function(f"{path}/process_end/grace", f"""
execute if score #process_end {ns}.data matches 1 run scoreboard players set #end_staged {ns}.data 1
execute if score #process_end {ns}.data matches 1 run scoreboard players set #end_at {ns}.data 1
execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 run scoreboard players set #end_at {ns}.data 100
execute if score #process_end {ns}.data matches 1 if score #end_at {ns}.data matches 1 run function {ns}:sounds/time_up/bell
""")

	# /process_end/stage (run by the engine every tick once the game is over, with the mode id in the macro: only the mode's process_end runs, so nothing else of the mode disturbs the winner)
	write_function(f"{path}/process_end/stage", f"""
$execute in {ns}:game run function {ns}:modes/$(id)/process_end

execute if score #process_end {ns}.data matches 2 if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/winners/main
execute if score #process_end {ns}.data matches 2 unless score #squads {ns}.competitive matches 1 if score #end_winners {ns}.data matches 1 as @a[tag={ns}.end_winner] run function {ns}:modes/_common/process_end/winner_title
execute if score #process_end {ns}.data matches 2 as @a[tag={ns}.end_winner] at @s run function {ns}:cosmetics/victory
execute if score #process_end {ns}.data matches 2 run function {ns}:sounds/victory/main
execute if score #process_end {ns}.data matches 2..99 run effect give @a[tag=!detached,gamemode=!spectator] resistance 1 255 true
""")

	# /process_end/winner_title (as the only winner: the name as title for every player, with the health left as subtitle in HEALTH_MODES)
	health_shown: str = "\n".join(
		f'execute if data storage {ns}:main {{current_game:"{mode}"}} run function {path}/process_end/winner_health' for mode in HEALTH_MODES)
	write_function(f"{path}/process_end/winner_title", f"""
title @a[tag=!detached] times 10 60 20
title @a[tag=!detached] subtitle ""
{health_shown}
title @a[tag=!detached] title {{"selector":"@s","color":"#FFE60A","bold":true}}
""")

	# /translations/common/process_end_winner_health
	write_function(f"{ns}:translations/common/process_end_winner_health", rf"""
# French
execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 run tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Fin du mini-jeu ! Le vainqueur de la partie est "}},{{"selector":"@a[tag=!detached,{ALIVE}]","color":"yellow"}},{{"text":" avec "}},{hearts_left("fr")},{{"text":" !"}}]
execute if score #process_end {ns}.data matches 1 unless score #remaining_players {ns}.data matches 1 run tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Temps écoulé ! Il n'y a eu aucun gagnant ;("}}]

# English
execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 run tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" End of mini-game! The winner of the game is "}},{{"selector":"@a[tag=!detached,{ALIVE}]","color":"yellow"}},{{"text":" with "}},{hearts_left("en")},{{"text":"!"}}]
execute if score #process_end {ns}.data matches 1 unless score #remaining_players {ns}.data matches 1 run tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Time up! There were no winners ;("}}]
""")

	# /process_end/winner_health
	write_function(f"{path}/process_end/winner_health", f"""
function {path}/process_end/hearts
title @a[tag=!detached,scores={{{ns}.lang=0}}] subtitle {hearts_left("fr")}
title @a[tag=!detached,scores={{{ns}.lang=1}}] subtitle {hearts_left("en")}
""")

	# /process_end/hearts (as the winner: writes what `hearts_left` shows, in tenths of a heart, never 0 as the winner is alive)
	write_function(f"{path}/process_end/hearts", f"""
execute store result score #hearts {ns}.data run data get entity @s Health 5
execute if score #hearts {ns}.data matches ..0 run scoreboard players set #hearts {ns}.data 1

data modify storage {ns}:temp hearts set value {{fr_unit:" coeurs restants",en_unit:" hearts left"}}
execute if score #hearts {ns}.data matches ..19 run data modify storage {ns}:temp hearts.fr_unit set value " coeur restant"
execute if score #hearts {ns}.data matches 10 run data modify storage {ns}:temp hearts.en_unit set value " heart left"

scoreboard players operation #tenths {ns}.data = #hearts {ns}.data
scoreboard players operation #tenths {ns}.data %= #10 {ns}.data
execute store result storage {ns}:temp hearts.tenths int 1 run scoreboard players get #tenths {ns}.data
execute store result storage {ns}:temp hearts.whole int 1 run scoreboard players operation #hearts {ns}.data /= #10 {ns}.data
function {path}/process_end/hearts_text with storage {ns}:temp hearts
""")

	# /process_end/hearts_text
	write_function(f"{path}/process_end/hearts_text", f"""
$data modify storage {ns}:temp hearts merge value {{fr:"$(whole)",en:"$(whole)"}}
$execute unless score #tenths {ns}.data matches 0 run data modify storage {ns}:temp hearts merge value {{fr:"$(whole),$(tenths)",en:"$(whole).$(tenths)"}}
""")


def hearts_left(lang: str) -> str:
	""" The text component of the hearts `process_end/hearts` counted, such as `4,5 coeurs restants` or `4.5 hearts left`.

	Args:
		lang: "fr" or "en"
	"""
	# Without `interpret`, the game shows a stored text between quotes
	storage: str = f'"storage":"{Mem.ctx.project_id}:temp","interpret":true'
	return f'["",{{"nbt":"hearts.{lang}",{storage},"color":"#FFE60A"}},{{"nbt":"hearts.{lang}_unit",{storage}}}]'

