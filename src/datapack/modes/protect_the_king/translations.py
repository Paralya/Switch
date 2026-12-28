
# Imports
from stewbeet import Mem, write_function


def write_translations():
	""" Write the protect_the_king translation functions at switch:modes/protect_the_king/translations/* """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/protect_the_king/translations"

	# /no_winner
	write_function(f"{path}/no_winner", f"""
# French
execute if score #kings {ns}.data matches 2.. run tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["\\n",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Fin de partie, temps écoulé ! Aucun des camps n'est sorti vainqueur au bout de 15 minutes !"}}]
execute if score #kings {ns}.data matches 0 run tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["\\n",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Fin de partie, aucun des camps n'est sorti vainqueur car il n'y a plus aucun roi en vie !"}}]

# English
execute if score #kings {ns}.data matches 2.. run tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["\\n",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Game over, time up! No side is the winner after 15 minutes!"}}]
execute if score #kings {ns}.data matches 0 run tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["\\n",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Game over, no side has won because there are no kings left alive!"}}]
""")

	# /victory (macro: the arguments of a KingTeam)
	write_function(f"{path}/victory", f"""
# French
$tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["\\n",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Fin de partie, victoire des "}},{{"text":"$(fr)s","color":"$(color)"}},{{"text":" ! GG à "}},{{"selector":"@a[tag=!detached,team={ns}.temp.$(team)_king]"}},{{"text":", "}},{{"selector":"@a[tag=!detached,gamemode=!spectator,team={ns}.temp.$(team)]"}}]

# English
$tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["\\n",{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Game over, victory for "}},{{"text":"$(team)","color":"$(color)"}},{{"text":" team! GG to "}},{{"selector":"@a[tag=!detached,team={ns}.temp.$(team)_king]"}},{{"text":", "}},{{"selector":"@a[tag=!detached,gamemode=!spectator,team={ns}.temp.$(team)]"}}]
""")

	# /king_fallen (macro: the arguments of a KingTeam)
	write_function(f"{path}/king_fallen", f"""
# French
$tellraw @a[scores={{{ns}.lang=0}},tag=!detached] [{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" Le "}},{{"text":"roi $(fr)","color":"$(color)"}},{{"text":" est tombé, toute son équipe est éliminée !"}}]

# English
$tellraw @a[scores={{{ns}.lang=1}},tag=!detached] [{{"nbt":"Paralya","storage":"{ns}:main","interpret":true}},{{"text":" The "}},{{"text":"$(team) king","color":"$(color)"}},{{"text":" has fallen, their whole team is out!"}}]
""")

	# /start
	write_function(f"{path}/start", f"""
# French
tellraw @a[scores={{{ns}.lang=0}},tag=!detached] ["\\n",{{"nbt":"ParalyaPvPNewFR","storage":"{ns}:main","interpret":true}}]

# English
tellraw @a[scores={{{ns}.lang=1}},tag=!detached] ["\\n",{{"nbt":"ParalyaPvPNewEN","storage":"{ns}:main","interpret":true}}]
""")

