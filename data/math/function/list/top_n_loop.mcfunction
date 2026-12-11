#math:list/top_n_loop
# math:list/_top_n调用

data remove storage math:io list[-1]
scoreboard players remove ssloop int 1
execute if score ssloop int matches 1.. run function math:list/top_n_loop