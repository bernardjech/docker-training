# chroot

The following example was tested on x86 Debian 13 Linux distribution. If you have a different Linux distribution, different version, or a different architecture, the example may not work correctly.

- Create a new root directory structure. Copy the bash binary and requisite libraries into the newly created directories.
```
mkdir -p new-root/{bin,lib64,lib/x86_64-linux-gnu}
cp /bin/bash new-root/bin
cp /lib64/ld-linux-x86-64.so.2 new-root/lib64
cp /lib/x86_64-linux-gnu/{libc.so.6,libtinfo.so.6} new-root/lib/x86_64-linux-gnu
```
- Start a new bash in a chroot environment:
```
sudo chroot new-root /bin/bash
```
- In the new bash shell run:
```
echo *
```
- You should see the following output:
```
bin lib lib64
```
