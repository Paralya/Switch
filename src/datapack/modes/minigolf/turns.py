""" The minigolf with a single ball per group, when a competitive session plays it in groups: a new player after every shot. """
# Imports
from stewbeet import Mem, write_function

# Constants
NOT_PLAYED: int = -1
""" golf_ball.cooldown of a player who has not shot in their turn. A shot sets it to 51, and the turn ends when it is back to 0. """


# Functions
def write_turns() -> None:
	""" Write turn/tick, which ends the turns, turn/give, run as the one who shot or is absent, and turn/take_over, for one who left the server. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/minigolf/turn"
	turns: str = f"{ns}:competitive/squads/turns"
	ball: str = f"@e[tag={ns}.given,limit=1]"
	display: str = f"@e[type=item_display,tag={ns}.given_display,limit=1]"
	last_spot: str = 'item.components."minecraft:custom_data".Pos'
	welcome: str = f'function {turns}/welcome {{fr:"À vous de jouer !",en:"Your turn to play!"}}'

	write_function(f"{path}/tick", f"""
execute as @a[tag=!detached,tag=!{ns}.watcher,scores={{{ns}.alive=1,golf_ball.cooldown=0,golf_ball.shots=1..}}] run function {path}/give

scoreboard players set @a[scores={{golf_ball.right_click=1..}}] {ns}.competitive.idle 0
execute if score #minigolf_seconds {ns}.data matches 1.. if score #remaining_time {ns}.data matches 1.. as @a[tag=!detached,tag=!{ns}.watcher,scores={{{ns}.alive=1}}] if function {turns}/is_absent run function {path}/give
""")
	write_function(f"{path}/give", f"""
scoreboard players set @s golf_ball.cooldown {NOT_PLAYED}
execute unless function {turns}/pass run return 0

execute on vehicle run tag @s add {ns}.given
ride @s dismount
clear @s
effect clear @s invisibility
attribute @s scale base reset
scoreboard players reset @s {ns}.alive
execute at @s as @a[tag={ns}.next_turn] run function {path}/take
execute as @e[tag={ns}.given] run tag @s remove {ns}.given
function {turns}/watch
""")

	# /turn/take (at the one who shot, whose view the next one keeps)
	# The library puts the player whose head the ball carries back on it every tick. The spot of the last shot is kept beside that head
	write_function(f"{path}/take", f"""
scoreboard players set @s {ns}.alive 1
scoreboard players set @s golf_ball.cooldown {NOT_PLAYED}
gamemode adventure @s
attribute @s scale base set 0.5

execute as {ball} on passengers if entity @s[type=item_display] run tag @s add {ns}.given_display
data modify storage {ns}:temp last_spot set from entity {display} {last_spot}
loot replace entity {display} container.0 loot golf_ball:player_head
data modify entity {display} {last_spot} set from storage {ns}:temp last_spot
tag {display} remove {ns}.given_display

execute positioned as {ball} run tp @s ~ ~ ~ ~ ~
ride @s mount {ball}
{welcome}
""")

	# The ball leaves the server with its player, so another one starts from where they were
	write_function(f"{path}/take_over", f"""
scoreboard players set @s {ns}.alive 1
gamemode adventure @s
execute at @s run function golf_ball:summon
scoreboard players set @s golf_ball.cooldown {NOT_PLAYED}
{welcome}
""")

