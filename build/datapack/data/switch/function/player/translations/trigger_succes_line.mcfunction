
#> switch:player/translations/trigger_succes_line
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/succes/print with storage switch:temp temp
#
# @args		id (unknown)
#			name (unknown)
#			color (unknown)
#			description (unknown)
#			total (unknown)
#			auteur (unknown)
#			pad (unknown)
#			desc_en (unknown)
#

# French
$execute if entity @a[tag=switch.succes_shown,advancements={switch:visible/$(id)=true}] run tellraw @s[scores={switch.lang=0}] [{"text":"","hover_event":{"action":"show_text","value":[{"text":"[$(name)]\n","color":"$(color)"},{"text":"$(description)\n","color":"#E4ECF7"},{"nbt":"temp.percent.int","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":",","color":"#12A4B8"},{"nbt":"temp.percent.digits","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":"% de réussite soit $(total) joueurs","color":"#00E5FF"},{"text":"\n\n[Proposé par $(auteur)]","color":"#AEBBD0"}]}},{"text":"✔","color":"#2EFF8B","bold":true,"font":"minecraft:uniform"},{"text":"","font":"switch:community"},{"text":" [$(name)] ","color":"$(color)"},{"text":"$(pad)","font":"switch:community"},{"text":"avec ","color":"#00E5FF"},{"nbt":"temp.percent.int","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":",","color":"#12A4B8"},{"nbt":"temp.percent.digits","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":"% de réussite","color":"#00E5FF"}]
$execute unless entity @a[tag=switch.succes_shown,advancements={switch:visible/$(id)=true}] run tellraw @s[scores={switch.lang=0}] [{"text":"","hover_event":{"action":"show_text","value":[{"text":"[$(name)]\n","color":"$(color)"},{"text":"$(description)\n","color":"#E4ECF7"},{"nbt":"temp.percent.int","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":",","color":"#12A4B8"},{"nbt":"temp.percent.digits","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":"% de réussite soit $(total) joueurs","color":"#00E5FF"},{"text":"\n\n[Proposé par $(auteur)]","color":"#AEBBD0"}]}},{"text":"✘","color":"#FF3347","bold":true,"font":"minecraft:uniform"},{"text":"","font":"switch:community"},{"text":" [$(name)] ","color":"$(color)"},{"text":"$(pad)","font":"switch:community"},{"text":"avec ","color":"#AEBBD0"},{"nbt":"temp.percent.int","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":",","color":"#12A4B8"},{"nbt":"temp.percent.digits","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":"% de réussite","color":"#AEBBD0"}]

# English
$execute if entity @a[tag=switch.succes_shown,advancements={switch:visible/$(id)=true}] run tellraw @s[scores={switch.lang=1}] [{"text":"","hover_event":{"action":"show_text","value":[{"text":"[$(name)]\n","color":"$(color)"},{"text":"$(desc_en)\n","color":"#E4ECF7"},{"nbt":"temp.percent.int","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":",","color":"#12A4B8"},{"nbt":"temp.percent.digits","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":"% success or $(total) players","color":"#00E5FF"},{"text":"\n\n[Suggested by $(auteur)]","color":"#AEBBD0"}]}},{"text":"✔","color":"#2EFF8B","bold":true,"font":"minecraft:uniform"},{"text":"","font":"switch:community"},{"text":" [$(name)] ","color":"$(color)"},{"text":"$(pad)","font":"switch:community"},{"text":"with ","color":"#00E5FF"},{"nbt":"temp.percent.int","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":",","color":"#12A4B8"},{"nbt":"temp.percent.digits","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":"% success","color":"#00E5FF"}]
$execute unless entity @a[tag=switch.succes_shown,advancements={switch:visible/$(id)=true}] run tellraw @s[scores={switch.lang=1}] [{"text":"","hover_event":{"action":"show_text","value":[{"text":"[$(name)]\n","color":"$(color)"},{"text":"$(desc_en)\n","color":"#E4ECF7"},{"nbt":"temp.percent.int","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":",","color":"#12A4B8"},{"nbt":"temp.percent.digits","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":"% success or $(total) players","color":"#00E5FF"},{"text":"\n\n[Suggested by $(auteur)]","color":"#AEBBD0"}]}},{"text":"✘","color":"#FF3347","bold":true,"font":"minecraft:uniform"},{"text":"","font":"switch:community"},{"text":" [$(name)] ","color":"$(color)"},{"text":"$(pad)","font":"switch:community"},{"text":"with ","color":"#AEBBD0"},{"nbt":"temp.percent.int","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":",","color":"#12A4B8"},{"nbt":"temp.percent.digits","storage":"switch:temp","plain":true,"color":"#12A4B8"},{"text":"% success","color":"#AEBBD0"}]

