
#> switch:maps/survival/stardust_prison/regeneration_on_marker
#
# @within	switch:maps/survival/stardust_prison/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_stardust_prison_y switch.data

execute if score #rg_stardust_prison_mod switch.data matches 0 at @s in switch:game run particle cloud -1997 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 0 at @s run clone from minecraft:overworld -2000 ~ -10000 -1994 ~ -9822 to switch:game -2000 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 1 at @s in switch:game run particle cloud -1990 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 1 at @s run clone from minecraft:overworld -1993 ~ -10000 -1986 ~ -9822 to switch:game -1993 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 2 at @s in switch:game run particle cloud -1982 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 2 at @s run clone from minecraft:overworld -1985 ~ -10000 -1979 ~ -9822 to switch:game -1985 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 3 at @s in switch:game run particle cloud -1975 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 3 at @s run clone from minecraft:overworld -1978 ~ -10000 -1972 ~ -9822 to switch:game -1978 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 4 at @s in switch:game run particle cloud -1968 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 4 at @s run clone from minecraft:overworld -1971 ~ -10000 -1964 ~ -9822 to switch:game -1971 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 5 at @s in switch:game run particle cloud -1960 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 5 at @s run clone from minecraft:overworld -1963 ~ -10000 -1957 ~ -9822 to switch:game -1963 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 6 at @s in switch:game run particle cloud -1953 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 6 at @s run clone from minecraft:overworld -1956 ~ -10000 -1950 ~ -9822 to switch:game -1956 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 7 at @s in switch:game run particle cloud -1946 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 7 at @s run clone from minecraft:overworld -1949 ~ -10000 -1942 ~ -9822 to switch:game -1949 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 8 at @s in switch:game run particle cloud -1938 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 8 at @s run clone from minecraft:overworld -1941 ~ -10000 -1935 ~ -9822 to switch:game -1941 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 9 at @s in switch:game run particle cloud -1931 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 9 at @s run clone from minecraft:overworld -1934 ~ -10000 -1928 ~ -9822 to switch:game -1934 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 10 at @s in switch:game run particle cloud -1924 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 10 at @s run clone from minecraft:overworld -1927 ~ -10000 -1920 ~ -9822 to switch:game -1927 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 11 at @s in switch:game run particle cloud -1916 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 11 at @s run clone from minecraft:overworld -1919 ~ -10000 -1913 ~ -9822 to switch:game -1919 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 12 at @s in switch:game run particle cloud -1909 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 12 at @s run clone from minecraft:overworld -1912 ~ -10000 -1906 ~ -9822 to switch:game -1912 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 13 at @s in switch:game run particle cloud -1902 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 13 at @s run clone from minecraft:overworld -1905 ~ -10000 -1898 ~ -9822 to switch:game -1905 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 14 at @s in switch:game run particle cloud -1894 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 14 at @s run clone from minecraft:overworld -1897 ~ -10000 -1891 ~ -9822 to switch:game -1897 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 15 at @s in switch:game run particle cloud -1887 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 15 at @s run clone from minecraft:overworld -1890 ~ -10000 -1884 ~ -9822 to switch:game -1890 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 16 at @s in switch:game run particle cloud -1880 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 16 at @s run clone from minecraft:overworld -1883 ~ -10000 -1876 ~ -9822 to switch:game -1883 ~0 -10000 strict replace force

execute if score #rg_stardust_prison_mod switch.data matches 17 at @s in switch:game run particle cloud -1872 ~0.5 -9911 3 0 44 0 250 force
execute if score #rg_stardust_prison_mod switch.data matches 17 at @s run clone from minecraft:overworld -1875 ~ -10000 -1868 ~ -9822 to switch:game -1875 ~0 -10000 strict replace force

scoreboard players add #rg_stardust_prison_mod switch.data 1
execute if score #rg_stardust_prison_mod switch.data matches 18 in switch:game run kill @e[type=item,x=-1934,y=100,z=-9911,distance=..1000]
execute if score #rg_stardust_prison_mod switch.data matches 18 run scoreboard players add #rg_stardust_prison_y switch.data 1
execute if score #rg_stardust_prison_mod switch.data matches 18 run scoreboard players set #rg_stardust_prison_mod switch.data 0

kill @s

