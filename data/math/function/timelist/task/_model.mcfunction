#math:timelist/task/_model
# 使用临时对象构建数据模板
# 输出数据模板storage math:io result

data modify storage math:io result set value {trigger_time:0, run_command:"", run_uuid:0, run_pos:[], run_data:{}}

execute store result storage math:io result.trigger_time int 1 run scoreboard players get trigger_time int
data modify storage math:io result.run_command set from storage math:io run_command
data modify storage math:io result.run_uuid set from storage math:io run_uuid
data modify storage math:io result.run_pos set from storage math:io run_pos
data modify storage math:io result.run_data set from storage math:io run_data