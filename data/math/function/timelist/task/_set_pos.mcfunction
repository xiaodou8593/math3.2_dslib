#math:timelist/task/_set_pos
# 设置任务执行坐标为执行坐标
# 传入世界实体为执行者

tp @s ~ ~ ~
data modify storage math:io run_pos set from entity @s Pos

# 坐标安全
tp @s 0 0 0