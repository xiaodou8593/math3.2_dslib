#math:timelist/test/run

function math:timelist/init
function math:timelist/_start

# 生成测试实体
tag @e[tag=test] remove test
summon marker 0 0 0 {Tags:["test"],CustomName:"A"}
summon marker 0 0 0 {Tags:["test"],CustomName:"B"}
summon marker 0 0 0 {Tags:["test"],CustomName:"C"}
summon marker 0 0 0 {Tags:["test"],CustomName:"D"}
summon marker 0 0 0 {Tags:["test"],CustomName:"E"}

# 正确输出顺序：ADBCE

function math:timelist/task/_default
scoreboard players add trigger_time int 80
data modify storage math:io run_command set value "function math:timelist/test/callback"
execute as @e[tag=test,name="C",limit=1] run function math:timelist/task/_set_as
function math:timelist/_append_task

function math:timelist/task/_default
scoreboard players add trigger_time int 100
data modify storage math:io run_command set value "function math:timelist/test/end"
execute as @e[tag=test,name="E",limit=1] run function math:timelist/task/_set_as
function math:timelist/_append_task

function math:timelist/task/_default
scoreboard players add trigger_time int 40
data modify storage math:io run_command set value "function math:timelist/test/callback"
execute as @e[tag=test,name="D",limit=1] run function math:timelist/task/_set_as
function math:timelist/_append_task

function math:timelist/task/_default
scoreboard players add trigger_time int 20
data modify storage math:io run_command set value "function math:timelist/test/callback"
execute as @e[tag=test,name="A",limit=1] run function math:timelist/task/_set_as
function math:timelist/_append_task

function math:timelist/task/_default
scoreboard players add trigger_time int 60
data modify storage math:io run_command set value "function math:timelist/test/callback"
execute as @e[tag=test,name="B",limit=1] run function math:timelist/task/_set_as
function math:timelist/_append_task