
#> switch:utils/reset_attributes
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/de_a_coudre/joined
#			switch:modes/mlg_a_coudre/joined
#			switch:modes/simultaneous_jump/joined
#			switch:modes/traitors_game/give_items
#			switch:utils/reset_players [ as @a[tag=!detached] ]
#			switch:player/joined
#			switch:player/trigger/detach/basic_stuff
#			switch:welcome/arrive
#

attribute @s armor base reset
attribute @s armor_toughness base reset
attribute @s attack_damage base reset
attribute @s attack_knockback base reset
attribute @s attack_speed base reset
attribute @s knockback_resistance base reset
attribute @s luck base reset
attribute @s max_absorption base reset
attribute @s max_health base reset
attribute @s movement_speed base reset
attribute @s scale base reset
attribute @s step_height base reset
attribute @s jump_strength base reset
attribute @s gravity base reset
attribute @s safe_fall_distance base reset
attribute @s fall_damage_multiplier base reset
attribute @s burning_time base reset
attribute @s explosion_knockback_resistance base reset
attribute @s movement_efficiency base reset
attribute @s oxygen_bonus base reset
attribute @s water_movement_efficiency base reset

attribute @s block_interaction_range base reset
attribute @s entity_interaction_range base reset
attribute @s block_break_speed base reset
attribute @s mining_efficiency base reset
attribute @s sneaking_speed base reset
attribute @s submerged_mining_speed base reset
attribute @s sweeping_damage_ratio base reset

# 1.21.6
attribute @s camera_distance base reset
attribute @s waypoint_receive_range base reset
attribute @s waypoint_transmit_range base reset
waypoint modify @s color reset

# 26.2
attribute @s air_drag_modifier base reset
attribute @s below_name_distance base reset
attribute @s bounciness base reset
attribute @s friction_modifier base reset
attribute @s name_tag_distance base reset

