
#> switch:suggestions/sign
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/changed
#

data modify storage switch:suggestions temp.pages set from storage switch:suggestions temp.book."minecraft:written_book_content".pages
data modify storage switch:suggestions temp.title set from storage switch:suggestions temp.book."minecraft:written_book_content".title.raw
data modify storage switch:suggestions temp.author set from storage switch:suggestions temp.book."minecraft:written_book_content".author
function switch:suggestions/save_draft with storage switch:suggestions temp
function switch:suggestions/count_waiting with storage switch:suggestions temp

scoreboard players set #sent switch.data 0
execute if score #written switch.data matches 1 unless data storage switch:suggestions temp.pages[10] unless score #waiting switch.data matches 5.. run function switch:suggestions/send with storage switch:suggestions temp
execute if score #sent switch.data matches 0 run function switch:suggestions/refuse

tag @s add switch.lobby_setup
function switch:suggestions/give
tag @s remove switch.lobby_setup

