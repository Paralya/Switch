
#> switch:maps/survival/paralya_lobby_noel/regeneration_on_marker
#
# @within	switch:maps/survival/paralya_lobby_noel/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_paralya_lobby_noel_y switch.data

execute if score #rg_paralya_lobby_noel_mod switch.data matches 0 at @s in switch:game run particle cloud -1997 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 0 at @s run clone from minecraft:overworld -2000 ~ 6000 -1994 ~ 6200 to switch:game -2000 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 1 at @s in switch:game run particle cloud -1990 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 1 at @s run clone from minecraft:overworld -1993 ~ 6000 -1987 ~ 6200 to switch:game -1993 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 2 at @s in switch:game run particle cloud -1983 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 2 at @s run clone from minecraft:overworld -1986 ~ 6000 -1980 ~ 6200 to switch:game -1986 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 3 at @s in switch:game run particle cloud -1976 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 3 at @s run clone from minecraft:overworld -1979 ~ 6000 -1973 ~ 6200 to switch:game -1979 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 4 at @s in switch:game run particle cloud -1970 ~0.5 6100 2 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 4 at @s run clone from minecraft:overworld -1972 ~ 6000 -1967 ~ 6200 to switch:game -1972 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 5 at @s in switch:game run particle cloud -1963 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 5 at @s run clone from minecraft:overworld -1966 ~ 6000 -1960 ~ 6200 to switch:game -1966 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 6 at @s in switch:game run particle cloud -1956 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 6 at @s run clone from minecraft:overworld -1959 ~ 6000 -1953 ~ 6200 to switch:game -1959 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 7 at @s in switch:game run particle cloud -1949 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 7 at @s run clone from minecraft:overworld -1952 ~ 6000 -1946 ~ 6200 to switch:game -1952 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 8 at @s in switch:game run particle cloud -1942 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 8 at @s run clone from minecraft:overworld -1945 ~ 6000 -1939 ~ 6200 to switch:game -1945 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 9 at @s in switch:game run particle cloud -1935 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 9 at @s run clone from minecraft:overworld -1938 ~ 6000 -1932 ~ 6200 to switch:game -1938 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 10 at @s in switch:game run particle cloud -1928 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 10 at @s run clone from minecraft:overworld -1931 ~ 6000 -1925 ~ 6200 to switch:game -1931 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 11 at @s in switch:game run particle cloud -1921 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 11 at @s run clone from minecraft:overworld -1924 ~ 6000 -1918 ~ 6200 to switch:game -1924 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 12 at @s in switch:game run particle cloud -1914 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 12 at @s run clone from minecraft:overworld -1917 ~ 6000 -1911 ~ 6200 to switch:game -1917 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 13 at @s in switch:game run particle cloud -1907 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 13 at @s run clone from minecraft:overworld -1910 ~ 6000 -1904 ~ 6200 to switch:game -1910 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 14 at @s in switch:game run particle cloud -1901 ~0.5 6100 2 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 14 at @s run clone from minecraft:overworld -1903 ~ 6000 -1898 ~ 6200 to switch:game -1903 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 15 at @s in switch:game run particle cloud -1894 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 15 at @s run clone from minecraft:overworld -1897 ~ 6000 -1891 ~ 6200 to switch:game -1897 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 16 at @s in switch:game run particle cloud -1887 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 16 at @s run clone from minecraft:overworld -1890 ~ 6000 -1884 ~ 6200 to switch:game -1890 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 17 at @s in switch:game run particle cloud -1880 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 17 at @s run clone from minecraft:overworld -1883 ~ 6000 -1877 ~ 6200 to switch:game -1883 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 18 at @s in switch:game run particle cloud -1873 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 18 at @s run clone from minecraft:overworld -1876 ~ 6000 -1870 ~ 6200 to switch:game -1876 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 19 at @s in switch:game run particle cloud -1866 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 19 at @s run clone from minecraft:overworld -1869 ~ 6000 -1863 ~ 6200 to switch:game -1869 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 20 at @s in switch:game run particle cloud -1859 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 20 at @s run clone from minecraft:overworld -1862 ~ 6000 -1856 ~ 6200 to switch:game -1862 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 21 at @s in switch:game run particle cloud -1852 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 21 at @s run clone from minecraft:overworld -1855 ~ 6000 -1849 ~ 6200 to switch:game -1855 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 22 at @s in switch:game run particle cloud -1845 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 22 at @s run clone from minecraft:overworld -1848 ~ 6000 -1842 ~ 6200 to switch:game -1848 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 23 at @s in switch:game run particle cloud -1838 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 23 at @s run clone from minecraft:overworld -1841 ~ 6000 -1835 ~ 6200 to switch:game -1841 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 24 at @s in switch:game run particle cloud -1832 ~0.5 6100 2 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 24 at @s run clone from minecraft:overworld -1834 ~ 6000 -1829 ~ 6200 to switch:game -1834 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 25 at @s in switch:game run particle cloud -1825 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 25 at @s run clone from minecraft:overworld -1828 ~ 6000 -1822 ~ 6200 to switch:game -1828 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 26 at @s in switch:game run particle cloud -1818 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 26 at @s run clone from minecraft:overworld -1821 ~ 6000 -1815 ~ 6200 to switch:game -1821 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 27 at @s in switch:game run particle cloud -1811 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 27 at @s run clone from minecraft:overworld -1814 ~ 6000 -1808 ~ 6200 to switch:game -1814 ~0 6000 strict replace force

execute if score #rg_paralya_lobby_noel_mod switch.data matches 28 at @s in switch:game run particle cloud -1804 ~0.5 6100 3 0 50 0 250 force
execute if score #rg_paralya_lobby_noel_mod switch.data matches 28 at @s run clone from minecraft:overworld -1807 ~ 6000 -1800 ~ 6200 to switch:game -1807 ~0 6000 strict replace force

scoreboard players add #rg_paralya_lobby_noel_mod switch.data 1
execute if score #rg_paralya_lobby_noel_mod switch.data matches 29 in switch:game run kill @e[type=item,x=-1900,y=100,z=6100,distance=..1000]
execute if score #rg_paralya_lobby_noel_mod switch.data matches 29 run scoreboard players add #rg_paralya_lobby_noel_y switch.data 1
execute if score #rg_paralya_lobby_noel_mod switch.data matches 29 run scoreboard players set #rg_paralya_lobby_noel_mod switch.data 0

kill @s

