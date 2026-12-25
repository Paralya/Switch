""" The minigolf with a single ball per group, when a competitive session plays it in groups: a new player after every shot. """
# Imports
from stewbeet import Mem, write_advancement, write_function

# Constants
NOT_PLAYED: int = -1
""" golf_ball.cooldown of a player who has not shot in their turn. A shot sets it to 51, and the turn ends when it is back to 0. """


# Functions
def write_turns() -> None:
	write_passing()
	write_giving_up()


def write_passing() -> None:
	""" Write turn/tick, which ends the turns, turn/give, run as the one who shot or is absent, and turn/take_over, for one who left the server. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/minigolf/turn"
	turns: str = f"{ns}:competitive/squads/turns"
	ball: str = f"@e[tag={ns}.given,limit=1]"
	display: str = f"@e[type=item_display,tag={ns}.given_display,limit=1]"
	last_spot: str = 'item.components."minecraft:custom_data".Pos'
	welcome: str = f'function {turns}/welcome {{fr:"À vous de jouer !",en:"Your turn to play!"}}'
	playing: str = f"@a[tag=!detached,tag=!{ns}.watcher,scores={{{ns}.alive=1}}]"

	write_function(f"{path}/tick", f"""
execute unless score #remaining_time {ns}.data matches 1.. run return 0
execute as {playing} if score @s golf_ball.cooldown matches 0 if score @s golf_ball.shots matches 1.. run function {path}/give
execute as {playing} if items entity @s hotbar.8 barrier[custom_data~{{exit_golf_ball:true}}] run function {path}/offer_give_up

scoreboard players set @a[scores={{golf_ball.right_click=1..}}] {ns}.competitive.idle 0
execute if score #minigolf_seconds {ns}.data matches 1.. as {playing} if function {turns}/is_absent run function {path}/give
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


def write_giving_up() -> None:
	""" Write turn/offer_give_up, which changes the item that ends the ball while a teammate can play on, and turn/give_up, run as who eats it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/minigolf/turn"
	alone: str = f"execute unless entity @s[tag={ns}.watcher] run"
	write_function(f"{path}/offer_give_up", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute if entity @a[tag=!detached,tag={ns}.watcher,tag=!{ns}.turns_done,predicate={ns}:competitive/same_group] run function {ns}:modes/minigolf/translations/give_up_item
""")
	write_advancement(f"{ns}:minigolf/give_up", {
		"criteria": {"requirement": {
			"trigger": "minecraft:consume_item",
			"conditions": {"item": {"predicates": {"minecraft:custom_data": f"{{{ns}:{{give_up:true}}}}"}}},
		}},
		"rewards": {"function": f"{path}/give_up"},
	})
	write_function(f"{path}/give_up", f"""
advancement revoke @s only {ns}:minigolf/give_up
tag @s add {ns}.turns_done
scoreboard players set @s {ns}.competitive.idle 0
function {path}/give
{alone} tag @a[tag=!detached,predicate={ns}:competitive/same_group] remove {ns}.absent
{alone} function {path}/give
{alone} return run function golf_ball:ball/exit_player

gamemode spectator @s
function {ns}:modes/minigolf/translations/give_up
""")

