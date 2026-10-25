#math:timelist/task/_set_asat
# 设置任务执行者为执行实体
# 设置任务执行坐标为执行实体坐标
# 传入实体为执行者

data modify storage math:io run_uuid set from entity @s UUID
data modify storage math:io run_pos set from entity @s Pos