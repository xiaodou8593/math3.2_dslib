#math:test/as_func

# 获得10个实体
scoreboard players set inp int 10
function math:marker_pool/_update_pure

execute as @e[tag=stmp_marker] store result score @s int run function math:test/as_func_run
execute as @e[tag=stmp_marker] run tellraw @a ["res: ", {"score":{"name":"@s","objective":"int"}}]

# 清空实体
function math:marker_pool/_clear