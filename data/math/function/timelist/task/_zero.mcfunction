#math:timelist/task/_zero
# 把临时对象的全部数据置0

scoreboard players set trigger_time int 0
data modify storage math:io run_command set value ""
data modify storage math:io run_uuid set value 0
data modify storage math:io run_pos set value []
data modify storage math:io run_data set value {}