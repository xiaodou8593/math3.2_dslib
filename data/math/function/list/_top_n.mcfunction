#math:list/_top_n
# 仅保留列表前n项元素
# 输入<inp,int>

scoreboard players operation ssloop int = list_n int
scoreboard players operation ssloop int -= inp int
execute if score ssloop int matches 1.. run function math:list/top_n_loop

scoreboard players operation list_n int < inp int