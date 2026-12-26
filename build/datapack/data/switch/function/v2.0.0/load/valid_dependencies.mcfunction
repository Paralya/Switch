
#> switch:v2.0.0/load/valid_dependencies
#
# @within	switch:v2.0.0/load/secondary
#			switch:v2.0.0/load/valid_dependencies 1t replace [ scheduled ]
#

# Waiting for a player to get the game version, but stop function if no player found
execute unless entity @p run return run schedule function switch:v2.0.0/load/valid_dependencies 1t replace
execute store result score #game_version switch.data run data get entity @p DataVersion

# Check if the game version is supported
scoreboard players set #mcload_error switch.data 0
execute unless score #game_version switch.data matches 5136.. run scoreboard players set #mcload_error switch.data 1

# Decode errors
execute if score #mcload_error switch.data matches 1 run tellraw @a {"text":"Switch Error: This version is made for Minecraft 26.4+.","color":"#FF3347"}
execute if score #dependency_error switch.data matches 1 run tellraw @a {"text":"Switch Error: Libraries are missing\nplease download the right Switch datapack\nor download each of these libraries one by one:","color":"#FF3347"}
execute if score #dependency_error switch.data matches 1 unless score #smithed.custom_block.major load.status matches 0.. run tellraw @a {"text":"- [Smithed Custom Block (v0.13.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://wiki.smithed.dev/libraries/custom-block/"}}
execute if score #dependency_error switch.data matches 1 if score #smithed.custom_block.major load.status matches 0 unless score #smithed.custom_block.minor load.status matches 13.. run tellraw @a {"text":"- [Smithed Custom Block (v0.13.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://wiki.smithed.dev/libraries/custom-block/"}}
execute if score #dependency_error switch.data matches 1 unless score #realistic_explosion.major load.status matches 1.. run tellraw @a {"text":"- [RealisticExplosion (v1.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/RealisticExplosion"}}
execute if score #dependency_error switch.data matches 1 if score #realistic_explosion.major load.status matches 1 unless score #realistic_explosion.minor load.status matches 3.. run tellraw @a {"text":"- [RealisticExplosion (v1.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/RealisticExplosion"}}
execute if score #dependency_error switch.data matches 1 unless score #common_signals.major load.status matches 0.. run tellraw @a {"text":"- [Common Signals (v0.2.3+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/CommonSignals"}}
execute if score #dependency_error switch.data matches 1 if score #common_signals.major load.status matches 0 unless score #common_signals.minor load.status matches 2.. run tellraw @a {"text":"- [Common Signals (v0.2.3+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/CommonSignals"}}
execute if score #dependency_error switch.data matches 1 if score #common_signals.major load.status matches 0 if score #common_signals.minor load.status matches 2 unless score #common_signals.patch load.status matches 3.. run tellraw @a {"text":"- [Common Signals (v0.2.3+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/CommonSignals"}}
execute if score #dependency_error switch.data matches 1 unless score #cinemalya.major load.status matches 1.. run tellraw @a {"text":"- [Cinemalya (v1.2.4+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/Cinemalya"}}
execute if score #dependency_error switch.data matches 1 if score #cinemalya.major load.status matches 1 unless score #cinemalya.minor load.status matches 2.. run tellraw @a {"text":"- [Cinemalya (v1.2.4+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/Cinemalya"}}
execute if score #dependency_error switch.data matches 1 if score #cinemalya.major load.status matches 1 if score #cinemalya.minor load.status matches 2 unless score #cinemalya.patch load.status matches 4.. run tellraw @a {"text":"- [Cinemalya (v1.2.4+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/Cinemalya"}}
execute if score #dependency_error switch.data matches 1 unless score $bs.interaction.major load.status matches 4.. run tellraw @a {"text":"- [Bookshelf Interaction (v4.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/mcbookshelf/bookshelf/releases"}}
execute if score #dependency_error switch.data matches 1 if score $bs.interaction.major load.status matches 4 unless score $bs.interaction.minor load.status matches 3.. run tellraw @a {"text":"- [Bookshelf Interaction (v4.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/mcbookshelf/bookshelf/releases"}}
execute if score #dependency_error switch.data matches 1 unless score $bs.random.major load.status matches 4.. run tellraw @a {"text":"- [Bookshelf Random (v4.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/mcbookshelf/bookshelf/releases"}}
execute if score #dependency_error switch.data matches 1 if score $bs.random.major load.status matches 4 unless score $bs.random.minor load.status matches 3.. run tellraw @a {"text":"- [Bookshelf Random (v4.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/mcbookshelf/bookshelf/releases"}}
execute if score #dependency_error switch.data matches 1 unless score $bs.raycast.major load.status matches 4.. run tellraw @a {"text":"- [Bookshelf Raycast (v4.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/mcbookshelf/bookshelf/releases"}}
execute if score #dependency_error switch.data matches 1 if score $bs.raycast.major load.status matches 4 unless score $bs.raycast.minor load.status matches 3.. run tellraw @a {"text":"- [Bookshelf Raycast (v4.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/mcbookshelf/bookshelf/releases"}}
execute if score #dependency_error switch.data matches 1 unless score $bs.string.major load.status matches 4.. run tellraw @a {"text":"- [Bookshelf String (v4.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/mcbookshelf/bookshelf/releases"}}
execute if score #dependency_error switch.data matches 1 if score $bs.string.major load.status matches 4 unless score $bs.string.minor load.status matches 3.. run tellraw @a {"text":"- [Bookshelf String (v4.3.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/mcbookshelf/bookshelf/releases"}}
execute if score #dependency_error switch.data matches 1 unless score #sheepwars.major load.status matches 2.. run tellraw @a {"text":"- [SheepWars (v2.5.3+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/SheepWars"}}
execute if score #dependency_error switch.data matches 1 if score #sheepwars.major load.status matches 2 unless score #sheepwars.minor load.status matches 5.. run tellraw @a {"text":"- [SheepWars (v2.5.3+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/SheepWars"}}
execute if score #dependency_error switch.data matches 1 if score #sheepwars.major load.status matches 2 if score #sheepwars.minor load.status matches 5 unless score #sheepwars.patch load.status matches 3.. run tellraw @a {"text":"- [SheepWars (v2.5.3+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/SheepWars"}}
execute if score #dependency_error switch.data matches 1 unless score #golf_ball.major load.status matches 1.. run tellraw @a {"text":"- [GolfBall (v1.7.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/GolfBall"}}
execute if score #dependency_error switch.data matches 1 if score #golf_ball.major load.status matches 1 unless score #golf_ball.minor load.status matches 7.. run tellraw @a {"text":"- [GolfBall (v1.7.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/GolfBall"}}
execute if score #dependency_error switch.data matches 1 unless score #shopping_kart.major load.status matches 1.. run tellraw @a {"text":"- [ShoppingKart (v1.6.2+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/ShoppingKart"}}
execute if score #dependency_error switch.data matches 1 if score #shopping_kart.major load.status matches 1 unless score #shopping_kart.minor load.status matches 6.. run tellraw @a {"text":"- [ShoppingKart (v1.6.2+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/ShoppingKart"}}
execute if score #dependency_error switch.data matches 1 if score #shopping_kart.major load.status matches 1 if score #shopping_kart.minor load.status matches 6 unless score #shopping_kart.patch load.status matches 2.. run tellraw @a {"text":"- [ShoppingKart (v1.6.2+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/ShoppingKart"}}
execute if score #dependency_error switch.data matches 1 unless score #mgs.major load.status matches 5.. run tellraw @a {"text":"- [MC Guns System (v5.5.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/MC_Guns_System"}}
execute if score #dependency_error switch.data matches 1 if score #mgs.major load.status matches 5 unless score #mgs.minor load.status matches 5.. run tellraw @a {"text":"- [MC Guns System (v5.5.0+)]","color":"#FFA600","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/MC_Guns_System"}}

# Load Switch
execute if score #game_version switch.data matches 1.. if score #mcload_error switch.data matches 0 if score #dependency_error switch.data matches 0 run function switch:v2.0.0/load/confirm_load

