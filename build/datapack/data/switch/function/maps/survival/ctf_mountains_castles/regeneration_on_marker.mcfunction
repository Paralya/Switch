
#> switch:maps/survival/ctf_mountains_castles/regeneration_on_marker
#
# @within	switch:maps/survival/ctf_mountains_castles/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_ctf_mountains_castles_y switch.data

execute if score #rg_ctf_mountains_castles_mod switch.data matches 0 at @s in switch:game run particle cloud -11996 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 0 at @s run clone from minecraft:overworld -12000 ~ -6000 -11992 ~ -5842 to switch:game -12000 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 1 at @s in switch:game run particle cloud -11987 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 1 at @s run clone from minecraft:overworld -11991 ~ -6000 -11982 ~ -5842 to switch:game -11991 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 2 at @s in switch:game run particle cloud -11977 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 2 at @s run clone from minecraft:overworld -11981 ~ -6000 -11973 ~ -5842 to switch:game -11981 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 3 at @s in switch:game run particle cloud -11968 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 3 at @s run clone from minecraft:overworld -11972 ~ -6000 -11964 ~ -5842 to switch:game -11972 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 4 at @s in switch:game run particle cloud -11959 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 4 at @s run clone from minecraft:overworld -11963 ~ -6000 -11954 ~ -5842 to switch:game -11963 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 5 at @s in switch:game run particle cloud -11949 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 5 at @s run clone from minecraft:overworld -11953 ~ -6000 -11945 ~ -5842 to switch:game -11953 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 6 at @s in switch:game run particle cloud -11940 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 6 at @s run clone from minecraft:overworld -11944 ~ -6000 -11936 ~ -5842 to switch:game -11944 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 7 at @s in switch:game run particle cloud -11931 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 7 at @s run clone from minecraft:overworld -11935 ~ -6000 -11926 ~ -5842 to switch:game -11935 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 8 at @s in switch:game run particle cloud -11921 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 8 at @s run clone from minecraft:overworld -11925 ~ -6000 -11917 ~ -5842 to switch:game -11925 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 9 at @s in switch:game run particle cloud -11912 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 9 at @s run clone from minecraft:overworld -11916 ~ -6000 -11908 ~ -5842 to switch:game -11916 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 10 at @s in switch:game run particle cloud -11903 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 10 at @s run clone from minecraft:overworld -11907 ~ -6000 -11898 ~ -5842 to switch:game -11907 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 11 at @s in switch:game run particle cloud -11893 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 11 at @s run clone from minecraft:overworld -11897 ~ -6000 -11889 ~ -5842 to switch:game -11897 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 12 at @s in switch:game run particle cloud -11884 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 12 at @s run clone from minecraft:overworld -11888 ~ -6000 -11880 ~ -5842 to switch:game -11888 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 13 at @s in switch:game run particle cloud -11875 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 13 at @s run clone from minecraft:overworld -11879 ~ -6000 -11870 ~ -5842 to switch:game -11879 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 14 at @s in switch:game run particle cloud -11865 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 14 at @s run clone from minecraft:overworld -11869 ~ -6000 -11861 ~ -5842 to switch:game -11869 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 15 at @s in switch:game run particle cloud -11856 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 15 at @s run clone from minecraft:overworld -11860 ~ -6000 -11852 ~ -5842 to switch:game -11860 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 16 at @s in switch:game run particle cloud -11847 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 16 at @s run clone from minecraft:overworld -11851 ~ -6000 -11842 ~ -5842 to switch:game -11851 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 17 at @s in switch:game run particle cloud -11837 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 17 at @s run clone from minecraft:overworld -11841 ~ -6000 -11833 ~ -5842 to switch:game -11841 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 18 at @s in switch:game run particle cloud -11828 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 18 at @s run clone from minecraft:overworld -11832 ~ -6000 -11824 ~ -5842 to switch:game -11832 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 19 at @s in switch:game run particle cloud -11819 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 19 at @s run clone from minecraft:overworld -11823 ~ -6000 -11814 ~ -5842 to switch:game -11823 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 20 at @s in switch:game run particle cloud -11809 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 20 at @s run clone from minecraft:overworld -11813 ~ -6000 -11805 ~ -5842 to switch:game -11813 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 21 at @s in switch:game run particle cloud -11800 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 21 at @s run clone from minecraft:overworld -11804 ~ -6000 -11796 ~ -5842 to switch:game -11804 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 22 at @s in switch:game run particle cloud -11791 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 22 at @s run clone from minecraft:overworld -11795 ~ -6000 -11786 ~ -5842 to switch:game -11795 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 23 at @s in switch:game run particle cloud -11781 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 23 at @s run clone from minecraft:overworld -11785 ~ -6000 -11777 ~ -5842 to switch:game -11785 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 24 at @s in switch:game run particle cloud -11772 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 24 at @s run clone from minecraft:overworld -11776 ~ -6000 -11768 ~ -5842 to switch:game -11776 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 25 at @s in switch:game run particle cloud -11763 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 25 at @s run clone from minecraft:overworld -11767 ~ -6000 -11758 ~ -5842 to switch:game -11767 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 26 at @s in switch:game run particle cloud -11753 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 26 at @s run clone from minecraft:overworld -11757 ~ -6000 -11749 ~ -5842 to switch:game -11757 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 27 at @s in switch:game run particle cloud -11744 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 27 at @s run clone from minecraft:overworld -11748 ~ -6000 -11740 ~ -5842 to switch:game -11748 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 28 at @s in switch:game run particle cloud -11735 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 28 at @s run clone from minecraft:overworld -11739 ~ -6000 -11730 ~ -5842 to switch:game -11739 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 29 at @s in switch:game run particle cloud -11725 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 29 at @s run clone from minecraft:overworld -11729 ~ -6000 -11721 ~ -5842 to switch:game -11729 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 30 at @s in switch:game run particle cloud -11716 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 30 at @s run clone from minecraft:overworld -11720 ~ -6000 -11712 ~ -5842 to switch:game -11720 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 31 at @s in switch:game run particle cloud -11707 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 31 at @s run clone from minecraft:overworld -11711 ~ -6000 -11702 ~ -5842 to switch:game -11711 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 32 at @s in switch:game run particle cloud -11697 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 32 at @s run clone from minecraft:overworld -11701 ~ -6000 -11693 ~ -5842 to switch:game -11701 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 33 at @s in switch:game run particle cloud -11688 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 33 at @s run clone from minecraft:overworld -11692 ~ -6000 -11684 ~ -5842 to switch:game -11692 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 34 at @s in switch:game run particle cloud -11679 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 34 at @s run clone from minecraft:overworld -11683 ~ -6000 -11674 ~ -5842 to switch:game -11683 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 35 at @s in switch:game run particle cloud -11669 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 35 at @s run clone from minecraft:overworld -11673 ~ -6000 -11665 ~ -5842 to switch:game -11673 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 36 at @s in switch:game run particle cloud -11660 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 36 at @s run clone from minecraft:overworld -11664 ~ -6000 -11656 ~ -5842 to switch:game -11664 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 37 at @s in switch:game run particle cloud -11651 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 37 at @s run clone from minecraft:overworld -11655 ~ -6000 -11646 ~ -5842 to switch:game -11655 ~0 -6000 strict replace force

execute if score #rg_ctf_mountains_castles_mod switch.data matches 38 at @s in switch:game run particle cloud -11641 ~0.5 -5921 4 0 39 0 250 force
execute if score #rg_ctf_mountains_castles_mod switch.data matches 38 at @s run clone from minecraft:overworld -11645 ~ -6000 -11636 ~ -5842 to switch:game -11645 ~0 -6000 strict replace force

scoreboard players add #rg_ctf_mountains_castles_mod switch.data 1
execute if score #rg_ctf_mountains_castles_mod switch.data matches 39 in switch:game run kill @e[type=item,x=-11818,y=100,z=-5921,distance=..1000]
execute if score #rg_ctf_mountains_castles_mod switch.data matches 39 run scoreboard players add #rg_ctf_mountains_castles_y switch.data 1
execute if score #rg_ctf_mountains_castles_mod switch.data matches 39 run scoreboard players set #rg_ctf_mountains_castles_mod switch.data 0

kill @s

