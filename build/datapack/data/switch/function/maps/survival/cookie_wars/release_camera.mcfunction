
#> switch:maps/survival/cookie_wars/release_camera
#
# @within	switch:maps/survival/cookie_wars/intro_spread 195t [ scheduled ]
#

execute if score #rg_cookie_wars switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-7760,y=-64,z=-1776,dx=15,dy=384,dz=15] run forceload remove -7760 -1776

