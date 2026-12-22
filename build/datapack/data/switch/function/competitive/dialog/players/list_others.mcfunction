
#> switch:competitive/dialog/players/list_others
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/choose_victim/main {color:"yellow",base:600000}
#			switch:competitive/dialog/choose_receiver/main {color:"yellow",base:500000}
#
# @args		color (string)
#			base (int)
#

# For @s: a button per member of the other groups
scoreboard players operation #excluded switch.competitive = @s switch.competitive.group
$function switch:competitive/dialog/players/list {color:"$(color)",base:$(base)}

