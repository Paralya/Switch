
#> switch:modes/race/classement/main
#
# @within	switch:modes/race/second
#

# Définition du classement selon le nombre de checkpoints passés
scoreboard players set @a[tag=!detached,tag=!switch.watcher] switch.temp.classement 1
execute as @a[tag=!detached,tag=!switch.watcher,scores={switch.temp.checkpoint=0..}] run function switch:modes/race/classement/push_down_lower

# Amélioration du classement selon leur distance du prochain checkpoint si des joueurs ont le même nombre de checkpoints
execute as @a[tag=!detached,tag=!switch.watcher] run function switch:modes/race/classement/find_anyone_in_same_cp
execute as @a[tag=!detached,tag=!switch.watcher] run function switch:modes/race/classement/try

# Attribution des places (rejoindre sa propre équipe renverrait quand même des paquets à tout le monde)
team join switch.temp.1 @a[tag=!switch.watcher,scores={switch.temp.classement=1},team=!switch.temp.1]
team join switch.temp.2 @a[tag=!switch.watcher,scores={switch.temp.classement=2},team=!switch.temp.2]
team join switch.temp.3 @a[tag=!switch.watcher,scores={switch.temp.classement=3},team=!switch.temp.3]
team join switch.temp.4 @a[tag=!switch.watcher,scores={switch.temp.classement=4},team=!switch.temp.4]
team join switch.temp.5 @a[tag=!switch.watcher,scores={switch.temp.classement=5},team=!switch.temp.5]
team join switch.temp.6 @a[tag=!switch.watcher,scores={switch.temp.classement=6},team=!switch.temp.6]
team join switch.temp.7 @a[tag=!switch.watcher,scores={switch.temp.classement=7},team=!switch.temp.7]
team join switch.temp.8 @a[tag=!switch.watcher,scores={switch.temp.classement=8},team=!switch.temp.8]
team join switch.temp.9 @a[tag=!switch.watcher,scores={switch.temp.classement=9},team=!switch.temp.9]
team join switch.temp.10 @a[tag=!switch.watcher,scores={switch.temp.classement=10},team=!switch.temp.10]
team join switch.temp.11 @a[tag=!switch.watcher,scores={switch.temp.classement=11},team=!switch.temp.11]
team join switch.temp.12 @a[tag=!switch.watcher,scores={switch.temp.classement=12},team=!switch.temp.12]
team join switch.temp.13 @a[tag=!switch.watcher,scores={switch.temp.classement=13},team=!switch.temp.13]
team join switch.temp.14 @a[tag=!switch.watcher,scores={switch.temp.classement=14},team=!switch.temp.14]
team join switch.temp.15 @a[tag=!switch.watcher,scores={switch.temp.classement=15},team=!switch.temp.15]
team join switch.temp.16 @a[tag=!switch.watcher,scores={switch.temp.classement=16},team=!switch.temp.16]
team join switch.temp.17 @a[tag=!switch.watcher,scores={switch.temp.classement=17},team=!switch.temp.17]
team join switch.temp.18 @a[tag=!switch.watcher,scores={switch.temp.classement=18},team=!switch.temp.18]
team join switch.temp.19 @a[tag=!switch.watcher,scores={switch.temp.classement=19},team=!switch.temp.19]
team join switch.temp.20 @a[tag=!switch.watcher,scores={switch.temp.classement=20},team=!switch.temp.20]
team join switch.temp.21 @a[tag=!switch.watcher,scores={switch.temp.classement=21},team=!switch.temp.21]
team join switch.temp.22 @a[tag=!switch.watcher,scores={switch.temp.classement=22},team=!switch.temp.22]
team join switch.temp.23 @a[tag=!switch.watcher,scores={switch.temp.classement=23},team=!switch.temp.23]
team join switch.temp.24 @a[tag=!switch.watcher,scores={switch.temp.classement=24},team=!switch.temp.24]
team join switch.temp.25 @a[tag=!switch.watcher,scores={switch.temp.classement=25},team=!switch.temp.25]
team join switch.temp.25+ @a[tag=!switch.watcher,scores={switch.temp.classement=26..},team=!switch.temp.25+]
execute as @a[tag=!detached,tag=!switch.watcher] run scoreboard players operation @s switch.temp.pv_classement = @s switch.temp.classement

# Repositionnement des joueurs selon leur place dans le scoreboard sidebar
scoreboard players set #max switch.temp.classement 0
scoreboard players operation #max switch.temp.classement > @a[tag=!detached,tag=!switch.watcher] switch.temp.classement
scoreboard players operation @a[tag=!detached,tag=!switch.watcher] switch.temp.classement -= #max switch.temp.classement
scoreboard players operation @a[tag=!detached,tag=!switch.watcher] switch.temp.classement *= #-1 switch.data

# Application des changements à droite
execute as @a[tag=!detached,tag=!switch.watcher] run scoreboard players operation @s switch.temp.sidebar = @s switch.temp.classement

