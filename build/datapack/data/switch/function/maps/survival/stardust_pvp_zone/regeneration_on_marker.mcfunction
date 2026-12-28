
#> switch:maps/survival/stardust_pvp_zone/regeneration_on_marker
#
# @within	switch:maps/survival/stardust_pvp_zone/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_stardust_pvp_zone_y switch.data

execute if score #rg_stardust_pvp_zone_mod switch.data matches 0 at @s in switch:game run particle cloud -3998 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 0 at @s run clone from minecraft:overworld -4000 ~ -10000 -3996 ~ -9686 to switch:game -4000 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 1 at @s in switch:game run particle cloud -3993 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 1 at @s run clone from minecraft:overworld -3995 ~ -10000 -3991 ~ -9686 to switch:game -3995 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 2 at @s in switch:game run particle cloud -3989 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 2 at @s run clone from minecraft:overworld -3990 ~ -10000 -3987 ~ -9686 to switch:game -3990 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 3 at @s in switch:game run particle cloud -3984 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 3 at @s run clone from minecraft:overworld -3986 ~ -10000 -3982 ~ -9686 to switch:game -3986 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 4 at @s in switch:game run particle cloud -3979 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 4 at @s run clone from minecraft:overworld -3981 ~ -10000 -3977 ~ -9686 to switch:game -3981 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 5 at @s in switch:game run particle cloud -3974 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 5 at @s run clone from minecraft:overworld -3976 ~ -10000 -3972 ~ -9686 to switch:game -3976 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 6 at @s in switch:game run particle cloud -3970 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 6 at @s run clone from minecraft:overworld -3971 ~ -10000 -3968 ~ -9686 to switch:game -3971 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 7 at @s in switch:game run particle cloud -3965 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 7 at @s run clone from minecraft:overworld -3967 ~ -10000 -3963 ~ -9686 to switch:game -3967 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 8 at @s in switch:game run particle cloud -3960 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 8 at @s run clone from minecraft:overworld -3962 ~ -10000 -3958 ~ -9686 to switch:game -3962 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 9 at @s in switch:game run particle cloud -3955 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 9 at @s run clone from minecraft:overworld -3957 ~ -10000 -3953 ~ -9686 to switch:game -3957 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 10 at @s in switch:game run particle cloud -3951 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 10 at @s run clone from minecraft:overworld -3952 ~ -10000 -3949 ~ -9686 to switch:game -3952 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 11 at @s in switch:game run particle cloud -3946 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 11 at @s run clone from minecraft:overworld -3948 ~ -10000 -3944 ~ -9686 to switch:game -3948 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 12 at @s in switch:game run particle cloud -3941 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 12 at @s run clone from minecraft:overworld -3943 ~ -10000 -3939 ~ -9686 to switch:game -3943 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 13 at @s in switch:game run particle cloud -3936 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 13 at @s run clone from minecraft:overworld -3938 ~ -10000 -3934 ~ -9686 to switch:game -3938 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 14 at @s in switch:game run particle cloud -3931 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 14 at @s run clone from minecraft:overworld -3933 ~ -10000 -3929 ~ -9686 to switch:game -3933 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 15 at @s in switch:game run particle cloud -3927 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 15 at @s run clone from minecraft:overworld -3928 ~ -10000 -3925 ~ -9686 to switch:game -3928 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 16 at @s in switch:game run particle cloud -3922 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 16 at @s run clone from minecraft:overworld -3924 ~ -10000 -3920 ~ -9686 to switch:game -3924 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 17 at @s in switch:game run particle cloud -3917 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 17 at @s run clone from minecraft:overworld -3919 ~ -10000 -3915 ~ -9686 to switch:game -3919 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 18 at @s in switch:game run particle cloud -3912 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 18 at @s run clone from minecraft:overworld -3914 ~ -10000 -3910 ~ -9686 to switch:game -3914 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 19 at @s in switch:game run particle cloud -3908 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 19 at @s run clone from minecraft:overworld -3909 ~ -10000 -3906 ~ -9686 to switch:game -3909 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 20 at @s in switch:game run particle cloud -3903 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 20 at @s run clone from minecraft:overworld -3905 ~ -10000 -3901 ~ -9686 to switch:game -3905 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 21 at @s in switch:game run particle cloud -3898 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 21 at @s run clone from minecraft:overworld -3900 ~ -10000 -3896 ~ -9686 to switch:game -3900 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 22 at @s in switch:game run particle cloud -3893 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 22 at @s run clone from minecraft:overworld -3895 ~ -10000 -3891 ~ -9686 to switch:game -3895 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 23 at @s in switch:game run particle cloud -3889 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 23 at @s run clone from minecraft:overworld -3890 ~ -10000 -3887 ~ -9686 to switch:game -3890 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 24 at @s in switch:game run particle cloud -3884 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 24 at @s run clone from minecraft:overworld -3886 ~ -10000 -3882 ~ -9686 to switch:game -3886 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 25 at @s in switch:game run particle cloud -3879 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 25 at @s run clone from minecraft:overworld -3881 ~ -10000 -3877 ~ -9686 to switch:game -3881 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 26 at @s in switch:game run particle cloud -3874 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 26 at @s run clone from minecraft:overworld -3876 ~ -10000 -3872 ~ -9686 to switch:game -3876 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 27 at @s in switch:game run particle cloud -3869 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 27 at @s run clone from minecraft:overworld -3871 ~ -10000 -3867 ~ -9686 to switch:game -3871 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 28 at @s in switch:game run particle cloud -3865 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 28 at @s run clone from minecraft:overworld -3866 ~ -10000 -3863 ~ -9686 to switch:game -3866 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 29 at @s in switch:game run particle cloud -3860 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 29 at @s run clone from minecraft:overworld -3862 ~ -10000 -3858 ~ -9686 to switch:game -3862 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 30 at @s in switch:game run particle cloud -3855 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 30 at @s run clone from minecraft:overworld -3857 ~ -10000 -3853 ~ -9686 to switch:game -3857 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 31 at @s in switch:game run particle cloud -3850 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 31 at @s run clone from minecraft:overworld -3852 ~ -10000 -3848 ~ -9686 to switch:game -3852 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 32 at @s in switch:game run particle cloud -3846 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 32 at @s run clone from minecraft:overworld -3847 ~ -10000 -3844 ~ -9686 to switch:game -3847 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 33 at @s in switch:game run particle cloud -3841 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 33 at @s run clone from minecraft:overworld -3843 ~ -10000 -3839 ~ -9686 to switch:game -3843 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 34 at @s in switch:game run particle cloud -3836 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 34 at @s run clone from minecraft:overworld -3838 ~ -10000 -3834 ~ -9686 to switch:game -3838 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 35 at @s in switch:game run particle cloud -3831 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 35 at @s run clone from minecraft:overworld -3833 ~ -10000 -3829 ~ -9686 to switch:game -3833 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 36 at @s in switch:game run particle cloud -3826 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 36 at @s run clone from minecraft:overworld -3828 ~ -10000 -3824 ~ -9686 to switch:game -3828 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 37 at @s in switch:game run particle cloud -3822 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 37 at @s run clone from minecraft:overworld -3823 ~ -10000 -3820 ~ -9686 to switch:game -3823 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 38 at @s in switch:game run particle cloud -3817 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 38 at @s run clone from minecraft:overworld -3819 ~ -10000 -3815 ~ -9686 to switch:game -3819 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 39 at @s in switch:game run particle cloud -3812 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 39 at @s run clone from minecraft:overworld -3814 ~ -10000 -3810 ~ -9686 to switch:game -3814 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 40 at @s in switch:game run particle cloud -3807 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 40 at @s run clone from minecraft:overworld -3809 ~ -10000 -3805 ~ -9686 to switch:game -3809 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 41 at @s in switch:game run particle cloud -3803 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 41 at @s run clone from minecraft:overworld -3804 ~ -10000 -3801 ~ -9686 to switch:game -3804 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 42 at @s in switch:game run particle cloud -3798 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 42 at @s run clone from minecraft:overworld -3800 ~ -10000 -3796 ~ -9686 to switch:game -3800 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 43 at @s in switch:game run particle cloud -3793 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 43 at @s run clone from minecraft:overworld -3795 ~ -10000 -3791 ~ -9686 to switch:game -3795 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 44 at @s in switch:game run particle cloud -3788 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 44 at @s run clone from minecraft:overworld -3790 ~ -10000 -3786 ~ -9686 to switch:game -3790 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 45 at @s in switch:game run particle cloud -3784 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 45 at @s run clone from minecraft:overworld -3785 ~ -10000 -3782 ~ -9686 to switch:game -3785 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 46 at @s in switch:game run particle cloud -3779 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 46 at @s run clone from minecraft:overworld -3781 ~ -10000 -3777 ~ -9686 to switch:game -3781 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 47 at @s in switch:game run particle cloud -3774 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 47 at @s run clone from minecraft:overworld -3776 ~ -10000 -3772 ~ -9686 to switch:game -3776 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 48 at @s in switch:game run particle cloud -3769 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 48 at @s run clone from minecraft:overworld -3771 ~ -10000 -3767 ~ -9686 to switch:game -3771 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 49 at @s in switch:game run particle cloud -3764 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 49 at @s run clone from minecraft:overworld -3766 ~ -10000 -3762 ~ -9686 to switch:game -3766 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 50 at @s in switch:game run particle cloud -3760 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 50 at @s run clone from minecraft:overworld -3761 ~ -10000 -3758 ~ -9686 to switch:game -3761 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 51 at @s in switch:game run particle cloud -3755 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 51 at @s run clone from minecraft:overworld -3757 ~ -10000 -3753 ~ -9686 to switch:game -3757 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 52 at @s in switch:game run particle cloud -3750 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 52 at @s run clone from minecraft:overworld -3752 ~ -10000 -3748 ~ -9686 to switch:game -3752 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 53 at @s in switch:game run particle cloud -3745 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 53 at @s run clone from minecraft:overworld -3747 ~ -10000 -3743 ~ -9686 to switch:game -3747 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 54 at @s in switch:game run particle cloud -3741 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 54 at @s run clone from minecraft:overworld -3742 ~ -10000 -3739 ~ -9686 to switch:game -3742 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 55 at @s in switch:game run particle cloud -3736 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 55 at @s run clone from minecraft:overworld -3738 ~ -10000 -3734 ~ -9686 to switch:game -3738 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 56 at @s in switch:game run particle cloud -3731 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 56 at @s run clone from minecraft:overworld -3733 ~ -10000 -3729 ~ -9686 to switch:game -3733 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 57 at @s in switch:game run particle cloud -3726 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 57 at @s run clone from minecraft:overworld -3728 ~ -10000 -3724 ~ -9686 to switch:game -3728 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 58 at @s in switch:game run particle cloud -3722 ~0.5 -9843 1 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 58 at @s run clone from minecraft:overworld -3723 ~ -10000 -3720 ~ -9686 to switch:game -3723 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 59 at @s in switch:game run particle cloud -3717 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 59 at @s run clone from minecraft:overworld -3719 ~ -10000 -3715 ~ -9686 to switch:game -3719 ~0 -10000 strict replace force

execute if score #rg_stardust_pvp_zone_mod switch.data matches 60 at @s in switch:game run particle cloud -3712 ~0.5 -9843 2 0 78 0 250 force
execute if score #rg_stardust_pvp_zone_mod switch.data matches 60 at @s run clone from minecraft:overworld -3714 ~ -10000 -3709 ~ -9686 to switch:game -3714 ~0 -10000 strict replace force

scoreboard players add #rg_stardust_pvp_zone_mod switch.data 1
execute if score #rg_stardust_pvp_zone_mod switch.data matches 61 in switch:game run kill @e[type=item,x=-3854,y=100,z=-9843,distance=..1000]
execute if score #rg_stardust_pvp_zone_mod switch.data matches 61 run scoreboard players add #rg_stardust_pvp_zone_y switch.data 1
execute if score #rg_stardust_pvp_zone_mod switch.data matches 61 run scoreboard players set #rg_stardust_pvp_zone_mod switch.data 0

kill @s

