
# Imports
from stewbeet import Mem, write_function


def write_roles() -> None:
	""" Write the functions that deal, announce and steal the roles at switch:modes/traitors_game/roles/* """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/traitors_game"

	# /roles/announcement (translation ref rewritten)
	write_function(f"{path}/roles/announcement", f"""
execute as @a[tag=!detached] at @s run playsound entity.wither.spawn ambient @s ~ ~ ~ 0.25

item replace entity @a[scores={{{ns}.temp.role=5..6}}] inventory.26 with potion[item_name={{"text":"Potion de Traître","color":"white"}},potion_contents={{custom_color:7505152,custom_effects:[{{id:"speed",amplifier:0b,duration:1200}},{{id:"strength",amplifier:0b,duration:200}},{{id:"instant_health",amplifier:0b,duration:20}},{{id:"resistance",amplifier:0b,duration:300}}]}}]

execute as @a[tag=!detached,scores={{{ns}.temp.role=1}}] run function {ns}:engine/role_card/traitors_game/inspector
execute as @a[tag=!detached,scores={{{ns}.temp.role=2}}] run function {ns}:engine/role_card/traitors_game/innocent
execute as @a[tag=!detached,scores={{{ns}.temp.role=3}}] run function {ns}:engine/role_card/traitors_game/ninja
execute as @a[tag=!detached,scores={{{ns}.temp.role=5}}] run function {ns}:engine/role_card/traitors_game/traitor
execute as @a[tag=!detached,scores={{{ns}.temp.role=6}}] run function {ns}:engine/role_card/traitors_game/big_traitor
execute as @a[tag=!detached,scores={{{ns}.temp.role=7}}] run function {ns}:engine/role_card/traitors_game/floupy

function {ns}:modes/traitors_game/translations/roles_announcement
""")

	# /roles/choose_solitaire (translation ref rewritten)
	write_function(f"{path}/roles/choose_solitaire", f"""
# Choose a solitaire alive
tag @r[tag=!detached,scores={{{ns}.alive=1..,{ns}.temp.role=2..4}}] add {ns}.solitaire

# Their linked marker announces their death
scoreboard players operation #player_id {ns}.id = @p[tag={ns}.solitaire] {ns}.id
execute if entity @p[tag={ns}.solitaire] run tag @e[type=marker,predicate={ns}:has_same_id] add {ns}.solitaire

# Tellraw
function {ns}:modes/traitors_game/translations/roles_choose_solitaire
attribute @p[tag={ns}.solitaire] max_health base set 24
""")

	# /roles/main
	write_function(f"{path}/roles/main", f"""
tag @s add {ns}.temp
tag @s remove {ns}.solitaire
tag @s remove {ns}.floupy

# Role selection (1 = inspecteur, 2 = innocent, 3 & 4 = ninja, 5 = traitor, 6 = big traitor)
scoreboard players add #next_player_id {ns}.data 1
scoreboard players add #next_role {ns}.data 1
execute if score #next_player_id {ns}.data matches 21.. run function {ns}:modes/traitors_game/roles/big_game
# Inspecteur
execute if score #next_role {ns}.data matches 1 run team join {ns}.temp.inspector @s
execute if score #next_role {ns}.data matches 1 run scoreboard players set @s {ns}.temp.role 1
execute if score #next_role {ns}.data matches 1 run attribute @s max_health base set 16
execute if score #next_role {ns}.data matches 1 run item replace entity @s {{type:"minecraft:limit_slots",limit:1,slot_source:{{type:"minecraft:filtered",slot_source:[{{type:"minecraft:slot_range",slots:"hotbar.0"}},{{type:"minecraft:slot_range",slots:"hotbar.1"}},{{type:"minecraft:slot_range",slots:"hotbar.2"}},{{type:"minecraft:slot_range",slots:"hotbar.3"}},{{type:"minecraft:slot_range",slots:"hotbar.4"}},{{type:"minecraft:slot_range",slots:"hotbar.5"}},{{type:"minecraft:slot_range",slots:"hotbar.6"}},{{type:"minecraft:slot_range",slots:"hotbar.7"}},{{type:"minecraft:slot_range",slots:"hotbar.8"}},{{type:"minecraft:slot_range",slots:"weapon.offhand"}}],item_filter:{{items:"minecraft:bow"}}}}}} with bow[enchantments={{power:2}},attribute_modifiers=[{{type:"movement_speed",slot:"mainhand",id:"{ns}.movement_speed",amount:0.16,operation:"add_multiplied_total"}},{{type:"movement_speed",slot:"offhand",id:"{ns}.movement_speed",amount:0.16,operation:"add_multiplied_total"}}]]
# Traitre
execute if score #next_role {ns}.data matches 2 run scoreboard players set @s {ns}.temp.role 5
# Ninja
execute if score #next_role {ns}.data matches 3 run scoreboard players set @s {ns}.temp.role 3
execute if score #next_role {ns}.data matches 3 run attribute @s movement_speed base set 0.115
# Traitre
execute if score #next_role {ns}.data matches 4 run scoreboard players set @s {ns}.temp.role 5
# Innocents (but first is Floupy if scenario)
execute if score #next_role {ns}.data matches 5..6 run scoreboard players set @s {ns}.temp.role 2
execute if score #next_role {ns}.data matches 5 if score #sc_floupy {ns}.data matches 1 run function {ns}:modes/traitors_game/random_items
execute if score #next_role {ns}.data matches 5 if score #sc_floupy {ns}.data matches 1 run scoreboard players set @s {ns}.temp.role 7
execute if score #next_role {ns}.data matches 5 if score #sc_floupy {ns}.data matches 1 run tag @s add {ns}.floupy
# Gros Traitre
execute if score #next_role {ns}.data matches 7 run scoreboard players set @s {ns}.temp.role 6
execute if score #next_role {ns}.data matches 7 run attribute @s max_health base set 30
# Innocents
execute if score #next_role {ns}.data matches 8..9 run scoreboard players set @s {ns}.temp.role 2
# Traitre
execute if score #next_role {ns}.data matches 10 run scoreboard players set @s {ns}.temp.role 5
# Innocent
execute if score #next_role {ns}.data matches 11 run scoreboard players set @s {ns}.temp.role 2
# Traitre
execute if score #next_role {ns}.data matches 12 run scoreboard players set @s {ns}.temp.role 5
# Innocent
execute if score #next_role {ns}.data matches 13 run scoreboard players set @s {ns}.temp.role 2
# Traitre
execute if score #next_role {ns}.data matches 14 run scoreboard players set @s {ns}.temp.role 5

# Reroll at 7
execute if score #next_role {ns}.data matches 14 run scoreboard players set #next_role {ns}.data 7


## Linked marker for offline players
function {ns}:utils/read_profile
summon marker 0 11 0 {{Tags:["{ns}.temp.player","{ns}.new"]}}
scoreboard players operation #player_id {ns}.id = @s {ns}.id
execute as @e[tag={ns}.new] run function {ns}:modes/traitors_game/roles/marker

tag @s remove {ns}.temp
""")

	# /roles/big_game (from the 21st player: a traitor every 5 players, and from 25 players a second inspector and a second ninja)
	write_function(f"{path}/roles/big_game", f"""
scoreboard players operation #next_role {ns}.data = #next_player_id {ns}.data
scoreboard players operation #next_role {ns}.data %= #5 {ns}.data
execute if score #next_role {ns}.data matches 0 run return run scoreboard players set #next_role {ns}.data 10

scoreboard players set #next_role {ns}.data 8
execute if score #starting_count {ns}.data matches 25.. if score #next_player_id {ns}.data matches 21 run scoreboard players set #next_role {ns}.data 1
execute if score #starting_count {ns}.data matches 25.. if score #next_player_id {ns}.data matches 22 run scoreboard players set #next_role {ns}.data 3
""")

	# /roles/marker
	write_function(f"{path}/roles/marker", f"""
scoreboard players operation @s {ns}.id = #player_id {ns}.id
data modify entity @s data.name set from storage {ns}:temp profile.name
data modify entity @s Tags set from entity @p[tag={ns}.temp] Tags
scoreboard players operation @s {ns}.temp.role = @p[tag={ns}.temp] {ns}.temp.role
tag @s add {ns}.temp.player
""")

	# /roles/vol (translation ref rewritten)
	write_function(f"{path}/roles/vol", f"""
# Tag the Floupy and copy new role
tag @p[tag=!detached,scores={{{ns}.temp.kills=-1..,{ns}.temp.role=7}}] add {ns}.temp.floupy
scoreboard players operation #role {ns}.data = @s {ns}.temp.role
scoreboard players operation #player_id {ns}.id = @p[tag={ns}.temp.floupy] {ns}.id
scoreboard players operation @p[tag={ns}.temp.floupy] {ns}.temp.role = #role {ns}.data
scoreboard players operation @e[type=marker,predicate={ns}:has_same_id] {ns}.temp.role = #role {ns}.data

# Copy solitaire if any
execute if entity @s[tag={ns}.solitaire] run tag @p[tag={ns}.temp.floupy] add {ns}.solitaire
execute if entity @s[tag={ns}.solitaire] run tag @e[type=marker,predicate={ns}:has_same_id] add {ns}.solitaire

# Tellraws
function {ns}:modes/traitors_game/translations/roles_vol

# Effects
execute if score #role {ns}.data matches 1 run attribute @p[tag={ns}.temp.floupy] max_health base set 16
execute if score #role {ns}.data matches 1 run team join {ns}.temp.inspector @p[tag={ns}.temp.floupy]
execute if score #role {ns}.data matches 3..4 run attribute @p[tag={ns}.temp.floupy] movement_speed base set 0.115
execute if score #role {ns}.data matches 6 run attribute @p[tag={ns}.temp.floupy] max_health base set 30

# Remove tag
scoreboard players reset @a[tag={ns}.temp.floupy] {ns}.temp.kills
tag @a[tag={ns}.temp.floupy] remove {ns}.temp.floupy
""")

