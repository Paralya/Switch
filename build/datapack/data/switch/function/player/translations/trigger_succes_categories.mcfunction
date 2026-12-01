
#> switch:player/translations/trigger_succes_categories
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/succes/entry
#

# French
tellraw @s[scores={switch.lang=0}] [{"text":"Autres :","color":"#AEBBD0"},{"text":" [Mini-jeux]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 101"},"hover_event":{"action":"show_text","value":"Voir la catégorie"}},{"text":" [Lobby]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 201"},"hover_event":{"action":"show_text","value":"Voir la catégorie"}},{"text":" [Général]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 301"},"hover_event":{"action":"show_text","value":"Voir la catégorie"}},{"text":" [Communauté]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 401"},"hover_event":{"action":"show_text","value":"Voir la catégorie"}}]

# English
tellraw @s[scores={switch.lang=1}] [{"text":"Others:","color":"#AEBBD0"},{"text":" [Minigames]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 101"},"hover_event":{"action":"show_text","value":"Open the category"}},{"text":" [Lobby]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 201"},"hover_event":{"action":"show_text","value":"Open the category"}},{"text":" [General]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 301"},"hover_event":{"action":"show_text","value":"Open the category"}},{"text":" [Community]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 401"},"hover_event":{"action":"show_text","value":"Open the category"}}]

