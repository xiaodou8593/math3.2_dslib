#math:timelist/_append_task
# 添加任务到事件队列
# 输入task临时对象

function math:timelist/task/_model

# 获取当前事件队列长度
execute store result score sstemp_len int run data get storage math:io timelist

# 如果为0就直接插入
execute if score sstemp_len int matches 0 run return run data modify storage math:io timelist append from storage math:io result
# 获取当前队尾时间
execute store result score sstemp_cmp int run data get storage math:io timelist[-1].trigger_time
scoreboard players operation sstemp_cmp int -= trigger_time int
# 如果在后就直接插入
execute if score sstemp_cmp int matches ..0 run return run data modify storage math:io timelist append from storage math:io result
# 转动队尾，减分，递归
data modify storage math:io timelist prepend from storage math:io timelist[-1]
data remove storage math:io timelist[-1]
scoreboard players remove sstemp_len int 1
function math:timelist/append_task_loop
# 队尾复原
data modify storage math:io timelist append from storage math:io timelist[0]
data remove storage math:io timelist[0]