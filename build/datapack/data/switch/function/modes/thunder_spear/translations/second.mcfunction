
#> switch:modes/thunder_spear/translations/second
#
# @within	switch:modes/thunder_spear/second
#

# French
execute if score #thunder_spear_seconds switch.data matches 0 run tellraw @a[scores={switch.lang=0},tag=!detached] ["",{"nbt":"ParalyaAstuceFR","storage":"switch:main","interpret":true},{"text":" Le grappin est dans le deuxième slot de votre hotbar !"}]

# English
execute if score #thunder_spear_seconds switch.data matches 0 run tellraw @a[scores={switch.lang=1},tag=!detached] ["",{"nbt":"ParalyaAstuceEN","storage":"switch:main","interpret":true},{"text":" The grappling hook is in the second slot of your hotbar!"}]

