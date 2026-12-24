
#> switch:competitive/squads/winners/main
#
# @within	switch:modes/_common/process_end/stage
#

execute as @a[tag=!detached,tag=switch.end_winner] run function switch:competitive/squads/winners/bring_mates

data modify storage switch:competitive temp.winners_fr set value []
data modify storage switch:competitive temp.winners_en set value []
tag @a[tag=!detached,tag=switch.end_winner] add switch.competitive.uncounted
execute as @a[tag=switch.competitive.uncounted] run function switch:competitive/squads/winners/name_group
execute store result score #winning switch.competitive if data storage switch:competitive temp.winners_fr[]

execute if score #winning switch.competitive matches 0 run tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Temps écoulé, aucun groupe ne gagne"]
execute if score #winning switch.competitive matches 0 run tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Time is up, no group wins"]
execute if score #winning switch.competitive matches 1 run tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Le groupe ", {"nbt": "temp.winners_fr[]", "storage": "switch:competitive", "interpret": true, "separator": ", "}, " gagne la partie : ", {"selector": "@a[tag=!detached,tag=switch.end_winner]", "color": "#FFE60A"}]
execute if score #winning switch.competitive matches 1 run tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "The ", {"nbt": "temp.winners_en[]", "storage": "switch:competitive", "interpret": true, "separator": ", "}, " group wins the game: ", {"selector": "@a[tag=!detached,tag=switch.end_winner]", "color": "#FFE60A"}]
execute if score #winning switch.competitive matches 2.. run tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Égalité entre les groupes ", {"nbt": "temp.winners_fr[]", "storage": "switch:competitive", "interpret": true, "separator": ", "}]
execute if score #winning switch.competitive matches 2.. run tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Tie between the groups ", {"nbt": "temp.winners_en[]", "storage": "switch:competitive", "interpret": true, "separator": ", "}]
execute if score #winning switch.competitive matches 1 run title @a[tag=!detached] times 10 60 20
execute if score #winning switch.competitive matches 1 run title @a[tag=!detached,scores={switch.lang=0}] subtitle {"text": "gagne la partie"}
execute if score #winning switch.competitive matches 1 run title @a[tag=!detached,scores={switch.lang=0}] title {"nbt": "temp.winners_fr[]", "storage": "switch:competitive", "interpret": true, "separator": ", "}
execute if score #winning switch.competitive matches 1 run title @a[tag=!detached,scores={switch.lang=1}] subtitle {"text": "wins the game"}
execute if score #winning switch.competitive matches 1 run title @a[tag=!detached,scores={switch.lang=1}] title {"nbt": "temp.winners_en[]", "storage": "switch:competitive", "interpret": true, "separator": ", "}

