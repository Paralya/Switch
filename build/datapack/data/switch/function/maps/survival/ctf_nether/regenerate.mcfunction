
#> switch:maps/survival/ctf_nether/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/ctf_nether/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_ctf_nether switch.data 1
execute if score #rg_ctf_nether switch.data matches 1 run data modify storage switch:maps to_regenerate.ctf_nether set value 2b
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -12000 -10000 -11997 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -12000 -10000 -11997 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11996 -10000 -11993 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11996 -10000 -11993 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11992 -10000 -11988 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11992 -10000 -11988 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11987 -10000 -11984 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11987 -10000 -11984 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11983 -10000 -11980 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11983 -10000 -11980 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11979 -10000 -11976 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11979 -10000 -11976 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11975 -10000 -11972 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11975 -10000 -11972 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11971 -10000 -11967 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11971 -10000 -11967 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11966 -10000 -11963 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11966 -10000 -11963 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11962 -10000 -11959 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11962 -10000 -11959 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11958 -10000 -11955 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11958 -10000 -11955 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11954 -10000 -11951 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11954 -10000 -11951 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11950 -10000 -11946 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11950 -10000 -11946 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11945 -10000 -11942 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11945 -10000 -11942 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11941 -10000 -11938 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11941 -10000 -11938 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11937 -10000 -11934 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11937 -10000 -11934 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11933 -10000 -11929 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11933 -10000 -11929 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11928 -10000 -11925 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11928 -10000 -11925 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11924 -10000 -11921 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11924 -10000 -11921 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11920 -10000 -11917 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11920 -10000 -11917 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11916 -10000 -11913 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11916 -10000 -11913 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11912 -10000 -11908 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11912 -10000 -11908 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11907 -10000 -11904 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11907 -10000 -11904 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11903 -10000 -11900 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11903 -10000 -11900 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11899 -10000 -11896 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11899 -10000 -11896 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11895 -10000 -11892 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11895 -10000 -11892 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11891 -10000 -11887 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11891 -10000 -11887 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11886 -10000 -11883 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11886 -10000 -11883 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11882 -10000 -11879 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11882 -10000 -11879 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11878 -10000 -11875 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11878 -10000 -11875 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11874 -10000 -11871 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11874 -10000 -11871 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11870 -10000 -11866 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11870 -10000 -11866 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11865 -10000 -11862 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11865 -10000 -11862 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11861 -10000 -11858 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11861 -10000 -11858 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11857 -10000 -11854 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11857 -10000 -11854 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11853 -10000 -11849 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11853 -10000 -11849 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11848 -10000 -11845 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11848 -10000 -11845 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11844 -10000 -11841 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11844 -10000 -11841 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11840 -10000 -11837 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11840 -10000 -11837 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11836 -10000 -11833 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11836 -10000 -11833 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11832 -10000 -11828 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11832 -10000 -11828 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11827 -10000 -11824 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11827 -10000 -11824 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11823 -10000 -11820 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11823 -10000 -11820 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11819 -10000 -11816 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11819 -10000 -11816 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11815 -10000 -11812 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11815 -10000 -11812 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11811 -10000 -11807 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11811 -10000 -11807 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11806 -10000 -11803 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11806 -10000 -11803 -9650
execute if score #rg_ctf_nether switch.data matches 1 in minecraft:overworld run forceload add -11802 -10000 -11798 -9650
execute if score #rg_ctf_nether switch.data matches 1 in switch:game run forceload add -11802 -10000 -11798 -9650

execute if score #rg_ctf_nether switch.data matches 1 run scoreboard players set #rg_ctf_nether_y switch.data 100
execute if score #rg_ctf_nether switch.data matches 1 run scoreboard players set #rg_ctf_nether_mod switch.data 0
execute if score #rg_ctf_nether switch.data matches ..5280 summon marker run function switch:maps/survival/ctf_nether/regeneration_on_marker

execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run kill @e[type=item,x=-11899,y=100,z=-9825,distance=..1000]
execute if score #rg_ctf_nether switch.data matches 5281.. run data remove storage switch:maps to_regenerate.ctf_nether

execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -12000 -10000 -11997 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -12000 -10000 -11997 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11996 -10000 -11993 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11996 -10000 -11993 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11992 -10000 -11988 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11992 -10000 -11988 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11987 -10000 -11984 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11987 -10000 -11984 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11983 -10000 -11980 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11983 -10000 -11980 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11979 -10000 -11976 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11979 -10000 -11976 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11975 -10000 -11972 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11975 -10000 -11972 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11971 -10000 -11967 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11971 -10000 -11967 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11966 -10000 -11963 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11966 -10000 -11963 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11962 -10000 -11959 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11962 -10000 -11959 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11958 -10000 -11955 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11958 -10000 -11955 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11954 -10000 -11951 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11954 -10000 -11951 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11950 -10000 -11946 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11950 -10000 -11946 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11945 -10000 -11942 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11945 -10000 -11942 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11941 -10000 -11938 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11941 -10000 -11938 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11937 -10000 -11934 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11937 -10000 -11934 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11933 -10000 -11929 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11933 -10000 -11929 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11928 -10000 -11925 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11928 -10000 -11925 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11924 -10000 -11921 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11924 -10000 -11921 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11920 -10000 -11917 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11920 -10000 -11917 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11916 -10000 -11913 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11916 -10000 -11913 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11912 -10000 -11908 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11912 -10000 -11908 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11907 -10000 -11904 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11907 -10000 -11904 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11903 -10000 -11900 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11903 -10000 -11900 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11899 -10000 -11896 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11899 -10000 -11896 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11895 -10000 -11892 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11895 -10000 -11892 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11891 -10000 -11887 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11891 -10000 -11887 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11886 -10000 -11883 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11886 -10000 -11883 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11882 -10000 -11879 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11882 -10000 -11879 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11878 -10000 -11875 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11878 -10000 -11875 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11874 -10000 -11871 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11874 -10000 -11871 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11870 -10000 -11866 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11870 -10000 -11866 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11865 -10000 -11862 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11865 -10000 -11862 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11861 -10000 -11858 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11861 -10000 -11858 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11857 -10000 -11854 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11857 -10000 -11854 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11853 -10000 -11849 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11853 -10000 -11849 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11848 -10000 -11845 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11848 -10000 -11845 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11844 -10000 -11841 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11844 -10000 -11841 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11840 -10000 -11837 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11840 -10000 -11837 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11836 -10000 -11833 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11836 -10000 -11833 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11832 -10000 -11828 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11832 -10000 -11828 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11827 -10000 -11824 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11827 -10000 -11824 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11823 -10000 -11820 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11823 -10000 -11820 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11819 -10000 -11816 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11819 -10000 -11816 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11815 -10000 -11812 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11815 -10000 -11812 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11811 -10000 -11807 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11811 -10000 -11807 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11806 -10000 -11803 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11806 -10000 -11803 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in minecraft:overworld run forceload remove -11802 -10000 -11798 -9650
execute if score #rg_ctf_nether switch.data matches 5281.. in switch:game run forceload remove -11802 -10000 -11798 -9650

execute if score #rg_ctf_nether switch.data matches 5281.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Fiery Wastes","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"4","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"24","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_ctf_nether switch.data matches 5281.. run function switch:engine/log_message/apply {message:"Map `Fiery Wastes` just regenerated!"}

execute if score #rg_ctf_nether switch.data matches 5281.. run scoreboard players reset #rg_ctf_nether switch.data
execute if score #rg_ctf_nether switch.data matches 1.. run schedule function switch:maps/survival/ctf_nether/regenerate 1t

