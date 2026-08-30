#math:test/as_func_run
# math:test/as_func调用

scoreboard players set max int -1
scoreboard players operation max int > @e[tag=stmp_marker] int
return run scoreboard players add max int 1