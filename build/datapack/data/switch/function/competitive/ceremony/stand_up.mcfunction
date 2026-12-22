
#> switch:competitive/ceremony/stand_up
#
# @executed	at @s
#
# @within	switch:competitive/ceremony/main [ at @s ]
#

data modify entity @s pose set value "standing"

# The game lowers a mannequin that grows by 0.15 blocks when nothing solid is below it, as on the back row
tp @s ~ ~ ~

