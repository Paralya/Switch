
# Imports
from stewbeet import Mem, write_function

from .jump_timer_admin import write_jump_timer_admin_functions
from .jumps import JUMPS


def write_jump_timer_functions() -> None:
	""" Write the jump timer functions at switch:player/jump_timer/* (best times leaderboards for the lobby jumps).

	Crossing the start line (1 block in front of the jump tp) starts/restarts the timer, shown in the actionbar.
	The time is measured by a per-player /stopwatch (wall clock, lag resistant) and stored in centiseconds.
	Any teleportation but a practice checkpoint cancels the timer (cinematic launch, detach) and finishing a jump requires an active timer for that jump.
	A prestige ceremony only pauses it, since the player is put back where they were.
	Best times are stored sorted in the "{ns}:jumps" storage: a new best time is inserted at the correct position directly instead of sorting the whole list.
	A run finished in Practice Mode goes to its own list "practice.<jump>", which the boards show after the normal times, until the player has a normal time.
	Admins can edit the leaderboards with a chat menu: /function {ns}:player/jump_timer/admin/menu
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:player/jump_timer"
	write_jump_timer_translations()

	# Objectives and storage setup (appended to switch:load)
	storage_init: str = "\n".join(
		f"execute unless data storage {ns}:jumps {times} run data modify storage {ns}:jumps {times} set value []"
		for _, key, _, _, _, _ in JUMPS for times in (key, f"practice.{key}")
	)
	write_function(f"{ns}:load", f"""
# Jump timers (best times leaderboards)
scoreboard objectives add {ns}.jump_timer dummy
scoreboard objectives add {ns}.jump_timer_id dummy
scoreboard objectives add {ns}.jump_timer_paused dummy
{storage_init}

# One-time migration: drop the practice times of the players who have a normal one. The guard score persists.
execute unless score #jump_timer_practice_migrated {ns}.data matches 1 run function {ns}:player/jump_timer/migrate
scoreboard players set #jump_timer_practice_migrated {ns}.data 1
""")

	# /migrate (fill each practice list again, without the players who have a normal time)
	write_function(f"{path}/migrate", "\n".join(f"""
data modify storage {ns}:temp jt_mig set value {{jump:"{key}"}}
data modify storage {ns}:temp jt_mig_src set from storage {ns}:jumps practice.{key}
data modify storage {ns}:jumps practice.{key} set value []
execute if data storage {ns}:temp jt_mig_src[0] run function {ns}:player/jump_timer/migrate_loop"""
		for _, key, _, _, _, _ in JUMPS
	))

	# /migrate_loop
	write_function(f"{path}/migrate_loop", f"""
data modify storage {ns}:temp jt_mig.name set from storage {ns}:temp jt_mig_src[0].name
function {ns}:player/jump_timer/migrate_entry with storage {ns}:temp jt_mig
data remove storage {ns}:temp jt_mig_src[0]
execute if data storage {ns}:temp jt_mig_src[0] run function {ns}:player/jump_timer/migrate_loop
""")

	# /migrate_entry (macro: jump, name)
	write_function(f"{path}/migrate_entry", f"""
$execute unless data storage {ns}:jumps $(jump)[{{name:"$(name)"}}] run data modify storage {ns}:jumps practice.$(jump) append from storage {ns}:temp jt_mig_src[0]
""")

	# /tick (called by {ns}:player/tick_detach, before the jumps completion checks)
	start_lines: str = "\n".join(
		f"execute if entity @s[x={x},y={y},z={z},dx=0,dy=1,dz=0,gamemode=!creative,gamemode=!spectator] run function {ns}:player/jump_timer/start {{id:{jump_id}}}"
		for jump_id, _, _, _, (x, y, z), _ in JUMPS
	)
	write_function(f"{path}/tick", f"""
# Start/restart the timer when crossing a start line (1 block in front of the jump tp)
{start_lines}

# Update the timer from the stopwatch and show it in the actionbar
execute if entity @s[tag={ns}.jump_timing] run function {ns}:player/jump_timer/query
execute if entity @s[tag={ns}.jump_timing] run function {ns}:player/jump_timer/actionbar
""")

	# /start (each player has its own stopwatch "{ns}:jump_timer/<player id>", wall clock so lag resistant)
	write_function(f"{path}/start", f"""
$scoreboard players set @s {ns}.jump_timer_id $(id)
scoreboard players set @s {ns}.jump_timer 0
scoreboard players set @s {ns}.jump_timer_paused 0
tag @s add {ns}.jump_timing
execute store result storage {ns}:temp jt_sw.pid int 1 run scoreboard players get @s {ns}.id
function {ns}:player/jump_timer/stopwatch_start with storage {ns}:temp jt_sw

