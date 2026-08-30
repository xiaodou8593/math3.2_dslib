#math:timelist/task/_run
# 执行任务
# 需要传入世界实体为执行者

data modify entity @s Pos set from storage math:io run_pos
data modify entity 0-0-0-0-1 Thrower set from storage math:io run_uuid
execute at @s as 0-0-0-0-1 on origin run function math:timelist/task/run_command with storage math:io {}

# 坐标安全
tp @s 0 0 0