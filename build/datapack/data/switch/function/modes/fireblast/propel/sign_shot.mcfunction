
#> switch:modes/fireblast/propel/sign_shot
#
# @executed	as @a[tag=!detached,gamemode=!spectator,scores={switch.right_click=1..},nbt={SelectedItem:{components:{}}}] & at @s
#
# @within	switch:modes/fireblast/fireball/right_click
#

scoreboard players operation #player_id switch.id = @s switch.id
execute as @e[type=fireball,tag=switch.new] on passengers run scoreboard players operation @s switch.id = #player_id switch.id

