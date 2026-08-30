#math:test/operation_ques

# 获得10个实体
scoreboard players set inp int 10
function math:marker_pool/_update_pure

scoreboard players set temp int 0
execute as @e[tag=stmp_marker] store result score @s int run scoreboard players add temp int 1
scoreboard players operation @e[tag=stmp_marker] int >< @e[tag=stmp_marker] int
execute as @e[tag=stmp_marker] run tellraw @a ["res: ", {"score":{"name":"@s","objective":"int"}}]

# 清空实体
function math:marker_pool/_clear