# A checkpoint placed before this start could skip part of the jump
execute if entity @s[tag={ns}.practice] run function {ns}:player/practice/clear_checkpoints
""")
	write_function(f"{path}/stopwatch_start", f"""
$stopwatch create {ns}:jump_timer/$(pid)
$stopwatch restart {ns}:jump_timer/$(pid)
""")

	# /query (stores the elapsed time of the player stopwatch in centiseconds, without its pauses)
	write_function(f"{path}/query", f"""
execute store result storage {ns}:temp jt_sw.pid int 1 run scoreboard players get @s {ns}.id
function {ns}:player/jump_timer/stopwatch_query with storage {ns}:temp jt_sw
scoreboard players operation @s {ns}.jump_timer -= @s {ns}.jump_timer_paused
""")
	write_function(f"{path}/stopwatch_query", f"""
$execute store result score @s {ns}.jump_timer run stopwatch query {ns}:jump_timer/$(pid) 100
""")

	# /resume (counts as a pause all the time since the last /query, for a player whose lobby tick was suspended)
	write_function(f"{path}/resume", f"""
scoreboard players operation #paused_at {ns}.data = @s {ns}.jump_timer
function {ns}:player/jump_timer/query
scoreboard players operation @s {ns}.jump_timer_paused += @s {ns}.jump_timer
scoreboard players operation @s {ns}.jump_timer_paused -= #paused_at {ns}.data
""")

	# /cancel (called by anything that teleports a player: cinematic launch, detach)
	write_function(f"{path}/cancel", f"""
scoreboard players set @s {ns}.jump_timer_id 0
scoreboard players set @s {ns}.jump_timer 0
tag @s remove {ns}.jump_timing
execute store result storage {ns}:temp jt_sw.pid int 1 run scoreboard players get @s {ns}.id
function {ns}:player/jump_timer/stopwatch_remove with storage {ns}:temp jt_sw
""")
	write_function(f"{path}/stopwatch_remove", f"""
$stopwatch remove {ns}:jump_timer/$(pid)
""")

	# Cinemalya fires this as the player right before the camera takes them, which is a teleport like any other
	write_function(f"{path}/on_cinematic", f"""
execute if entity @s[tag={ns}.jump_timing] run function {ns}:player/jump_timer/cancel
""", tags=["cinemalya:v1/signals/on_launch"])

	# /compute_display (#jump_time centiseconds -> #secs seconds and #d1 #d2 centiseconds digits)
	write_function(f"{path}/compute_display", f"""
scoreboard players operation #secs {ns}.data = #jump_time {ns}.data
scoreboard players operation #secs {ns}.data /= #100 {ns}.data
scoreboard players operation #cents {ns}.data = #jump_time {ns}.data
scoreboard players operation #cents {ns}.data %= #100 {ns}.data
scoreboard players operation #d1 {ns}.data = #cents {ns}.data
scoreboard players operation #d1 {ns}.data /= #10 {ns}.data
scoreboard players operation #d2 {ns}.data = #cents {ns}.data
scoreboard players operation #d2 {ns}.data %= #10 {ns}.data
""")

	# /actionbar (shows the jump the timer is linked to, with the same name/color as its lobby item)
	actionbar_lines: str = "\n".join(
		f'execute if score @s {ns}.jump_timer_id matches {jump_id} run title @s actionbar [{{"text":"⌛ ","color":"white"}},{{"text":"{name}","color":"{color}"}},{{"text":" : ","color":"gray"}},{{"score":{{"name":"#secs","objective":"{ns}.data"}},"color":"yellow"}},{{"text":".","color":"yellow"}},{{"score":{{"name":"#d1","objective":"{ns}.data"}},"color":"yellow"}},{{"score":{{"name":"#d2","objective":"{ns}.data"}},"color":"yellow"}},{{"text":"s","color":"yellow"}}]'
		for jump_id, _, name, color, _, _ in JUMPS
	)
	write_function(f"{path}/actionbar", f"""
scoreboard players operation #jump_time {ns}.data = @s {ns}.jump_timer
function {ns}:player/jump_timer/compute_display
{actionbar_lines}
""")

	# /finish (macro: jump key, called by tick_detach when reaching a jump end with an active timer for it)
	write_function(f"{path}/finish", f"""
# Grant the jump completion advancement, which lights its star in the lobby inventory
$advancement grant @s[tag=!{ns}.practice] only {ns}:visible/jump_$(jump)
function {ns}:player/setup_lobby_jumps

