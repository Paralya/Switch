
#> switch:suggestions/save_draft
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/changed with storage switch:suggestions temp
#			switch:suggestions/sign with storage switch:suggestions temp
#
# @args		id (unknown)
#

$data remove storage switch:suggestions drafts[{id:$(id)}]
scoreboard players set #written switch.data 0
execute if data storage switch:suggestions temp.pages[0] run scoreboard players set #written switch.data 1

data modify storage switch:suggestions temp.compared set value [{raw:"Succès, bug,\najustement... ?\n\n\nMini-jeu : XXXX\n\n\nMon idée :\n"}]
execute store success score #differs switch.data run data modify storage switch:suggestions temp.compared set from storage switch:suggestions temp.pages
execute if score #differs switch.data matches 0 run scoreboard players set #written switch.data 0

data modify storage switch:suggestions temp.compared set value [{raw:"Achievement, bug,\ntweak... ?\n\n\nMinigame: XXXX\n\n\nMy idea:\n"}]
execute store success score #differs switch.data run data modify storage switch:suggestions temp.compared set from storage switch:suggestions temp.pages
execute if score #differs switch.data matches 0 run scoreboard players set #written switch.data 0
execute if score #written switch.data matches 0 run return 0

data modify storage switch:suggestions drafts append value {}
data modify storage switch:suggestions drafts[-1].id set from storage switch:suggestions temp.id
data modify storage switch:suggestions drafts[-1].pages set from storage switch:suggestions temp.pages

