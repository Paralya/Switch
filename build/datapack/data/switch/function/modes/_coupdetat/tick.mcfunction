
#> switch:modes/_coupdetat/tick
#
# @within	switch:modes/_coupdetat/calls/tick
#

# Timers and xp bar
scoreboard players add #coupdetat_ticks switch.data 1
scoreboard players remove #remaining_time switch.data 1
scoreboard players operation #remaining_seconds switch.data = #remaining_time switch.data
scoreboard players operation #remaining_seconds switch.data /= #20 switch.data
function switch:modes/_coupdetat/xp_bar

# Detect death system
function switch:utils/on_death_run_function {function:"switch:utils/classic_death"}

# Every 10 seconds, a realistic explosion on the boss
scoreboard players operation #modulo_explosion switch.data = #coupdetat_ticks switch.data
scoreboard players operation #modulo_explosion switch.data %= #200 switch.data
execute if score #modulo_explosion switch.data matches 50 at @n[tag=switch.coupdetat.boss] run function realistic_explosion:explode

# Set the boss as owner of the wolf and set the angry target
data modify entity @n[tag=switch.coupdetat.stoupy] Owner set from entity @n[tag=switch.coupdetat.boss] UUID
data modify entity @n[tag=switch.coupdetat.stoupy] angry_at set from entity @p[tag=switch.coupdetat] UUID
loot replace entity @n[tag=switch.coupdetat.boss] weapon loot switch:i/solarium_sword

# Store boss health in the bossbar
execute store result bossbar switch:coupdetat value run data get entity @n[tag=switch.coupdetat.boss] Health

# Actionbar with remaining seconds
execute if score #remaining_seconds switch.data matches 1.. run function switch:modes/_coupdetat/translations/tick

## End game
# 1 = boss killed (success)
# 2 = player died (failure)
# 3 = time expired (failure)
execute if score #coupdetat_ticks switch.data matches ..50 run return 0
execute if score #detect_end switch.data matches 0 unless entity @n[tag=switch.coupdetat.boss] run scoreboard players set #detect_end switch.data 1
execute if score #detect_end switch.data matches 0 unless entity @p[tag=!detached,gamemode=!spectator] run scoreboard players set #detect_end switch.data 2
execute if score #detect_end switch.data matches 0 if score #remaining_time switch.data matches ..0 run scoreboard players set #detect_end switch.data 3
execute if score #detect_end switch.data matches 1.. run function switch:modes/_coupdetat/process_end

