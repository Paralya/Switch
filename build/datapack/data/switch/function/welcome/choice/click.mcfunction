
#> switch:welcome/choice/click
#
# @executed	as the player & at current position
#
# @within	advancement switch:welcome/click
#

advancement revoke @s only switch:welcome/click
execute if score @s switch.welcome matches 56..999 if score @s switch.welcome.language matches 0 if score @s switch.welcome.side matches 10.. run function switch:welcome/choice/accept

