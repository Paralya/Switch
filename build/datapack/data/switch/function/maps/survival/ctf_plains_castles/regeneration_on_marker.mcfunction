
#> switch:maps/survival/ctf_plains_castles/regeneration_on_marker
#
# @within	switch:maps/survival/ctf_plains_castles/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_ctf_plains_castles_y switch.data

execute if score #rg_ctf_plains_castles_mod switch.data matches 0 at @s in switch:game run particle cloud -11997 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 0 at @s run clone from minecraft:overworld -12000 ~ -4000 -11994 ~ -3773 to switch:game -12000 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 1 at @s in switch:game run particle cloud -11991 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 1 at @s run clone from minecraft:overworld -11993 ~ -4000 -11988 ~ -3773 to switch:game -11993 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 2 at @s in switch:game run particle cloud -11984 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 2 at @s run clone from minecraft:overworld -11987 ~ -4000 -11981 ~ -3773 to switch:game -11987 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 3 at @s in switch:game run particle cloud -11978 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 3 at @s run clone from minecraft:overworld -11980 ~ -4000 -11975 ~ -3773 to switch:game -11980 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 4 at @s in switch:game run particle cloud -11971 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 4 at @s run clone from minecraft:overworld -11974 ~ -4000 -11968 ~ -3773 to switch:game -11974 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 5 at @s in switch:game run particle cloud -11965 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 5 at @s run clone from minecraft:overworld -11967 ~ -4000 -11962 ~ -3773 to switch:game -11967 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 6 at @s in switch:game run particle cloud -11958 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 6 at @s run clone from minecraft:overworld -11961 ~ -4000 -11955 ~ -3773 to switch:game -11961 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 7 at @s in switch:game run particle cloud -11952 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 7 at @s run clone from minecraft:overworld -11954 ~ -4000 -11949 ~ -3773 to switch:game -11954 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 8 at @s in switch:game run particle cloud -11945 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 8 at @s run clone from minecraft:overworld -11948 ~ -4000 -11942 ~ -3773 to switch:game -11948 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 9 at @s in switch:game run particle cloud -11938 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 9 at @s run clone from minecraft:overworld -11941 ~ -4000 -11935 ~ -3773 to switch:game -11941 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 10 at @s in switch:game run particle cloud -11932 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 10 at @s run clone from minecraft:overworld -11934 ~ -4000 -11929 ~ -3773 to switch:game -11934 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 11 at @s in switch:game run particle cloud -11925 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 11 at @s run clone from minecraft:overworld -11928 ~ -4000 -11922 ~ -3773 to switch:game -11928 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 12 at @s in switch:game run particle cloud -11919 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 12 at @s run clone from minecraft:overworld -11921 ~ -4000 -11916 ~ -3773 to switch:game -11921 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 13 at @s in switch:game run particle cloud -11912 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 13 at @s run clone from minecraft:overworld -11915 ~ -4000 -11909 ~ -3773 to switch:game -11915 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 14 at @s in switch:game run particle cloud -11906 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 14 at @s run clone from minecraft:overworld -11908 ~ -4000 -11903 ~ -3773 to switch:game -11908 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 15 at @s in switch:game run particle cloud -11899 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 15 at @s run clone from minecraft:overworld -11902 ~ -4000 -11896 ~ -3773 to switch:game -11902 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 16 at @s in switch:game run particle cloud -11893 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 16 at @s run clone from minecraft:overworld -11895 ~ -4000 -11890 ~ -3773 to switch:game -11895 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 17 at @s in switch:game run particle cloud -11886 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 17 at @s run clone from minecraft:overworld -11889 ~ -4000 -11883 ~ -3773 to switch:game -11889 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 18 at @s in switch:game run particle cloud -11879 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 18 at @s run clone from minecraft:overworld -11882 ~ -4000 -11876 ~ -3773 to switch:game -11882 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 19 at @s in switch:game run particle cloud -11873 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 19 at @s run clone from minecraft:overworld -11875 ~ -4000 -11870 ~ -3773 to switch:game -11875 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 20 at @s in switch:game run particle cloud -11866 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 20 at @s run clone from minecraft:overworld -11869 ~ -4000 -11863 ~ -3773 to switch:game -11869 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 21 at @s in switch:game run particle cloud -11860 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 21 at @s run clone from minecraft:overworld -11862 ~ -4000 -11857 ~ -3773 to switch:game -11862 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 22 at @s in switch:game run particle cloud -11853 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 22 at @s run clone from minecraft:overworld -11856 ~ -4000 -11850 ~ -3773 to switch:game -11856 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 23 at @s in switch:game run particle cloud -11847 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 23 at @s run clone from minecraft:overworld -11849 ~ -4000 -11844 ~ -3773 to switch:game -11849 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 24 at @s in switch:game run particle cloud -11840 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 24 at @s run clone from minecraft:overworld -11843 ~ -4000 -11837 ~ -3773 to switch:game -11843 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 25 at @s in switch:game run particle cloud -11834 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 25 at @s run clone from minecraft:overworld -11836 ~ -4000 -11831 ~ -3773 to switch:game -11836 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 26 at @s in switch:game run particle cloud -11827 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 26 at @s run clone from minecraft:overworld -11830 ~ -4000 -11824 ~ -3773 to switch:game -11830 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 27 at @s in switch:game run particle cloud -11820 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 27 at @s run clone from minecraft:overworld -11823 ~ -4000 -11817 ~ -3773 to switch:game -11823 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 28 at @s in switch:game run particle cloud -11814 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 28 at @s run clone from minecraft:overworld -11816 ~ -4000 -11811 ~ -3773 to switch:game -11816 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 29 at @s in switch:game run particle cloud -11807 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 29 at @s run clone from minecraft:overworld -11810 ~ -4000 -11804 ~ -3773 to switch:game -11810 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 30 at @s in switch:game run particle cloud -11801 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 30 at @s run clone from minecraft:overworld -11803 ~ -4000 -11798 ~ -3773 to switch:game -11803 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 31 at @s in switch:game run particle cloud -11794 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 31 at @s run clone from minecraft:overworld -11797 ~ -4000 -11791 ~ -3773 to switch:game -11797 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 32 at @s in switch:game run particle cloud -11788 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 32 at @s run clone from minecraft:overworld -11790 ~ -4000 -11785 ~ -3773 to switch:game -11790 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 33 at @s in switch:game run particle cloud -11781 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 33 at @s run clone from minecraft:overworld -11784 ~ -4000 -11778 ~ -3773 to switch:game -11784 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 34 at @s in switch:game run particle cloud -11774 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 34 at @s run clone from minecraft:overworld -11777 ~ -4000 -11771 ~ -3773 to switch:game -11777 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 35 at @s in switch:game run particle cloud -11768 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 35 at @s run clone from minecraft:overworld -11770 ~ -4000 -11765 ~ -3773 to switch:game -11770 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 36 at @s in switch:game run particle cloud -11761 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 36 at @s run clone from minecraft:overworld -11764 ~ -4000 -11758 ~ -3773 to switch:game -11764 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 37 at @s in switch:game run particle cloud -11755 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 37 at @s run clone from minecraft:overworld -11757 ~ -4000 -11752 ~ -3773 to switch:game -11757 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 38 at @s in switch:game run particle cloud -11748 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 38 at @s run clone from minecraft:overworld -11751 ~ -4000 -11745 ~ -3773 to switch:game -11751 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 39 at @s in switch:game run particle cloud -11742 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 39 at @s run clone from minecraft:overworld -11744 ~ -4000 -11739 ~ -3773 to switch:game -11744 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 40 at @s in switch:game run particle cloud -11735 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 40 at @s run clone from minecraft:overworld -11738 ~ -4000 -11732 ~ -3773 to switch:game -11738 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 41 at @s in switch:game run particle cloud -11729 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 41 at @s run clone from minecraft:overworld -11731 ~ -4000 -11726 ~ -3773 to switch:game -11731 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 42 at @s in switch:game run particle cloud -11722 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 42 at @s run clone from minecraft:overworld -11725 ~ -4000 -11719 ~ -3773 to switch:game -11725 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 43 at @s in switch:game run particle cloud -11715 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 43 at @s run clone from minecraft:overworld -11718 ~ -4000 -11712 ~ -3773 to switch:game -11718 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 44 at @s in switch:game run particle cloud -11709 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 44 at @s run clone from minecraft:overworld -11711 ~ -4000 -11706 ~ -3773 to switch:game -11711 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 45 at @s in switch:game run particle cloud -11702 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 45 at @s run clone from minecraft:overworld -11705 ~ -4000 -11699 ~ -3773 to switch:game -11705 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 46 at @s in switch:game run particle cloud -11696 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 46 at @s run clone from minecraft:overworld -11698 ~ -4000 -11693 ~ -3773 to switch:game -11698 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 47 at @s in switch:game run particle cloud -11689 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 47 at @s run clone from minecraft:overworld -11692 ~ -4000 -11686 ~ -3773 to switch:game -11692 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 48 at @s in switch:game run particle cloud -11683 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 48 at @s run clone from minecraft:overworld -11685 ~ -4000 -11680 ~ -3773 to switch:game -11685 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 49 at @s in switch:game run particle cloud -11676 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 49 at @s run clone from minecraft:overworld -11679 ~ -4000 -11673 ~ -3773 to switch:game -11679 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 50 at @s in switch:game run particle cloud -11670 ~0.5 -3887 2 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 50 at @s run clone from minecraft:overworld -11672 ~ -4000 -11667 ~ -3773 to switch:game -11672 ~0 -4000 strict replace force

execute if score #rg_ctf_plains_castles_mod switch.data matches 51 at @s in switch:game run particle cloud -11663 ~0.5 -3887 3 0 56 0 250 force
execute if score #rg_ctf_plains_castles_mod switch.data matches 51 at @s run clone from minecraft:overworld -11666 ~ -4000 -11659 ~ -3773 to switch:game -11666 ~0 -4000 strict replace force

scoreboard players add #rg_ctf_plains_castles_mod switch.data 1
execute if score #rg_ctf_plains_castles_mod switch.data matches 52 in switch:game run kill @e[type=item,x=-11829,y=100,z=-3886,distance=..1000]
execute if score #rg_ctf_plains_castles_mod switch.data matches 52 run scoreboard players add #rg_ctf_plains_castles_y switch.data 1
execute if score #rg_ctf_plains_castles_mod switch.data matches 52 run scoreboard players set #rg_ctf_plains_castles_mod switch.data 0

kill @s

