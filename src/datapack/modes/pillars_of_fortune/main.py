
# Imports
from stewbeet import Mem, write_function

from ..emit import write_modes_calls, write_time_xp_bar
from .translations import write_translations

# Constants
FIRST_ITEM: int = 3
""" Seconds before the first random item, and between two of them. """


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "pillars_of_fortune"
	path: str = f"{ns}:modes/{mode}"
	translations: str = f"{path}/translations"

	# Write /calls/ and /translations/ functions
	write_modes_calls(mode, targets={"joined": f"{ns}:utils/classic_death"})
	write_translations()


	# /place_start (as a random player, positioned at the center of the map and rotated 0 0)
	write_function(f"{path}/place_start", f"""
execute if score #count {ns}.data matches ..12 run return run function {path}/place_player with storage {ns}:temp input
function {path}/place_rings
""")

	# /place_one (macro: distance_to_center)
	write_function(f"{path}/place_one", f"""
tag @s remove {ns}.place_pillar
tag @s remove {ns}.next_pillar
$execute positioned ^ ^ ^$(distance_to_center) align xyz run tp @s ~0.5 ~0.5 ~0.5 ~180 0
execute at @s run summon item_display ~ ~ ~ {{Tags:["{ns}.pillars_of_fortune"]}}
function {path}/choose_next
""")

	# /choose_next (tags the player of the next pillar: a teammate first in a game a competitive session plays in groups)
	write_function(f"{path}/choose_next", f"""
execute if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/pick_mate {{from:"{ns}.place_pillar",tag:"{ns}.next_pillar"}}
execute unless entity @e[tag={ns}.next_pillar] run tag @e[tag={ns}.place_pillar,sort=random,limit=1] add {ns}.next_pillar
""")

	# /place_player (a single circle, every player a step further around it)
	write_function(f"{path}/place_player", f"""
function {path}/place_one with storage {ns}:temp input
$execute rotated ~$(angle_difference) 0 as @e[tag={ns}.next_pillar,limit=1] run function {path}/place_player with storage {ns}:temp input
""")

	# /place_rings (concentric circles around the center, denser toward the edge so the outer players are not the loneliest)
	write_function(f"{path}/place_rings", f"""
# Fewest rings that hold everyone: ring k is 2 pi k long, and 7.85 instead of 6.283 leaves room to space the rings a bit less than the players
scoreboard players set #rings {ns}.data 0
scoreboard players set #triangle {ns}.data 0
scoreboard players set #squares {ns}.data 0
function {path}/place_rings_count

# Ring k weighs k x (2K + k): the density grows from 1 on the first ring to 1.5 on the last one, #weighted being the sum of the weights
scoreboard players operation #weighted {ns}.data = #triangle {ns}.data
scoreboard players operation #weighted {ns}.data *= #rings {ns}.data
scoreboard players set #factor {ns}.data 2
scoreboard players operation #weighted {ns}.data *= #factor {ns}.data
scoreboard players operation #weighted {ns}.data += #squares {ns}.data

# Gap between two rings (millis of blocks) that gives 10 blocks between neighbours of the middle ring
scoreboard players operation #gap {ns}.data = #count {ns}.data
scoreboard players set #factor {ns}.data 5
scoreboard players operation #gap {ns}.data *= #factor {ns}.data
scoreboard players operation #gap {ns}.data *= #rings {ns}.data
scoreboard players set #factor {ns}.data 10000
scoreboard players operation #gap {ns}.data *= #factor {ns}.data
scoreboard players operation #gap {ns}.data /= #weighted {ns}.data
scoreboard players set #factor {ns}.data 1000
scoreboard players operation #gap {ns}.data *= #factor {ns}.data
scoreboard players set #factor {ns}.data 12566
scoreboard players operation #gap {ns}.data /= #factor {ns}.data

scoreboard players set #ring {ns}.data 0
scoreboard players set #inner {ns}.data 0
function {path}/place_rings_loop
""")

	# /place_rings_count (#triangle ends as 1 + 2 + ... + #rings and #squares as 1 + 4 + ... + #rings squared)
	write_function(f"{path}/place_rings_count", f"""
scoreboard players add #rings {ns}.data 1
scoreboard players operation #triangle {ns}.data += #rings {ns}.data
scoreboard players operation #square {ns}.data = #rings {ns}.data
scoreboard players operation #square {ns}.data *= #rings {ns}.data
scoreboard players operation #squares {ns}.data += #square {ns}.data
scoreboard players operation #capacity {ns}.data = #triangle {ns}.data
scoreboard players set #factor {ns}.data 785
scoreboard players operation #capacity {ns}.data *= #factor {ns}.data
scoreboard players operation #needed {ns}.data = #count {ns}.data
scoreboard players set #factor {ns}.data 100
scoreboard players operation #needed {ns}.data *= #factor {ns}.data
execute if score #capacity {ns}.data < #needed {ns}.data run function {path}/place_rings_count
""")

	# /place_rings_loop (ring k gets the players between the cumulative weights of rings k-1 and k, so the shares add up to everyone)
	write_function(f"{path}/place_rings_loop", f"""
scoreboard players add #ring {ns}.data 1
scoreboard players operation #last_angle {ns}.data = #start {ns}.data
scoreboard players operation #last_angle {ns}.data -= #step {ns}.data
scoreboard players operation #weight {ns}.data = #rings {ns}.data
scoreboard players set #factor {ns}.data 2
scoreboard players operation #weight {ns}.data *= #factor {ns}.data
scoreboard players operation #weight {ns}.data += #ring {ns}.data
scoreboard players operation #weight {ns}.data *= #ring {ns}.data
scoreboard players operation #outer {ns}.data = #inner {ns}.data
scoreboard players operation #outer {ns}.data += #weight {ns}.data
scoreboard players operation #ring_left {ns}.data = #count {ns}.data
scoreboard players operation #ring_left {ns}.data *= #outer {ns}.data
scoreboard players operation #ring_left {ns}.data /= #weighted {ns}.data
scoreboard players operation #temp {ns}.data = #count {ns}.data
scoreboard players operation #temp {ns}.data *= #inner {ns}.data
scoreboard players operation #temp {ns}.data /= #weighted {ns}.data
scoreboard players operation #ring_left {ns}.data -= #temp {ns}.data
scoreboard players operation #inner {ns}.data = #outer {ns}.data

scoreboard players set #step {ns}.data 360000
scoreboard players operation #step {ns}.data /= #ring_left {ns}.data
scoreboard players operation #distance {ns}.data = #gap {ns}.data
scoreboard players operation #distance {ns}.data *= #ring {ns}.data

# Odd rings start on the axis, even rings half a step further so that neighbouring rings interleave
scoreboard players operation #start {ns}.data = #step {ns}.data
scoreboard players operation #start {ns}.data /= #factor {ns}.data
scoreboard players operation #parity {ns}.data = #ring {ns}.data
scoreboard players operation #parity {ns}.data %= #factor {ns}.data
execute if score #parity {ns}.data matches 1 run scoreboard players set #start {ns}.data 0

# In a game played in groups, a ring starts next to the last player of the ring before, who may be a teammate
execute if score #squads {ns}.competitive matches 1 if score #ring {ns}.data matches 2.. run scoreboard players operation #start {ns}.data += #last_angle {ns}.data

data modify storage {ns}:temp input set value {{angle_difference:0.0f,distance_to_center:0.0f,start_angle:0.0f}}
execute store result storage {ns}:temp input.angle_difference float 0.001 run scoreboard players get #step {ns}.data
execute store result storage {ns}:temp input.distance_to_center float 0.001 run scoreboard players get #distance {ns}.data
execute store result storage {ns}:temp input.start_angle float 0.001 run scoreboard players get #start {ns}.data
function {path}/place_ring with storage {ns}:temp input

execute if score #ring {ns}.data < #rings {ns}.data run function {path}/place_rings_loop
""")

	# /place_ring (macro: start_angle)
	write_function(f"{path}/place_ring", f"""
execute unless entity @e[tag={ns}.next_pillar] run function {path}/choose_next
$execute rotated $(start_angle) 0 as @e[tag={ns}.next_pillar,limit=1] run function {path}/place_ring_player with storage {ns}:temp input
""")

	# /place_ring_player (macro: angle_difference)
	write_function(f"{path}/place_ring_player", f"""
function {path}/place_one with storage {ns}:temp input
scoreboard players remove #ring_left {ns}.data 1
$execute if score #ring_left {ns}.data matches 1.. rotated ~$(angle_difference) 0 as @e[tag={ns}.next_pillar,limit=1] run function {path}/place_ring_player with storage {ns}:temp input
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
execute if score #process_end {ns}.data matches 0 run function {ns}:modes/_common/recap/show
function {ns}:modes/_common/process_end/winner_by_health
execute unless score #test_mode {ns}.data matches 1 if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 run advancement grant @a[tag=!detached,gamemode=survival,tag=!{ns}.went_below] only {ns}:visible/97

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /second
	write_function(f"{path}/second", f"""
# Classic timer
scoreboard players add #pillars_of_fortune_seconds {ns}.data 1
scoreboard players remove #remaining_time {ns}.data 1
function {path}/xp_bar

# Remove mounts
execute if score #pillars_of_fortune_seconds {ns}.data matches 1 as @a[tag=!detached,gamemode=survival,predicate={ns}:has_vehicle] run ride @s dismount
execute if score #pillars_of_fortune_seconds {ns}.data matches 1 run kill @e[tag={ns}.pillars_of_fortune]

# Give random item every {FIRST_ITEM} seconds
scoreboard players operation #temp {ns}.data = #pillars_of_fortune_seconds {ns}.data
scoreboard players operation #temp {ns}.data %= #{FIRST_ITEM} {ns}.data
execute if score #pillars_of_fortune_seconds {ns}.data matches 1.. if score #temp {ns}.data matches 0 as @a[tag=!detached,gamemode=survival] run loot give @s loot {ns}:random/vanilla

# Forbidden effects
effect clear @a[tag=!detached] mining_fatigue

# Everyone glows for the last 5 minutes, given every second as the random items hold milk
execute if score #remaining_time {ns}.data matches ..300 run effect give @a[tag=!detached,gamemode=survival] glowing infinite 0 true

# Swap players positions every minute after 3 minutes, and give 16 pale oak planks
execute if score #pillars_of_fortune_seconds {ns}.data matches 180.. run scoreboard players operation #swap {ns}.data = #pillars_of_fortune_seconds {ns}.data
execute if score #pillars_of_fortune_seconds {ns}.data matches 180.. run scoreboard players operation #swap {ns}.data %= #60 {ns}.data
execute if score #pillars_of_fortune_seconds {ns}.data matches 180.. if score #swap {ns}.data matches 55 run function {path}/swap/start
execute if score #pillars_of_fortune_seconds {ns}.data matches 180.. if score #swap {ns}.data matches 55 run give @a[tag=!detached,gamemode=survival] pale_oak_planks 16

# Advancement for the four riders of a happy ghast
execute unless score #test_mode {ns}.data matches 1 as @a[tag=!detached,gamemode=survival,predicate={ns}:has_vehicle] on vehicle if entity @s[type=happy_ghast] run function {path}/carpool

# Title action bar
function {ns}:modes/_common/compute_mins_secs
function {translations}/second
""")

	# /carpool (as a happy ghast)
	write_function(f"{path}/carpool", f"""
scoreboard players set #riders {ns}.data 0
execute on passengers if entity @s[type=player] run scoreboard players add #riders {ns}.data 1
execute if score #riders {ns}.data matches 4.. on passengers if entity @s[type=player] run advancement grant @s only {ns}:visible/88
""")

	# /crystal_kit and /hooked_player (rewards of the advancements of the same name)
	for name, achievement in (("crystal_kit", 100), ("hooked_player", 110)):
		write_function(f"{path}/{name}", f"""
advancement revoke @s only {ns}:{mode}/{name}
execute unless score #test_mode {ns}.data matches 1 if score #engine_state {ns}.data matches 3 if data storage {ns}:main {{current_game:"{mode}"}} if entity @s[tag=!detached,gamemode=survival] run advancement grant @s only {ns}:visible/{achievement}
""")

	# /start (brace-heavy: plain string, translation ref rewritten)
	write_function(f"{path}/start", f"""
execute as @a[tag=!detached] run gamemode survival @s
tag @a remove {ns}.went_below
effect give @a[tag=!detached] weakness 5 255 true
effect give @a[tag=!detached] saturation 5 255 true
effect give @a[tag=!detached] resistance 5 255 true
effect give @a[tag=!detached] regeneration 5 255 true
function {ns}:utils/set_dynamic_time

## Téléportation des joueurs
scoreboard players set #do_spreadplayers {ns}.data 0
function {ns}:maps/choose_map_for {{id:"pillars_of_fortune", maps:["pillars_of_fortune", "slimy_ground", "eternal_void", "floor_is_lava", "leather_boots", "ocean_waste", "void_desert"]}}
function {ns}:modes/pillars_of_fortune/translations/start

gamerule minecraft:mob_griefing true

scoreboard players set #remaining_time {ns}.data 596
scoreboard players set #pillars_of_fortune_seconds {ns}.data -1
scoreboard players set #pillars_of_fortune_ticks {ns}.data 0
scoreboard players set #process_end {ns}.data 0
function {ns}:modes/_common/recap/start/kills_mobs
scoreboard objectives setdisplay list {ns}.health

## Count the number of players to compute the angle difference between pillars (360 / number of players = angle difference)
# 360.000 for precision
execute store result score #count {ns}.data if entity @a[tag=!detached]
#execute as @e[limit=2] as @e[limit=2] as @e[limit=2] as @e[limit=2] run summon armor_stand ~ ~ ~ {{Tags:["{ns}.place_pillar"]}}
#scoreboard players add #count {ns}.data 16
scoreboard players set #angle_difference {ns}.data 360000
scoreboard players operation #angle_difference {ns}.data /= #count {ns}.data

## Compute the radius
# distance = 1.6 * count
scoreboard players set #distance_to_center {ns}.data 1600
scoreboard players operation #distance_to_center {ns}.data *= #count {ns}.data
# Clamp between 5000 (5 blocks) and 45000 (45 blocks)
execute if score #distance_to_center {ns}.data matches ..4999 run scoreboard players set #distance_to_center {ns}.data 5000
execute if score #distance_to_center {ns}.data matches 45001.. run scoreboard players set #distance_to_center {ns}.data 45000

## Prepare a storage for the angle to increment for each player we'll teleport
data modify storage {ns}:temp input set value {{angle_difference: 0.0f, distance_to_center: 0.0f}}
execute store result storage {ns}:temp input.angle_difference float 0.001 run scoreboard players get #angle_difference {ns}.data
execute store result storage {ns}:temp input.distance_to_center float 0.001 run scoreboard players get #distance_to_center {ns}.data

# Place players on pillars
tag @a[tag=!detached] add {ns}.place_pillar
execute if data storage {ns}:main {{map:"pillars_of_fortune"}} in {ns}:game positioned 10050 142 -11950 rotated 0 0 as @e[tag={ns}.place_pillar,sort=random,limit=1] run function {ns}:modes/pillars_of_fortune/place_start
execute if data storage {ns}:main {{map:"slimy_ground"}} in {ns}:game positioned 6050 142 -7950 rotated 0 0 as @e[tag={ns}.place_pillar,sort=random,limit=1] run function {ns}:modes/pillars_of_fortune/place_start
execute if data storage {ns}:main {{map:"eternal_void"}} in {ns}:game positioned 8050 142 -7950 rotated 0 0 as @e[tag={ns}.place_pillar,sort=random,limit=1] run function {ns}:modes/pillars_of_fortune/place_start
execute if data storage {ns}:main {{map:"floor_is_lava"}} in {ns}:game positioned 8050 142 2050 rotated 0 0 as @e[tag={ns}.place_pillar,sort=random,limit=1] run function {ns}:modes/pillars_of_fortune/place_start
execute if data storage {ns}:main {{map:"leather_boots"}} in {ns}:game positioned 8050 142 4050 rotated 0 0 as @e[tag={ns}.place_pillar,sort=random,limit=1] run function {ns}:modes/pillars_of_fortune/place_start
execute if data storage {ns}:main {{map:"ocean_waste"}} in {ns}:game positioned 8050 142 6050 rotated 0 0 as @e[tag={ns}.place_pillar,sort=random,limit=1] run function {ns}:modes/pillars_of_fortune/place_start
execute if data storage {ns}:main {{map:"void_desert"}} in {ns}:game positioned 2050 142 8050 rotated 0 0 as @e[tag={ns}.place_pillar,sort=random,limit=1] run function {ns}:modes/pillars_of_fortune/place_start
""")

	# /stop (empty)
	write_function(f"{path}/stop", f"""
function {ns}:modes/_common/recap/stop
""")

	# /tick
	write_function(f"{path}/tick", f"""
scoreboard players add #pillars_of_fortune_ticks {ns}.data 1

## Death system
execute in {ns}:game run spawnpoint @a[tag=!detached] 0 70 0
function {ns}:utils/on_death_run_function {{function:"{ns}:utils/classic_death"}}

## Advancements, before the end of the game stops this function from being called
execute unless score #test_mode {ns}.data matches 1 run advancement grant @a[tag=!detached,scores={{{ns}.temp.kills=3..}}] only {ns}:visible/91
execute unless score #test_mode {ns}.data matches 1 if score #pillars_of_fortune_seconds {ns}.data matches {FIRST_ITEM}..{FIRST_ITEM + 9} run advancement grant @a[tag=!detached,scores={{{ns}.temp.deaths=1..}}] only {ns}:visible/90
# A pillar ends at y=141: feet at 140 stand one layer below it, while a slab, a boat or a minecart keeps them a little above
execute if score #pillars_of_fortune_seconds {ns}.data matches 1.. as @a[tag=!detached,gamemode=survival,tag=!{ns}.went_below] at @s if entity @s[y=-1000,dy=1139.05] run tag @s add {ns}.went_below

# Feet at y=185 or more
execute unless score #test_mode {ns}.data matches 1 if score #pillars_of_fortune_seconds {ns}.data matches 1.. as @a[tag=!detached,gamemode=survival] at @s unless entity @s[y=-1000,dy=1184] run advancement grant @s only {ns}:visible/98

## Don't move and make pillars
execute if score #pillars_of_fortune_seconds {ns}.data matches ..0 as @a[tag=!detached,gamemode=survival,predicate=!{ns}:has_vehicle] at @s run ride @s mount @e[tag={ns}.pillars_of_fortune,sort=nearest,limit=1]
execute if score #pillars_of_fortune_seconds {ns}.data matches ..0 at @e[tag={ns}.pillars_of_fortune] run fill ~ 110 ~ ~ ~-2 ~ bedrock
execute if score #pillars_of_fortune_seconds {ns}.data matches ..0 if data storage {ns}:main {{map:"void_desert"}} at @e[tag={ns}.pillars_of_fortune] run fill ~ 111 ~ ~ ~-2 ~ red_sand
execute if score #pillars_of_fortune_seconds {ns}.data matches ..0 at @e[tag={ns}.pillars_of_fortune] run setblock ~ ~ ~ light


## End game
function {ns}:modes/_common/count_survivors
execute if score #pillars_of_fortune_seconds {ns}.data matches 1.. if score #remaining_players {ns}.data matches ..1 run function {path}/process_end
execute if score #remaining_time {ns}.data matches ..0 run function {path}/process_end
""")

	# /wither (hurt by the effect or killed by the mob, the death being counted before)
	write_function(f"{path}/wither", f"""
advancement revoke @s only {ns}:pillars_of_fortune/wither
execute unless score #test_mode {ns}.data matches 1 if data storage {ns}:main {{current_game:"{mode}"}} if score @s {ns}.temp.deaths matches 1.. run advancement grant @s only {ns}:visible/89
""")

	# /xp_bar
	write_time_xp_bar(f"{path}/xp_bar", 600, "#pillars_of_fortune_seconds")

	# === swap ===

	# /swap/start
	write_function(f"{path}/swap/start", f"""
# Everyone but the players falling, on foot or with their mount (a happy ghast flies)
tag @a[tag=!detached,gamemode=survival] add {ns}.to_swap
execute as @a[tag={ns}.to_swap,predicate=!{ns}:has_vehicle] at @s if block ~ ~-0.1 ~ air run tag @s remove {ns}.to_swap
execute as @a[tag={ns}.to_swap,predicate={ns}:has_vehicle] on vehicle unless entity @s[type=happy_ghast] at @s if block ~ ~-0.1 ~ air on passengers run tag @s remove {ns}.to_swap

execute if entity @a[tag={ns}.to_swap] run function {path}/swap/main
""")

	# /swap/main
	write_function(f"{path}/swap/main", f"""
# Swap one player with another
execute as @r[tag={ns}.to_swap] at @s run function {path}/swap/player_1

# Recursive call if remaining players to swap
execute if entity @a[tag={ns}.to_swap] run function {path}/swap/main
""")

	# /swap/player_1
	write_function(f"{path}/swap/player_1", f"""
# Summon temporary marker to keep player's position
summon marker ~ ~ ~ {{Tags:["{ns}.swap_marker"]}}

# Add temporary tag & remove to_swap
tag @s add {ns}.player_1
tag @s remove {ns}.to_swap
execute on vehicle run tag @s add {ns}.swap_mount_1

# Execute function for player 2
execute as @r[tag={ns}.to_swap] at @s run function {path}/swap/player_2

# Clean up, the last player of an odd number having found nobody to swap with
kill @e[type=marker,tag={ns}.swap_marker]
tag @e[tag={ns}.swap_mount_1] remove {ns}.swap_mount_1
tag @e[tag={ns}.swap_mount_2] remove {ns}.swap_mount_2
tag @s remove {ns}.player_1
""")

	# /swap/player_2
	write_function(f"{path}/swap/player_2", f"""
# Mounts stay where they are, both riders leave them first
execute on vehicle run tag @s add {ns}.swap_mount_2
ride @s dismount
ride @p[tag={ns}.player_1] dismount

# Teleport player 1 to self
tp @p[tag={ns}.player_1] ~ ~ ~ ~ ~

# Teleport self to marker
tp @s @e[type=marker,tag={ns}.swap_marker,limit=1]

# Each one takes the mount of the other
ride @p[tag={ns}.player_1] mount @e[tag={ns}.swap_mount_2,limit=1]
ride @s mount @e[tag={ns}.swap_mount_1,limit=1]

# Remove to_swap
tag @s remove {ns}.to_swap
""")