# Stop the timer (querying the exact final time) and compute the time display digits
function {ns}:player/jump_timer/query
scoreboard players operation #jump_time {ns}.data = @s {ns}.jump_timer
function {ns}:player/jump_timer/actionbar
function {ns}:player/jump_timer/cancel
function {ns}:player/jump_timer/compute_display

# Get the username of the player
function {ns}:utils/read_profile
$data modify storage {ns}:temp jt_input set value {{jump:"$(jump)",times:"$(jump)",player:"",time:0,s:0,d1:0,d2:0}}
$execute if entity @s[tag={ns}.practice] run data modify storage {ns}:temp jt_input.times set value "practice.$(jump)"
data modify storage {ns}:temp jt_input.player set from storage {ns}:temp profile.name

# Fill the time values and update the leaderboard
execute store result storage {ns}:temp jt_input.time int 1 run scoreboard players get #jump_time {ns}.data
execute store result storage {ns}:temp jt_input.s int 1 run scoreboard players get #secs {ns}.data
execute store result storage {ns}:temp jt_input.d1 int 1 run scoreboard players get #d1 {ns}.data
execute store result storage {ns}:temp jt_input.d2 int 1 run scoreboard players get #d2 {ns}.data
function {ns}:player/jump_timer/record with storage {ns}:temp jt_input
""")

	# /record (macro: jump, times, player, time, s, d1, d2)
	write_function(f"{path}/record", f"""
# Build the display string of the new time
$data modify storage {ns}:temp jt_input.display set value "$(s).$(d1)$(d2)s"

# A player with a normal time has no practice one
$execute if entity @s[tag={ns}.practice] if data storage {ns}:jumps $(jump)[{{name:"$(player)"}}] run data modify storage {ns}:temp jt_input.old_display set from storage {ns}:jumps $(jump)[{{name:"$(player)"}}].display
execute if data storage {ns}:temp jt_input.old_display run playsound block.note_block.pling ambient @s
execute if data storage {ns}:temp jt_input.old_display run return run function {ns}:player/translations/jump_timer_no_record

# Get the current best time of the player (if any)
$scoreboard players set #new_time {ns}.data $(time)
scoreboard players set #old_time {ns}.data 2147483647
$execute if data storage {ns}:jumps $(times)[{{name:"$(player)"}}] store result score #old_time {ns}.data run data get storage {ns}:jumps $(times)[{{name:"$(player)"}}].time

# If the new time is not better, keep the old one and stop here
$execute if score #new_time {ns}.data >= #old_time {ns}.data run data modify storage {ns}:temp jt_input.old_display set from storage {ns}:jumps $(times)[{{name:"$(player)"}}].display
execute if score #new_time {ns}.data >= #old_time {ns}.data run playsound block.note_block.pling ambient @s
execute if score #new_time {ns}.data >= #old_time {ns}.data run return run function {ns}:player/translations/jump_timer_no_record

# Insert the new time at the correct position (sets #rank) and congratulate the player
function {ns}:player/jump_timer/insert with storage {ns}:temp jt_input
playsound entity.player.levelup ambient @s
function {ns}:player/translations/jump_timer_record
""")

	# /insert (macro: jump, times (the list path, "<jump>" or "practice.<jump>"), player, time, s, d1, d2; shared by /record and /admin/set_time)
	write_function(f"{path}/insert", f"""
# Remove the old entries of the player, then walk the sorted list to find the insertion position
$scoreboard players set #new_time {ns}.data $(time)
$data remove storage {ns}:jumps practice.$(jump)[{{name:"$(player)"}}]
$data remove storage {ns}:jumps $(times)[{{name:"$(player)"}}]
$data modify storage {ns}:temp jt_rest set from storage {ns}:jumps $(times)
data modify storage {ns}:temp jt_new set value []
execute if data storage {ns}:temp jt_rest[0] run function {ns}:player/jump_timer/insert_loop

# Insert the new time at the found position (#rank), then append the remaining slower times
$data modify storage {ns}:temp jt_new append value {{name:"$(player)",time:$(time),display:"$(s).$(d1)$(d2)s"}}
execute store result score #rank {ns}.data if data storage {ns}:temp jt_new[]
data modify storage {ns}:temp jt_new append from storage {ns}:temp jt_rest[]
$data modify storage {ns}:jumps $(times) set from storage {ns}:temp jt_new

# Kill the best times display to force a refresh
$execute as @e[type=text_display,tag={ns}.stat_display,tag=jump_$(jump)] run kill @s
""")

	# /insert_loop (append the faster or equal times to the new list, stop at the first slower one)
	write_function(f"{path}/insert_loop", f"""
