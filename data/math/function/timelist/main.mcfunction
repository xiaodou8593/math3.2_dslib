#math:timelist/main
# 事件队列主程序

# 循环运行
schedule function math:timelist/main 1t replace

# 忽略无任务
execute unless data storage math:io timelist[0] run return run scoreboard players add timelist_timer int 1

# 查询队首任务时间
execute store result score sstemp_cmp int run data get storage math:io timelist[0].trigger_time
scoreboard players operation sstemp_cmp int -= timelist_timer int
execute if score sstemp_cmp int matches ..0 run function math:timelist/run_tasks

# 时间滚动
scoreboard players add timelist_timer int 1