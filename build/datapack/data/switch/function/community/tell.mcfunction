
#> switch:community/tell
#
# @executed	as @a[scores={switch.lang=0..}] & at @s
#
# @within	switch:community/announce
#			switch:community/receive_all
#

execute store result score #count switch.community run data get storage switch:community told
data modify storage switch:community what set from storage switch:community told[0]
execute store result storage switch:community count int 1 run scoreboard players get #count switch.community
execute if score #count switch.community matches 2.. run function switch:community/tell_count with storage switch:community

execute if score #add switch.money matches 1.. run tellraw @s[scores={switch.lang=0}] [{"text":"★ ","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 401"},"hover_event":{"action":"show_text","value":[{"text":"La communauté :\n★ ","color":"#FFE60A"},{"nbt":"told[].fr","storage":"switch:community","interpret":true,"separator":"\n★ "}]}},{"nbt":"start.fr","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"what.fr","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"text":" ! ","color":"#FFE60A"},{"text":"+","color":"#00E5FF"},{"score":{"name":"#add","objective":"switch.money"},"color":"#00E5FF"},{"nbt":"SapphireFR","storage":"switch:main","interpret":true},{"text":" (total ","color":"#AEBBD0"},{"score":{"name":"@s","objective":"switch.money"},"color":"#AEBBD0"},{"nbt":"SapphireFR","storage":"switch:main","interpret":true},{"text":")","color":"#AEBBD0"}]
execute if score #add switch.money matches 0 run tellraw @s[scores={switch.lang=0}] [{"text":"★ ","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 401"},"hover_event":{"action":"show_text","value":[{"text":"La communauté :\n★ ","color":"#FFE60A"},{"nbt":"told[].fr","storage":"switch:community","interpret":true,"separator":"\n★ "}]}},{"nbt":"start.fr","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"what.fr","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"text":" ! ","color":"#FFE60A"},{"text":"(réservé aux joueurs déjà inscrits)","color":"#AEBBD0"}]
execute if score #add switch.money matches 1.. run tellraw @s[scores={switch.lang=1}] [{"text":"★ ","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 401"},"hover_event":{"action":"show_text","value":[{"text":"The community:\n★ ","color":"#FFE60A"},{"nbt":"told[].en","storage":"switch:community","interpret":true,"separator":"\n★ "}]}},{"nbt":"start.en","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"what.en","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"text":"! ","color":"#FFE60A"},{"text":"+","color":"#00E5FF"},{"score":{"name":"#add","objective":"switch.money"},"color":"#00E5FF"},{"nbt":"SapphireEN","storage":"switch:main","interpret":true},{"text":" (total ","color":"#AEBBD0"},{"score":{"name":"@s","objective":"switch.money"},"color":"#AEBBD0"},{"nbt":"SapphireEN","storage":"switch:main","interpret":true},{"text":")","color":"#AEBBD0"}]
execute if score #add switch.money matches 0 run tellraw @s[scores={switch.lang=1}] [{"text":"★ ","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 401"},"hover_event":{"action":"show_text","value":[{"text":"The community:\n★ ","color":"#FFE60A"},{"nbt":"told[].en","storage":"switch:community","interpret":true,"separator":"\n★ "}]}},{"nbt":"start.en","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"what.en","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"text":"! ","color":"#FFE60A"},{"text":"(for the players already registered)","color":"#AEBBD0"}]

