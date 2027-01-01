
#> switch:competitive/reveal/winner/tick
#
# @within	switch:competitive/reveal/tick
#

scoreboard players add #reveal_winner_ticks switch.data 1
scoreboard players operation #reveal_winner_cs switch.data = #reveal_winner_ticks switch.data
scoreboard players operation #reveal_winner_cs switch.data *= #5 switch.data
execute if score #reveal_winner_step switch.data matches 0 if score #reveal_winner_cs switch.data matches 30.. run function switch:competitive/reveal/winner/step_0
execute if score #reveal_winner_step switch.data matches 1 if score #reveal_winner_cs switch.data matches 30.. run function switch:competitive/reveal/winner/step_1
execute if score #reveal_winner_step switch.data matches 2 if score #reveal_winner_cs switch.data matches 60.. run function switch:competitive/reveal/winner/step_2
execute if score #reveal_winner_step switch.data matches 3 if score #reveal_winner_cs switch.data matches 70.. run function switch:competitive/reveal/winner/step_3
execute if score #reveal_winner_step switch.data matches 4 if score #reveal_winner_cs switch.data matches 80.. run function switch:competitive/reveal/winner/step_4
execute if score #reveal_winner_step switch.data matches 5 if score #reveal_winner_cs switch.data matches 80.. run function switch:competitive/reveal/winner/step_5
execute if score #reveal_winner_step switch.data matches 6 if score #reveal_winner_cs switch.data matches 90.. run function switch:competitive/reveal/winner/step_6
execute if score #reveal_winner_step switch.data matches 7 if score #reveal_winner_cs switch.data matches 100.. run function switch:competitive/reveal/winner/step_7
execute if score #reveal_winner_step switch.data matches 8 if score #reveal_winner_cs switch.data matches 110.. run function switch:competitive/reveal/winner/step_8
execute if score #reveal_winner_step switch.data matches 9 if score #reveal_winner_cs switch.data matches 120.. run function switch:competitive/reveal/winner/step_9
execute if score #reveal_winner_step switch.data matches 10 if score #reveal_winner_cs switch.data matches 130.. run function switch:competitive/reveal/winner/step_10
execute if score #reveal_winner_step switch.data matches 11 if score #reveal_winner_cs switch.data matches 130.. run function switch:competitive/reveal/winner/step_11
execute if score #reveal_winner_step switch.data matches 12 if score #reveal_winner_cs switch.data matches 135.. run function switch:competitive/reveal/winner/step_12
execute if score #reveal_winner_step switch.data matches 13 if score #reveal_winner_cs switch.data matches 145.. run function switch:competitive/reveal/winner/step_13
execute if score #reveal_winner_step switch.data matches 14 if score #reveal_winner_cs switch.data matches 155.. run function switch:competitive/reveal/winner/step_14
execute if score #reveal_winner_step switch.data matches 15 if score #reveal_winner_cs switch.data matches 165.. run function switch:competitive/reveal/winner/step_15
execute if score #reveal_winner_step switch.data matches 16 if score #reveal_winner_cs switch.data matches 175.. run function switch:competitive/reveal/winner/step_16
execute if score #reveal_winner_step switch.data matches 17 if score #reveal_winner_cs switch.data matches 185.. run function switch:competitive/reveal/winner/step_17
execute if score #reveal_winner_step switch.data matches 18 if score #reveal_winner_cs switch.data matches 190.. run function switch:competitive/reveal/winner/step_18
execute if score #reveal_winner_step switch.data matches 19 if score #reveal_winner_cs switch.data matches 190.. run function switch:competitive/reveal/winner/step_19
execute if score #reveal_winner_step switch.data matches 20 if score #reveal_winner_cs switch.data matches 190.. run function switch:competitive/reveal/winner/step_20
execute if score #reveal_winner_step switch.data matches 21 if score #reveal_winner_cs switch.data matches 190.. run function switch:competitive/reveal/winner/step_21
execute if score #reveal_winner_step switch.data matches 22 if score #reveal_winner_cs switch.data matches 195.. run function switch:competitive/reveal/winner/step_22
execute if score #reveal_winner_step switch.data matches 23 if score #reveal_winner_cs switch.data matches 195.. run function switch:competitive/reveal/winner/step_23
execute if score #reveal_winner_step switch.data matches 24 if score #reveal_winner_cs switch.data matches 195.. run function switch:competitive/reveal/winner/step_24
execute if score #reveal_winner_step switch.data matches 25 if score #reveal_winner_cs switch.data matches 195.. run function switch:competitive/reveal/winner/step_25
execute if score #reveal_winner_step switch.data matches 26 if score #reveal_winner_cs switch.data matches 195.. run function switch:competitive/reveal/winner/step_26
execute if score #reveal_winner_step switch.data matches 27 if score #reveal_winner_cs switch.data matches 205.. run function switch:competitive/reveal/winner/step_27
execute if score #reveal_winner_step switch.data matches 28 if score #reveal_winner_cs switch.data matches 205.. run function switch:competitive/reveal/winner/step_28
execute if score #reveal_winner_step switch.data matches 29 if score #reveal_winner_cs switch.data matches 205.. run function switch:competitive/reveal/winner/step_29
execute if score #reveal_winner_step switch.data matches 30 if score #reveal_winner_cs switch.data matches 205.. run function switch:competitive/reveal/winner/step_30
execute if score #reveal_winner_step switch.data matches 31 if score #reveal_winner_cs switch.data matches 205.. run function switch:competitive/reveal/winner/step_31
execute if score #reveal_winner_step switch.data matches 32 if score #reveal_winner_cs switch.data matches 215.. run function switch:competitive/reveal/winner/step_32
execute if score #reveal_winner_step switch.data matches 33 if score #reveal_winner_cs switch.data matches 215.. run function switch:competitive/reveal/winner/step_33
execute if score #reveal_winner_step switch.data matches 34 if score #reveal_winner_cs switch.data matches 215.. run function switch:competitive/reveal/winner/step_34
execute if score #reveal_winner_step switch.data matches 35 if score #reveal_winner_cs switch.data matches 215.. run function switch:competitive/reveal/winner/step_35
execute if score #reveal_winner_step switch.data matches 36 if score #reveal_winner_cs switch.data matches 215.. run function switch:competitive/reveal/winner/step_36
execute if score #reveal_winner_step switch.data matches 37 if score #reveal_winner_cs switch.data matches 225.. run function switch:competitive/reveal/winner/step_37
execute if score #reveal_winner_step switch.data matches 38 if score #reveal_winner_cs switch.data matches 225.. run function switch:competitive/reveal/winner/step_38
execute if score #reveal_winner_step switch.data matches 39 if score #reveal_winner_cs switch.data matches 225.. run function switch:competitive/reveal/winner/step_39
execute if score #reveal_winner_step switch.data matches 40 if score #reveal_winner_cs switch.data matches 225.. run function switch:competitive/reveal/winner/step_40
execute if score #reveal_winner_step switch.data matches 41 if score #reveal_winner_cs switch.data matches 225.. run function switch:competitive/reveal/winner/step_41
execute if score #reveal_winner_step switch.data matches 42 if score #reveal_winner_cs switch.data matches 230.. run function switch:competitive/reveal/winner/step_42
execute if score #reveal_winner_step switch.data matches 43 if score #reveal_winner_cs switch.data matches 230.. run function switch:competitive/reveal/winner/step_43
execute if score #reveal_winner_step switch.data matches 44 if score #reveal_winner_cs switch.data matches 235.. run function switch:competitive/reveal/winner/step_44
execute if score #reveal_winner_step switch.data matches 45 if score #reveal_winner_cs switch.data matches 235.. run function switch:competitive/reveal/winner/step_45
execute if score #reveal_winner_step switch.data matches 46 if score #reveal_winner_cs switch.data matches 235.. run function switch:competitive/reveal/winner/step_46
execute if score #reveal_winner_step switch.data matches 47 if score #reveal_winner_cs switch.data matches 235.. run function switch:competitive/reveal/winner/step_47
execute if score #reveal_winner_step switch.data matches 48 if score #reveal_winner_cs switch.data matches 235.. run function switch:competitive/reveal/winner/step_48
execute if score #reveal_winner_step switch.data matches 49 if score #reveal_winner_cs switch.data matches 240.. run function switch:competitive/reveal/winner/step_49
execute if score #reveal_winner_step switch.data matches 50 if score #reveal_winner_cs switch.data matches 245.. run function switch:competitive/reveal/winner/step_50
execute if score #reveal_winner_step switch.data matches 51 if score #reveal_winner_cs switch.data matches 245.. run function switch:competitive/reveal/winner/step_51
execute if score #reveal_winner_step switch.data matches 52 if score #reveal_winner_cs switch.data matches 245.. run function switch:competitive/reveal/winner/step_52
execute if score #reveal_winner_step switch.data matches 53 if score #reveal_winner_cs switch.data matches 245.. run function switch:competitive/reveal/winner/step_53
execute if score #reveal_winner_step switch.data matches 54 if score #reveal_winner_cs switch.data matches 245.. run function switch:competitive/reveal/winner/step_54
execute if score #reveal_winner_step switch.data matches 55 if score #reveal_winner_cs switch.data matches 250.. run function switch:competitive/reveal/winner/step_55
execute if score #reveal_winner_step switch.data matches 56 if score #reveal_winner_cs switch.data matches 250.. run function switch:competitive/reveal/winner/step_56
execute if score #reveal_winner_step switch.data matches 57 if score #reveal_winner_cs switch.data matches 255.. run function switch:competitive/reveal/winner/step_57
execute if score #reveal_winner_step switch.data matches 58 if score #reveal_winner_cs switch.data matches 255.. run function switch:competitive/reveal/winner/step_58
execute if score #reveal_winner_step switch.data matches 59 if score #reveal_winner_cs switch.data matches 255.. run function switch:competitive/reveal/winner/step_59
execute if score #reveal_winner_step switch.data matches 60 if score #reveal_winner_cs switch.data matches 255.. run function switch:competitive/reveal/winner/step_60
execute if score #reveal_winner_step switch.data matches 61 if score #reveal_winner_cs switch.data matches 260.. run function switch:competitive/reveal/winner/step_61
execute if score #reveal_winner_step switch.data matches 62 if score #reveal_winner_cs switch.data matches 270.. run function switch:competitive/reveal/winner/step_62
execute if score #reveal_winner_step switch.data matches 63 if score #reveal_winner_cs switch.data matches 270.. run function switch:competitive/reveal/winner/step_63
execute if score #reveal_winner_step switch.data matches 64 if score #reveal_winner_cs switch.data matches 270.. run function switch:competitive/reveal/winner/step_64
execute if score #reveal_winner_step switch.data matches 65 if score #reveal_winner_cs switch.data matches 280.. run function switch:competitive/reveal/winner/step_65
execute if score #reveal_winner_step switch.data matches 66 if score #reveal_winner_cs switch.data matches 290.. run function switch:competitive/reveal/winner/step_66
execute if score #reveal_winner_step switch.data matches 67 if score #reveal_winner_cs switch.data matches 310.. run function switch:competitive/reveal/winner/step_67
execute if score #reveal_winner_step switch.data matches 68 if score #reveal_winner_cs switch.data matches 350.. run function switch:competitive/reveal/winner/step_68
execute if score #reveal_winner_step switch.data matches 69 if score #reveal_winner_cs switch.data matches 370.. run function switch:competitive/reveal/winner/step_69
execute if score #reveal_winner_step switch.data matches 70 if score #reveal_winner_cs switch.data matches 380.. run function switch:competitive/reveal/winner/step_70
execute if score #reveal_winner_step switch.data matches 71 if score #reveal_winner_cs switch.data matches 540.. run function switch:competitive/reveal/winner/step_71

