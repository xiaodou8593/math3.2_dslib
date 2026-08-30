#math:timelist/task/_default
# 设置默认任务模板

scoreboard players operation trigger_time int = timelist_timer int
data modify storage math:io run_command set value ""
data modify storage math:io run_uuid set value [I;0,0,0,0]
data modify storage math:io run_pos set value [0.0d,0.0d,0.0d]
data modify storage math:io run_data set value {}