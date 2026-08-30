#math:timelist/_cmp_time
# 比较输入时间与事件队列当前时间
# 输入<inp,int>
# 输出<res,int> -1:输入时间已过,0:相等,1:输入时间未到

scoreboard players operation res int = timelist_timer int
scoreboard players operation res int -= inp int
scoreboard players operation res int < 1 int
scoreboard players operation res int > -1 int