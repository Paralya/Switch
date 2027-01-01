# Imports
from stewbeet import Mem, write_function


# Functions
def write_translations(forfeit_seconds: int) -> None:
	""" Write the call_of_duty translation functions at switch:modes/call_of_duty/translations/* """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/call_of_duty/translations"
	prefix: str = f'{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}}'
	winners: str = f'{{"selector":"@a[tag={ns}.winner]"}}'
	won: str = f"if entity @a[tag={ns}.winner]"

	# /match_end
	write_function(f"{path}/match_end", f"""
# French
execute {won} unless score #cod_forfeit {ns}.data matches 1 run tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["",{prefix},{{"text":" Fin du mini-jeu avec une victoire de "}},{winners},{{"text":" !"}}]
execute {won} if score #cod_forfeit {ns}.data matches 1 run tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["",{prefix},{{"text":" Fin du mini-jeu, victoire par forfait de "}},{winners},{{"text":" !"}}]
execute unless entity @a[tag={ns}.winner] run tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["",{prefix},{{"text":" Fin du mini-jeu ! Désolé mais il y a égalité !"}}]

# English
execute {won} unless score #cod_forfeit {ns}.data matches 1 run tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["",{prefix},{{"text":" End of mini-game with a victory of "}},{winners},{{"text":"!"}}]
execute {won} if score #cod_forfeit {ns}.data matches 1 run tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["",{prefix},{{"text":" End of mini-game, won by forfeit by "}},{winners},{{"text":"!"}}]
execute unless entity @a[tag={ns}.winner] run tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["",{prefix},{{"text":" End of mini-game! Sorry, but it's a tie!"}}]
""")

	# /refused
	write_function(f"{path}/refused", f"""
# French
tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["",{prefix},{{"text":" La partie n'a pas pu démarrer, on passe au vote suivant.","color":"red"}}]

# English
tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["",{prefix},{{"text":" The game could not start, on to the next vote.","color":"red"}}]
""")

	# /alone
	write_function(f"{path}/alone", f"""
# French
tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["",{prefix},{{"text":" Il n'y a plus d'adversaire : victoire par forfait dans {forfeit_seconds} secondes si personne ne revient.","color":"yellow"}}]

# English
tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["",{prefix},{{"text":" There is no opponent left: victory by forfeit in {forfeit_seconds} seconds if nobody comes back.","color":"yellow"}}]
""")

