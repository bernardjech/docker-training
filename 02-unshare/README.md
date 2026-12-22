# unshare

## New UTS namespace

- Execute the following commands:
```
sudo unshare -u bash
export PS1='\u@$(hostname -s):\w\$'
hostname titanic
```
- Verify in a different terminal the hostname has not changed:
```
hostname
```

## New PID namespace

- Execute the following commands:
```
sudo unshare -fp --mount-proc
sleep 1000 &
ps -ef
```
- Check the actual PIDs in a second terminal:
```
ps -ef
```
