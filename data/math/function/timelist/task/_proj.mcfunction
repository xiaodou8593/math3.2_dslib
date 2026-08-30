#math:timelist/task/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage math:io input

execute store result score trigger_time int run data get storage math:io input.trigger_time
data modify storage math:io run_command set from storage math:io input.run_command
data modify storage math:io run_uuid set from storage math:io input.run_uuid
data modify storage math:io run_pos set from storage math:io input.run_pos
data modify storage math:io run_data set from storage math:io input.run_data