execute store result score #cur_time {ns}.data run data get storage {ns}:temp jt_rest[0].time
execute if score #cur_time {ns}.data > #new_time {ns}.data run return 1
data modify storage {ns}:temp jt_new append from storage {ns}:temp jt_rest[0]
data remove storage {ns}:temp jt_rest[0]
execute if data storage {ns}:temp jt_rest[0] run function {ns}:player/jump_timer/insert_loop
""")

	# /username_change (macro: username, old_username; called on login by {ns}:player/username_change/update_everything)
	rename_lines: str = "\n".join(
		f'$data remove storage {ns}:jumps {times}[{{name:"$(username)"}}]\n'
		f'$execute if data storage {ns}:jumps {times}[{{name:"$(old_username)"}}] run data modify storage {ns}:jumps {times}[{{name:"$(old_username)"}}].name set value "$(username)"\n'
		f'$execute if data storage {ns}:jumps {times}[{{name:"$(username)"}}] run kill @e[type=text_display,tag={ns}.stat_display,tag=jump_{key}]'
		for _, key, _, _, _, _ in JUMPS for times in (key, f"practice.{key}")
	)
	write_function(f"{path}/username_change", f"""
# Move the best times of the old username to the new one (killed displays get resummoned refreshed)
{rename_lines}
""")

	write_jump_timer_admin_functions()
def write_jump_timer_translations() -> None:
	""" Write the jump timer translation functions at switch:player/translations/jump_timer_* """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:player/translations"

	# /jump_timer_record
	write_function(f"{path}/jump_timer_record", f"""
# French
tellraw @s[scores={{{ns}.lang=0}},tag=!{ns}.practice] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Jump terminé en ","color":"green"}},{{"nbt":"jt_input.display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":" ! Nouveau record personnel : ","color":"green"}},{{"text":"#","color":"gold"}},{{"score":{{"name":"#rank","objective":"{ns}.data"}},"color":"gold"}},{{"text":" du classement !","color":"green"}}]
tellraw @s[scores={{{ns}.lang=0}},tag={ns}.practice] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Jump terminé en Practice Mode en ","color":"green"}},{{"nbt":"jt_input.display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":" ! Nouveau record personnel : ","color":"green"}},{{"text":"#","color":"gold"}},{{"score":{{"name":"#rank","objective":"{ns}.data"}},"color":"gold"}},{{"text":" des temps Practice !","color":"green"}}]

# English
tellraw @s[scores={{{ns}.lang=1}},tag=!{ns}.practice] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Jump completed in ","color":"green"}},{{"nbt":"jt_input.display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":"! New personal best: ","color":"green"}},{{"text":"#","color":"gold"}},{{"score":{{"name":"#rank","objective":"{ns}.data"}},"color":"gold"}},{{"text":" on the leaderboard!","color":"green"}}]
tellraw @s[scores={{{ns}.lang=1}},tag={ns}.practice] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Jump completed in Practice Mode in ","color":"green"}},{{"nbt":"jt_input.display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":"! New personal best: ","color":"green"}},{{"text":"#","color":"gold"}},{{"score":{{"name":"#rank","objective":"{ns}.data"}},"color":"gold"}},{{"text":" of the Practice times!","color":"green"}}]
""")

	# /jump_timer_no_record
	write_function(f"{path}/jump_timer_no_record", f"""
# French
tellraw @s[scores={{{ns}.lang=0}},tag=!{ns}.practice] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Jump terminé en ","color":"gray"}},{{"nbt":"jt_input.display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":" (record personnel : ","color":"gray"}},{{"nbt":"jt_input.old_display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":")","color":"gray"}}]
tellraw @s[scores={{{ns}.lang=0}},tag={ns}.practice] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Jump terminé en Practice Mode en ","color":"gray"}},{{"nbt":"jt_input.display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":" (record personnel : ","color":"gray"}},{{"nbt":"jt_input.old_display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":")","color":"gray"}}]

# English
tellraw @s[scores={{{ns}.lang=1}},tag=!{ns}.practice] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Jump completed in ","color":"gray"}},{{"nbt":"jt_input.display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":" (personal best: ","color":"gray"}},{{"nbt":"jt_input.old_display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":")","color":"gray"}}]
tellraw @s[scores={{{ns}.lang=1}},tag={ns}.practice] ["",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Jump completed in Practice Mode in ","color":"gray"}},{{"nbt":"jt_input.display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":" (personal best: ","color":"gray"}},{{"nbt":"jt_input.old_display","storage":"{ns}:temp","interpret":true,"color":"yellow"}},{{"text":")","color":"gray"}}]
""")

