
#> switch:maps/survival/ctf_nether/regeneration_on_marker
#
# @within	switch:maps/survival/ctf_nether/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_ctf_nether_y switch.data

execute if score #rg_ctf_nether_mod switch.data matches 0 at @s in switch:game run particle cloud -11999 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 0 at @s run clone from minecraft:overworld -12000 ~ -10000 -11997 ~ -9650 to switch:game -12000 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 1 at @s in switch:game run particle cloud -11995 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 1 at @s run clone from minecraft:overworld -11996 ~ -10000 -11993 ~ -9650 to switch:game -11996 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 2 at @s in switch:game run particle cloud -11990 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 2 at @s run clone from minecraft:overworld -11992 ~ -10000 -11988 ~ -9650 to switch:game -11992 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 3 at @s in switch:game run particle cloud -11986 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 3 at @s run clone from minecraft:overworld -11987 ~ -10000 -11984 ~ -9650 to switch:game -11987 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 4 at @s in switch:game run particle cloud -11982 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 4 at @s run clone from minecraft:overworld -11983 ~ -10000 -11980 ~ -9650 to switch:game -11983 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 5 at @s in switch:game run particle cloud -11978 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 5 at @s run clone from minecraft:overworld -11979 ~ -10000 -11976 ~ -9650 to switch:game -11979 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 6 at @s in switch:game run particle cloud -11974 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 6 at @s run clone from minecraft:overworld -11975 ~ -10000 -11972 ~ -9650 to switch:game -11975 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 7 at @s in switch:game run particle cloud -11969 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 7 at @s run clone from minecraft:overworld -11971 ~ -10000 -11967 ~ -9650 to switch:game -11971 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 8 at @s in switch:game run particle cloud -11965 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 8 at @s run clone from minecraft:overworld -11966 ~ -10000 -11963 ~ -9650 to switch:game -11966 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 9 at @s in switch:game run particle cloud -11961 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 9 at @s run clone from minecraft:overworld -11962 ~ -10000 -11959 ~ -9650 to switch:game -11962 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 10 at @s in switch:game run particle cloud -11957 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 10 at @s run clone from minecraft:overworld -11958 ~ -10000 -11955 ~ -9650 to switch:game -11958 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 11 at @s in switch:game run particle cloud -11953 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 11 at @s run clone from minecraft:overworld -11954 ~ -10000 -11951 ~ -9650 to switch:game -11954 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 12 at @s in switch:game run particle cloud -11948 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 12 at @s run clone from minecraft:overworld -11950 ~ -10000 -11946 ~ -9650 to switch:game -11950 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 13 at @s in switch:game run particle cloud -11944 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 13 at @s run clone from minecraft:overworld -11945 ~ -10000 -11942 ~ -9650 to switch:game -11945 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 14 at @s in switch:game run particle cloud -11940 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 14 at @s run clone from minecraft:overworld -11941 ~ -10000 -11938 ~ -9650 to switch:game -11941 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 15 at @s in switch:game run particle cloud -11936 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 15 at @s run clone from minecraft:overworld -11937 ~ -10000 -11934 ~ -9650 to switch:game -11937 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 16 at @s in switch:game run particle cloud -11931 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 16 at @s run clone from minecraft:overworld -11933 ~ -10000 -11929 ~ -9650 to switch:game -11933 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 17 at @s in switch:game run particle cloud -11927 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 17 at @s run clone from minecraft:overworld -11928 ~ -10000 -11925 ~ -9650 to switch:game -11928 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 18 at @s in switch:game run particle cloud -11923 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 18 at @s run clone from minecraft:overworld -11924 ~ -10000 -11921 ~ -9650 to switch:game -11924 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 19 at @s in switch:game run particle cloud -11919 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 19 at @s run clone from minecraft:overworld -11920 ~ -10000 -11917 ~ -9650 to switch:game -11920 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 20 at @s in switch:game run particle cloud -11915 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 20 at @s run clone from minecraft:overworld -11916 ~ -10000 -11913 ~ -9650 to switch:game -11916 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 21 at @s in switch:game run particle cloud -11910 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 21 at @s run clone from minecraft:overworld -11912 ~ -10000 -11908 ~ -9650 to switch:game -11912 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 22 at @s in switch:game run particle cloud -11906 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 22 at @s run clone from minecraft:overworld -11907 ~ -10000 -11904 ~ -9650 to switch:game -11907 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 23 at @s in switch:game run particle cloud -11902 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 23 at @s run clone from minecraft:overworld -11903 ~ -10000 -11900 ~ -9650 to switch:game -11903 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 24 at @s in switch:game run particle cloud -11898 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 24 at @s run clone from minecraft:overworld -11899 ~ -10000 -11896 ~ -9650 to switch:game -11899 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 25 at @s in switch:game run particle cloud -11894 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 25 at @s run clone from minecraft:overworld -11895 ~ -10000 -11892 ~ -9650 to switch:game -11895 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 26 at @s in switch:game run particle cloud -11889 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 26 at @s run clone from minecraft:overworld -11891 ~ -10000 -11887 ~ -9650 to switch:game -11891 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 27 at @s in switch:game run particle cloud -11885 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 27 at @s run clone from minecraft:overworld -11886 ~ -10000 -11883 ~ -9650 to switch:game -11886 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 28 at @s in switch:game run particle cloud -11881 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 28 at @s run clone from minecraft:overworld -11882 ~ -10000 -11879 ~ -9650 to switch:game -11882 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 29 at @s in switch:game run particle cloud -11877 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 29 at @s run clone from minecraft:overworld -11878 ~ -10000 -11875 ~ -9650 to switch:game -11878 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 30 at @s in switch:game run particle cloud -11873 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 30 at @s run clone from minecraft:overworld -11874 ~ -10000 -11871 ~ -9650 to switch:game -11874 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 31 at @s in switch:game run particle cloud -11868 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 31 at @s run clone from minecraft:overworld -11870 ~ -10000 -11866 ~ -9650 to switch:game -11870 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 32 at @s in switch:game run particle cloud -11864 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 32 at @s run clone from minecraft:overworld -11865 ~ -10000 -11862 ~ -9650 to switch:game -11865 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 33 at @s in switch:game run particle cloud -11860 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 33 at @s run clone from minecraft:overworld -11861 ~ -10000 -11858 ~ -9650 to switch:game -11861 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 34 at @s in switch:game run particle cloud -11856 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 34 at @s run clone from minecraft:overworld -11857 ~ -10000 -11854 ~ -9650 to switch:game -11857 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 35 at @s in switch:game run particle cloud -11851 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 35 at @s run clone from minecraft:overworld -11853 ~ -10000 -11849 ~ -9650 to switch:game -11853 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 36 at @s in switch:game run particle cloud -11847 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 36 at @s run clone from minecraft:overworld -11848 ~ -10000 -11845 ~ -9650 to switch:game -11848 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 37 at @s in switch:game run particle cloud -11843 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 37 at @s run clone from minecraft:overworld -11844 ~ -10000 -11841 ~ -9650 to switch:game -11844 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 38 at @s in switch:game run particle cloud -11839 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 38 at @s run clone from minecraft:overworld -11840 ~ -10000 -11837 ~ -9650 to switch:game -11840 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 39 at @s in switch:game run particle cloud -11835 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 39 at @s run clone from minecraft:overworld -11836 ~ -10000 -11833 ~ -9650 to switch:game -11836 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 40 at @s in switch:game run particle cloud -11830 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 40 at @s run clone from minecraft:overworld -11832 ~ -10000 -11828 ~ -9650 to switch:game -11832 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 41 at @s in switch:game run particle cloud -11826 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 41 at @s run clone from minecraft:overworld -11827 ~ -10000 -11824 ~ -9650 to switch:game -11827 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 42 at @s in switch:game run particle cloud -11822 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 42 at @s run clone from minecraft:overworld -11823 ~ -10000 -11820 ~ -9650 to switch:game -11823 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 43 at @s in switch:game run particle cloud -11818 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 43 at @s run clone from minecraft:overworld -11819 ~ -10000 -11816 ~ -9650 to switch:game -11819 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 44 at @s in switch:game run particle cloud -11814 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 44 at @s run clone from minecraft:overworld -11815 ~ -10000 -11812 ~ -9650 to switch:game -11815 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 45 at @s in switch:game run particle cloud -11809 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 45 at @s run clone from minecraft:overworld -11811 ~ -10000 -11807 ~ -9650 to switch:game -11811 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 46 at @s in switch:game run particle cloud -11805 ~0.5 -9825 1 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 46 at @s run clone from minecraft:overworld -11806 ~ -10000 -11803 ~ -9650 to switch:game -11806 ~0 -10000 strict replace force

execute if score #rg_ctf_nether_mod switch.data matches 47 at @s in switch:game run particle cloud -11800 ~0.5 -9825 2 0 87 0 250 force
execute if score #rg_ctf_nether_mod switch.data matches 47 at @s run clone from minecraft:overworld -11802 ~ -10000 -11798 ~ -9650 to switch:game -11802 ~0 -10000 strict replace force

scoreboard players add #rg_ctf_nether_mod switch.data 1
execute if score #rg_ctf_nether_mod switch.data matches 48 in switch:game run kill @e[type=item,x=-11899,y=100,z=-9825,distance=..1000]
execute if score #rg_ctf_nether_mod switch.data matches 48 run scoreboard players add #rg_ctf_nether_y switch.data 1
execute if score #rg_ctf_nether_mod switch.data matches 48 run scoreboard players set #rg_ctf_nether_mod switch.data 0

kill @s

