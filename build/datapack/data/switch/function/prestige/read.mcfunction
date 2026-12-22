
#> switch:prestige/read
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/menu
#			switch:prestige/ask
#			switch:prestige/shop_line
#

scoreboard players add @s switch.prestige 0
scoreboard players operation #rank switch.data = @s switch.prestige
execute store result storage switch:prestige shown.rank int 1 run scoreboard players get #rank switch.data
execute store result storage switch:prestige shown.next_rank int 1 run scoreboard players add #rank switch.data 1

scoreboard players operation #bonus switch.data = @s switch.prestige
scoreboard players operation #bonus switch.data *= #20 switch.data
scoreboard players operation #next_bonus switch.data = #bonus switch.data
scoreboard players add #next_bonus switch.data 20

scoreboard players set #missing switch.data 5000
scoreboard players operation #missing switch.data -= @s switch.prestige.spent
scoreboard players operation #filled switch.data = @s switch.prestige.spent
scoreboard players operation #filled switch.data *= #20 switch.data
scoreboard players operation #filled switch.data /= #5000 switch.data
scoreboard players operation #filled switch.data > #0 switch.data
scoreboard players operation #filled switch.data < #20 switch.data
execute store result storage switch:prestige shown.filled int 1 run scoreboard players get #filled switch.data
function switch:prestige/read_macro with storage switch:prestige shown

