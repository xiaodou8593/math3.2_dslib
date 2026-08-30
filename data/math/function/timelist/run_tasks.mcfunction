#math:timelist/run_tasks
# math:timelist/main调用

# 取出当前任务并执行
data modify storage math:io input set from storage math:io timelist[0]
data remove storage math:io timelist[0]
function math:timelist/task/_proj
execute as 0-0-0-0-0 run function math:timelist/task/_run

# 任务清空
execute unless data storage math:io timelist[0] run return fail
# 查询队首任务时间
execute store result score sstemp_cmp int run data get storage math:io timelist[0].trigger_time
scoreboard players operation sstemp_cmp int -= timelist_timer int
execute if score sstemp_cmp int matches ..0 run function math:timelist/run_tasks