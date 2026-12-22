# cgroups

This example demonstrates how to use cgroups to set a memory limit for a program. All steps must be executed as root.

- Create the cgroup "memdemo":
```
mkdir /sys/fs/cgroup/memdemo
```
- Set the memory limit for the "memdemo" cgroup to 100M:
```
echo 104857600 > /sys/fs/cgroup/memdemo/memory.max
```
- Turn off swap:
```
echo 0 > /sys/fs/cgroup/memdemo/memory.swap.max
```
- Add the current process PID to the "memdemo" cgroup:
```
echo $$ > /sys/fs/cgroup/memdemo/cgroup.procs
```
- Exec the program:
```
exec python3 ./memdemo.py
```
- You should see the following output:
```
10 MB
20 MB
30 MB
40 MB
50 MB
60 MB
70 MB
80 MB
90 MB
100 MB
Killed
```
