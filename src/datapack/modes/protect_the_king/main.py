
# Imports
from stewbeet import Mem, write_function

from ...kits import Kit, KitItem
from ..emit import badge, write_modes_calls, write_time_xp_bar
from .teams import TEAMS
from .translations import write_translations


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "protect_the_king"
	path: str = f"{ns}:modes/{mode}"
	translations: str = f"{path}/translations"
	alive: str = "tag=!detached,gamemode=!spectator"
	king: str = ",".join(f"team=!{ns}.temp.{team.id}" for team in TEAMS)

	# Write /calls/ and /translations/ functions
	write_modes_calls(mode)
	write_translations()


	# /better_tp (run the spread several times so the kings end up far apart, the red one staying where he is)
	write_function(f"{path}/better_tp", "\n".join(
		f"execute as @a[tag=!detached,team={ns}.temp.{team.id}_king] at @s if entity @a[tag=!detached,{king},team=!{ns}.temp.{team.id}_king,distance=..30] run function {ns}:maps/spread_one_player"
		for _ in range(11) for team in TEAMS[1:]
	))

	# /count_kings (#<team>_king: 1 until the king of a team that plays falls, #<team>_standing: 1 while he stands)
	write_function(f"{path}/count_kings", f"scoreboard players set #kings {ns}.data 0\n" + "\n".join(f"""
scoreboard players set #{team.id}_standing {ns}.data 0
execute if score #{team.id}_king {ns}.data matches 1 store result score #{team.id}_standing {ns}.data if entity @a[{alive},team={ns}.temp.{team.id}_king]
scoreboard players operation #kings {ns}.data += #{team.id}_standing {ns}.data
""".strip() for team in TEAMS))

	# /detect_end
	write_function(f"{path}/detect_end", f"""
function {path}/count_kings

# The last king standing wins with his team
execute if score #kings {ns}.data matches ..1 run scoreboard players set #protect_the_king_seconds {ns}.data 100000
execute if score #kings {ns}.data matches 1 run function {ns}:modes/_common/recap/show
{chr(10).join(f"execute if score #kings {ns}.data matches 1 if score #{team.id}_standing {ns}.data matches 1 run function {path}/victory {team.arguments}" for team in TEAMS)}

# With other kings left, a king who falls takes his team with him
{chr(10).join(f"execute if score #kings {ns}.data matches 2.. if score #{team.id}_king {ns}.data matches 1 if score #{team.id}_standing {ns}.data matches 0 run function {path}/king_fallen {team.arguments}" for team in TEAMS)}
""")

	# /victory (macro: the arguments of a KingTeam)
	write_function(f"{path}/victory", f"""
$function {translations}/victory {{team:"$(team)",fr:"$(fr)",color:"$(color)"}}
$execute as @a[{alive},team={ns}.temp.$(team)_king] at @s run function {ns}:engine/add_win
$execute as @a[{alive},team={ns}.temp.$(team)] at @s run function {ns}:engine/add_win

# Advancements: the king is the last survivor, and nobody of the team died
execute if score #test_mode {ns}.data matches 1 run return 0
$execute {" ".join(f"unless entity @a[{alive},team={ns}.temp.{team.id}]" for team in TEAMS)} run advancement grant @a[{alive},team={ns}.temp.$(team)_king] only {ns}:visible/14
$execute unless entity @a[tag=!detached,gamemode=spectator,team={ns}.temp.$(team)] run advancement grant @a[{alive},team={ns}.temp.$(team)_king] only {ns}:visible/65
$execute unless entity @a[tag=!detached,gamemode=spectator,team={ns}.temp.$(team)] run advancement grant @a[{alive},team={ns}.temp.$(team)] only {ns}:visible/65
""")

	# /king_fallen (macro: the arguments of a KingTeam)
	write_function(f"{path}/king_fallen", f"""
$scoreboard players set #$(team)_king {ns}.data 0
$bossbar remove {ns}.temp.$(team)_king
$function {translations}/king_fallen {{team:"$(team)",fr:"$(fr)",color:"$(color)"}}
execute as @a[tag=!detached] at @s run playsound entity.wither.hurt ambient @s
$execute as @a[{alive},team={ns}.temp.$(team)] run function {ns}:utils/to_spectator
""")

	# /give_items: the 100 planks are split 64 + 36, since one `item replace` over 64 fails the whole macro instantiation (no kit item at all)
	# The king swaps the steel sword out for an obsidian one in the same slot
	Kit("protect_the_king", pre="# Starter kit", items=(
		KitItem(slot="armor.chest", loot=f"{ns}:i/steel_chestplate"),
		KitItem(slot="armor.legs", item=r"chainmail_leggings[enchantments={protection:2}]"),
		KitItem(slot="armor.feet", item=r"chainmail_boots[enchantments={projectile_protection:5}]"),
		KitItem(slot="hotbar.0", loot=f"{ns}:i/steel_sword", match="iron_sword",
			modify='{type:"minecraft:set_enchantments",enchantments:{"minecraft:knockback":1}}'),
		KitItem(item="bow", slot="hotbar.1"),
		KitItem(item="stone_axe", slot="hotbar.3"),
		KitItem(item="arrow", count=28, slot="hotbar.6"),
		KitItem(item="water_bucket", slot="hotbar.7"),
		KitItem(item="golden_apple", count=6, slot="hotbar.8"),
		KitItem(item="oak_planks", count=64, slot="hotbar.2"),
		KitItem(item="oak_planks", count=36, slot="inventory.0"),
		KitItem(item="anvil", slot="hotbar.4"),
		KitItem(slot="hotbar.0", selector=king, loot=f"{ns}:i/obsidian_sword", match="diamond_sword",
			modify='{type:"minecraft:set_enchantments",enchantments:{"minecraft:sharpness":1}}'),
	), post=f"""
effect give @s[{king}] glowing infinite 255 true
attribute @s[{king}] max_health base set 40.0
""").write(f"{path}/give_items")

	# /give_items (helmets, appended: armour is never remapped)
	helmet: str = f'unbreakable={{}},enchantments={{protection:2}},attribute_modifiers=[{{type:"armor",slot:"head",id:"{ns}.helmet.armor",amount:3,operation:"add_value"}},{{type:"armor_toughness",slot:"head",id:"{ns}.helmet.armor_toughness",amount:2,operation:"add_value"}}]'
	write_function(f"{path}/give_items", "\n# Helmet in the color of the team\n" + "\n".join(f"""
item replace entity @s[team={ns}.temp.{team.id}] armor.head with leather_helmet[dyed_color={team.cap},{helmet}]
item replace entity @s[team={ns}.temp.{team.id}_king] armor.head with diamond_helmet[item_model="{ns}:{team.helmet}_helmet",equippable={{"slot":"head","asset_id":"{ns}:{team.helmet}"}},{helmet}]
""".strip() for team in TEAMS))

	# /joined
	write_function(f"{path}/joined", f"""
execute if score #reconnect {ns}.data matches 0 run return run function {ns}:utils/classic_death

# Their king fell while they were away
{chr(10).join(f"execute if score #{team.id}_king {ns}.data matches 0 if entity @s[team={ns}.temp.{member}] run function {ns}:utils/classic_death" for team in TEAMS for member in (team.id, f"{team.id}_king"))}
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
scoreboard players add #process_end {ns}.data 1
execute if score #process_end {ns}.data matches 1 unless score #kings {ns}.data matches 1 run function {ns}:modes/_common/recap/show
execute if score #process_end {ns}.data matches 1 run function {translations}/no_winner
function {ns}:modes/_common/process_end/grace
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game

# Obligatoire
execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /roles (macro: the number of teams)
	write_function(f"{path}/roles", f"""
# Role selection: the first player of a camp is its king
$function {ns}:modes/_common/next_role {{deal:"equal",roles:$(teams)}}
{chr(10).join(f"execute if score #next_role {ns}.data matches {number} run team join {ns}.temp.{team.id} @s" for number, team in enumerate(TEAMS, start=1))}
{chr(10).join(f"execute if score #next_role {ns}.data matches {number} unless entity @a[team={ns}.temp.{team.id}_king] run team join {ns}.temp.{team.id}_king @s" for number, team in enumerate(TEAMS, start=1))}
""")

	# /second
	write_function(f"{path}/second", f"""
scoreboard players add #protect_the_king_seconds {ns}.data 1
execute if score #remaining_time {ns}.data matches 1.. run scoreboard players remove #remaining_time {ns}.data 1

execute if score #protect_the_king_seconds {ns}.data matches 0.. run function {path}/xp_bar
execute if score #protect_the_king_seconds {ns}.data matches 0.. run effect give @a[{alive},{king}] glowing infinite 255 true
execute if score #protect_the_king_seconds {ns}.data matches 15 run gamerule minecraft:fall_damage true
{chr(10).join(f"execute if score #protect_the_king_seconds {ns}.data matches 5 as @a[tag=!detached,team={ns}.temp.{team.id}_king] run function {ns}:engine/role_card/protect_the_king/{team.id}_king" for team in TEAMS)}

# Remaining time
function {ns}:modes/_common/compute_mins_secs
function {ns}:translations/common/actionbar_time_pvp19

function {ns}:border/second
""")

	# /start
	king_teams: str = "\n".join(f"""
team add {ns}.temp.{team.id}_king {{"text":"[{team.id.title()} King]","color":"{team.king_color}"}}
team modify {ns}.temp.{team.id}_king color {team.king_color}
team modify {ns}.temp.{team.id}_king prefix ["",{badge(f"{team.id}_king")}," "]
""".strip() for team in TEAMS)
	write_function(f"{path}/start", f"""
execute as @a[tag=!detached] run gamemode survival @s
effect give @a[tag=!detached] saturation infinite 255 true
effect give @a[tag=!detached] resistance 15 255 true
effect give @a[tag=!detached] regeneration 10 255 true
effect give @a[tag=!detached] weakness 15 255 true
effect give @a[tag=!detached] blindness 10 255 true
effect give @a[tag=!detached] slowness 8 255 true
function {ns}:utils/set_dynamic_time

## Placement de la map et des joueurs
scoreboard players set #do_spreadplayers {ns}.data 1
function {ns}:maps/choose_map_for {{id:"protect_the_king", maps:["traitor_original","mushroom_plains","baby_park","snow_travel","cathedrale_liege","jayl_dark_forest","operation_pigclaw","dark_forest_hills","paralya_lobby_noel","zonweeb_highschool","hider_mansion","nuketown_no_barrier","lightium_spawn","paralya_lobby","stardust_spawn","stardust_boss_zone","stardust_boss_zone_nether","stardust_pvp_zone","jn_biomes_relief"]}}
function {ns}:border/start {{after:180,last:20}}

gamerule minecraft:natural_health_regeneration false
gamerule minecraft:fall_damage false

function {translations}/start
execute as @a[tag=!detached] at @s run playsound entity.player.levelup ambient @s

scoreboard players set #remaining_time {ns}.data 901
scoreboard players set #protect_the_king_seconds {ns}.data -1
scoreboard players set #protect_the_king_ticks {ns}.data 0
scoreboard players set #process_end {ns}.data 0
scoreboard players set #cut_clean {ns}.data 1
function {ns}:modes/_common/recap/start/kills
scoreboard objectives setdisplay list {ns}.health

# Choix des rôles + give d'items
{king_teams}
function {ns}:modes/_common/setup_teams_red_blue {{team:"temp"}}
function {ns}:modes/_common/setup_teams_green_yellow {{team:"temp"}}
data modify storage {ns}:temp king_game set value {{teams:2}}
{chr(10).join(f'execute if data storage {ns}:main {{current_variant:"{count}_teams"}} run data modify storage {ns}:temp king_game.teams set value {count}' for count in range(3, len(TEAMS) + 1))}
scoreboard players set #next_role {ns}.data 0
execute as @a[tag=!detached,sort=random] at @s run function {path}/roles with storage {ns}:temp king_game
function {path}/better_tp
{chr(10).join(f"tp @a[tag=!detached,team={ns}.temp.{team.id}] @p[team={ns}.temp.{team.id}_king]" for team in TEAMS)}
execute as @a[tag=!detached] at @s run function {path}/give_items

# Une bossbar par roi
{chr(10).join(f"execute store result score #{team.id}_king {ns}.data if entity @a[tag=!detached,team={ns}.temp.{team.id}_king]" for team in TEAMS)}
{chr(10).join(f"execute if score #{team.id}_king {ns}.data matches 1 run function {path}/add_bossbar {team.arguments}" for team in TEAMS)}
""")

	# /add_bossbar (macro: the arguments of a KingTeam)
	write_function(f"{path}/add_bossbar", f"""
$bossbar add {ns}.temp.$(team)_king "$(name)"
$bossbar set {ns}.temp.$(team)_king color $(team)
$bossbar set {ns}.temp.$(team)_king max 40
$bossbar set {ns}.temp.$(team)_king value 40
""")

	# /stop
	write_function(f"{path}/stop", f"function {ns}:modes/_common/recap/stop\n" + "\n".join(f"""
team remove {ns}.temp.{team.id}_king
team remove {ns}.temp.{team.id}
bossbar remove {ns}.temp.{team.id}_king
""".strip() for team in TEAMS))

	# /tick
	write_function(f"{path}/tick", f"""
scoreboard players add #protect_the_king_ticks {ns}.data 1

# Détection de la mort
function {ns}:utils/on_death_run_function {{function:"{ns}:utils/classic_death"}}

# Particules aux pieds des rois
execute at @a[{alive},{king}] run particle glow ~ ~ ~ 0.2 0 0.2 0 5

## Actualisation des bossbars
{chr(10).join(f"execute if score #{team.id}_king {ns}.data matches 1 store result bossbar {ns}.temp.{team.id}_king value run scoreboard players get @p[gamemode=!spectator,team={ns}.temp.{team.id}_king] {ns}.health" for team in TEAMS)}

# Shown once the role cards are gone, whose title they would cover
{chr(10).join(f"execute if score #protect_the_king_seconds {ns}.data matches 9.. if score #{team.id}_king {ns}.data matches 1 run bossbar set {ns}.temp.{team.id}_king players @a[tag=!detached]" for team in TEAMS)}

# Détection de fin de partie
execute if score #protect_the_king_seconds {ns}.data matches 1..900 run function {path}/detect_end
execute if score #protect_the_king_seconds {ns}.data matches 901.. run function {path}/process_end
""")

	# /xp_bar
	write_time_xp_bar(f"{path}/xp_bar", 900)

