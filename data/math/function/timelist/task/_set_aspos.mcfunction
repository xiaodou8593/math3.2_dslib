#math:timelist/task/_set_aspos
# 设置任务执行者为执行实体
# 设置任务执行坐标为执行坐标
# 传入实体为执行者

data modify storage math:io run_uuid set from entity @s UUID
tp 0-0-0-0-0 ~ ~ ~
data modify storage math:io run_pos set from entity 0-0-0-0-0 Pos
tp 0-0-0-0-0 0 0 0