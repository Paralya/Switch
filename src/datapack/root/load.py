
# Imports
from stewbeet import Mem, write_function

from ..modes.emit import badge


# Functions
def write_load() -> None:
	ns: str = Mem.ctx.project_id

	# switch:load (called by the load function tag, registered in link.py)
	write_function(f"{ns}:load", rf"""
scoreboard objectives add {ns}.lang dummy

scoreboard objectives add {ns}.id dummy
scoreboard objectives add {ns}.data dummy
scoreboard objectives add {ns}.tutorial dummy
scoreboard objectives add {ns}.health health
scoreboard objectives add {ns}.money dummy
scoreboard objectives add {ns}.money_bonus dummy
scoreboard objectives add {ns}.money_rest dummy
scoreboard objectives add {ns}.last_total_games dummy
scoreboard objectives add {ns}.right_click minecraft.used:minecraft.warped_fungus_on_a_stick
scoreboard objectives add {ns}.second_right_click minecraft.used:minecraft.warped_fungus_on_a_stick
scoreboard objectives add {ns}.reconnect dummy
scoreboard objectives add {ns}.alive dummy
scoreboard objectives add {ns}.play_time dummy
scoreboard objectives add {ns}.advancements dummy
scoreboard objectives add {ns}.lobby_respawn dummy

scoreboard objectives add {ns}.death deathCount
scoreboard objectives add {ns}.kill playerKillCount
scoreboard objectives add {ns}.last_death dummy
scoreboard objectives add {ns}.next_boom dummy
scoreboard objectives add {ns}.succes_of dummy

scoreboard objectives add {ns}.trigger.lang trigger
scoreboard objectives add {ns}.trigger.help trigger
scoreboard objectives add {ns}.trigger.money trigger
scoreboard objectives add {ns}.trigger.game_vote trigger
scoreboard objectives add {ns}.trigger.stats trigger
scoreboard objectives add {ns}.trigger.changelog trigger
scoreboard objectives add {ns}.trigger.detach trigger
scoreboard objectives add {ns}.trigger.attach trigger
scoreboard objectives add {ns}.trigger.shop trigger
scoreboard objectives add {ns}.trigger.tutorial trigger
scoreboard objectives add {ns}.trigger.succes trigger
scoreboard objectives add {ns}.trigger.rating trigger
scoreboard objectives add {ns}.trigger.night_vision trigger
scoreboard objectives add {ns}.trigger.music trigger
scoreboard objectives add {ns}.trigger.coupdetat trigger

# Objectives a world may still hold from the per-role layout
scoreboard objectives remove {ns}.trigger.layout
scoreboard objectives remove {ns}.layout.melee
scoreboard objectives remove {ns}.layout.axe
scoreboard objectives remove {ns}.layout.ranged
scoreboard objectives remove {ns}.layout.ammo
scoreboard objectives remove {ns}.layout.tool
scoreboard objectives remove {ns}.layout.blocks
scoreboard objectives remove {ns}.layout.mobility
scoreboard objectives remove {ns}.layout.heal
scoreboard objectives remove {ns}.layout.food
scoreboard objectives remove {ns}.layout.explosive
scoreboard objectives remove {ns}.layout.throwable
scoreboard objectives remove {ns}.layout.special

scoreboard objectives add {ns}.stats.kills playerKillCount
scoreboard objectives add {ns}.stats.deaths deathCount
scoreboard objectives add {ns}.stats.played dummy
scoreboard objectives add {ns}.stats.wins dummy
scoreboard objectives add {ns}.stats.winrate dummy

scoreboard objectives add {ns}.win_streak dummy
scoreboard objectives add {ns}.intro_sound dummy
scoreboard objectives add {ns}.lobby_easter_egg_counter dummy

# Wall-clock game timer (lag resistant): the per-second signal is driven by real elapsed time
# instead of counting 20 ticks, so games/timers keep real-time pace even when the server lags.
stopwatch create {ns}:game_clock
stopwatch restart {ns}:game_clock
scoreboard players set #clock_secs {ns}.data 0

team add {ns}.tutorial {{"text":"[Tutorial]","color":"yellow"}}
team modify {ns}.tutorial prefix ["",{badge("tutorial")}," "]
team modify {ns}.tutorial color gold
team modify {ns}.tutorial friendlyFire false

# Four times the longest chain of the pack, so that an endless loop is cut instead of freezing the server
gamerule minecraft:max_command_sequence_length 1000000
execute in minecraft:overworld run forceload add 0 0
execute in {ns}:game run forceload add 0 0
time of minecraft:overworld set 6000


## Storage
# tellraw @a ["\n",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Souhaitez tous la bienvenue à "}},{{"selector":"@s","color":"aqua"}},{{"text":" !\nIl est le "}},{{"score":{{"name":"#next_id","objective":"{ns}.data"}},"color":"aqua"}},{{"text":"ème joueur a rejoindre !"}}]
data modify storage {ns}:main ParalyaMusic set value {{"text":"[ParalyaMusic]","color":"dark_purple"}}
data modify storage {ns}:main ParalyaStats set value {{"text":"[ParalyaStats]","color":"yellow"}}
data modify storage {ns}:main ParalyaError set value {{"text":"[ParalyaError]","color":"red"}}
data modify storage {ns}:main ParalyaWarning set value {{"text":"[Paralya]","color":"gold"}}
data modify storage {ns}:main ParalyaHelp set value [{{"text":"[","color":"dark_aqua"}},{{"text":"ParalyaHelp","color":"aqua"}},{{"text":"]","color":"dark_aqua"}}]
data modify storage {ns}:main Paralya set value [{{"text":"[","color":"dark_aqua"}},{{"text":"Paralya","color":"aqua"}},{{"text":"]","color":"dark_aqua"}}]

data modify storage {ns}:main ParalyaSapphiresFR set value [{{"text":"","color":"blue"}},{{"text":"[","color":"#1b1796"}},{{"text":"Saphirs","color":"blue"}},{{"text":"]","color":"#1b1796"}}]
data modify storage {ns}:main ParalyaAstuceFR set value [{{"text":"[","color":"dark_green"}},{{"text":"ParalyaAstuce","color":"green"}},{{"text":"]","color":"dark_green"}}]
data modify storage {ns}:main ParalyaPvPOldFR set value {{"text":"[PvP 1.8 : Vitesse d'attaque infinie]","color":"dark_aqua"}}
data modify storage {ns}:main ParalyaPvPNewFR set value {{"text":"[PvP 1.9+ : Vitesse d'attaque limitée, espacez vos coups]","color":"dark_green"}}

data modify storage {ns}:main ParalyaSapphiresEN set value [{{"text":"","color":"blue"}},{{"text":"[","color":"#1b1796"}},{{"text":"Sapphires","color":"blue"}},{{"text":"]","color":"#1b1796"}}]
data modify storage {ns}:main ParalyaAstuceEN set value [{{"text":"[","color":"dark_green"}},{{"text":"ParalyaTip","color":"green"}},{{"text":"]","color":"dark_green"}}]
data modify storage {ns}:main ParalyaPvPOldEN set value {{"text":"[PvP 1.8 : Infinite attack speed]","color":"dark_aqua"}}
data modify storage {ns}:main ParalyaPvPNewEN set value {{"text":"[PvP 1.9+ : Limited attack speed, time your hits]","color":"dark_green"}}

# Sapphire icon
# Example: tellraw @s {{"nbt":"SapphireFR","storage":"{ns}:main","interpret":true}}
data modify storage {ns}:main SapphireFR set value {{"render":"sapphire","height":8,"color":"#FFFFFF","hover_event":{{"action":"show_text","value":{{"text":"Saphirs","color":"blue"}}}}}}
data modify storage {ns}:main SapphireEN set value {{"render":"sapphire","height":8,"color":"#FFFFFF","hover_event":{{"action":"show_text","value":{{"text":"Sapphires","color":"blue"}}}}}}

# Setup stats storage if needed
execute unless data storage {ns}:stats all run data modify storage {ns}:stats all set value {{player:{{total_played:[],total_wins:[],total_kills:[],total_deaths:[],total_money:[],played_win_ratio:[],advancement_count:[]}},modes:{{}}}}
# ex: all = {{player:{{total_played:[{{name:"Stoupy51",value:0}}],total_wins:[],total_kills:[],total_deaths:[],total_money:[],played_win_ratio:[],advancement_count:[]}},modes:{{pitch_creep:{{total_games:0,played:[],wins:[],played_win_ratio:[]}}, ...}}}}

# Setup storages if needed
execute unless data storage {ns}:ratings all run data modify storage {ns}:ratings all set value []
execute unless data storage {ns}:main UUIDs run data modify storage {ns}:main UUIDs set value []

# Scoreboard constants, shop load, advancements, and music load
function {ns}:shop/_load
function {ns}:prestige/load
function {ns}:competitive/load
function {ns}:advancements/_load
function {ns}:community/load
function {ns}:music/load
execute unless score #can_attach {ns}.data matches 0.. run scoreboard players set #can_attach {ns}.data 1
execute unless score #test_mode {ns}.data matches 0.. run scoreboard players set #test_mode {ns}.data 0
execute unless score #min_required {ns}.data matches 1.. run scoreboard players set #min_required {ns}.data 5


## Define mini-games list
data modify storage {ns}:main minigames set value []
function {ns}:modes/load


# Auto index
data modify storage {ns}:main indexed_minigames set value []
scoreboard players set #index {ns}.data 1
function {ns}:auto_index
data modify storage {ns}:main minigames set from storage {ns}:main indexed_minigames
data remove storage {ns}:main temp

# Sorting also drops the ratings of no game
function {ns}:player/trigger/rating/sort

# Map each voting group id to the list of its minigames (used to resolve a group once voted)
data modify storage {ns}:main groups_games set value {{}}
data modify storage {ns}:temp copy set from storage {ns}:main minigames
execute if data storage {ns}:temp copy[0] run function {ns}:build_groups_games with storage {ns}:temp copy[0]
function {ns}:modes/load_variants

## States
# #engine_state: -1 disabled, 0 stopped, 1 starting, 2 vote, 3 game in progress

# Games and maps picks history
execute unless data storage {ns}:main history run data modify storage {ns}:main history set value {{games:[],maps:[],time_since_last_play:{{}}}}

# Resume any map regeneration that a crash cut short: with its scheduled function lost, the #rg_<map> counter stays stuck
# and the map's NEXT end-of-game regeneration would start from that layer instead of doing a full pass (bridges below it survive).
function {ns}:maps/resume_regeneration
""")

