## Linux

> Useful Books for Revision: https://drive.google.com/drive/folders/150Uh0DmGA4JKevEOzv1IZI0J6LUJPJv-

# File System

![File System](../Images/FileSystem.png)


- /  --> root file system
- root --> > The home directory of the all powerful root user
- home -->  The user’s home directory
- etc -->  contains the Linux configuration files that control when and how programs start up
- mnt --> Where other filesystems are attached or mounted to the file system
- media --> Where CDs and USB devices are usually attached or mounted to the filesystem
- bin --> Where application binaries (the equivalent of executables in Microsoft Windows)
- sbin --> application binaries but for super users only
- lib --> Where you’ll find libraries
- tmp --> temporary files like cash and it removed by reboot or after exact time
- usr --> shared files between all users
- proc --> all information that kernal knows about your system (hardware & sw) read only
- opt --> empty dir used for install & uninstall packages for some application like oracle
- srv --> like opt
- boot --> for kernel and boot loader
- lib --> to access file system

# Users and Groups

- Root User Has ID = 0 (Super User) 
- Regular Users The IDs starts from 1000
- System Users Have IDs between 1 - 999 (System users are accounts created by the system for running services and processes, not for human login. Examples include `daemon`, `bin`, `sys`, `www-data`, etc.)

- The informations about any user are saved in `/etc/passwd`
- The informations about any user password are saved in `/etc/shadow`
- The informations about any group are saved in `/etc/group`
- The informations about any group password are saved in `/etc/gshadow`


- to create new user 
``` 
useradd user 
```

- the user still passive till we create password to it
```
passwd user 
```

- to create new group 
```
groupadd groupname
```


- To change the primary group of user 
```
 useradd -g groupname username
```

- To add user to more than group 
```
usermod -G groupname username
```

- To add user to more than secondary group 
```
usermod -a -G groupname username
```

- To delete any user 
```
userdel -r 
```

# Permisssions

- notes for permisssions numeric method ( read -> 4  ,  write -> 2  , excute -> 1)
> Defualt permissions for file is 666  
> Defualt permissions for directory is 777

- we have two methods to work with permissions (sympolic & numeric)

- sympolic method                                                                                                                  
user  ------------    group    ------------- other                                                                             
rwx   ------------    rwx      ------------- rwx                                                                                                          
3 bit ------------   3 bit     ------------- bit       

> the probability of  permissions is [read, write, excute ] 
we consider that we want 9 bit only to represent the permissions but acutally we want 10 bit 1 for the type of the file  (it will be exist at the first of permissions like drwx) + 9 of permissions

- Types of files

> normal file --> _
> dir --> d
> block dev --> b like disk
> char dev --> c like keyboard & tty
> link file --> l like shortcut in windows

- To add or remove a permession to [u , g ,o]
```
chmod u | g | o +(-)r | w | x file name
```
- we can compine between commands like 
 ```
chmod ugo+x,u-r,o-w file name 
```
- To change the persmssion to a dir and it's content 
```
chmod -R +x dirName
```

what is the meaning of rwx to (File, Dir)                     
r ---------------------- w-------------------- x

File------------------- File ------------------ File

[ls]-------------- [edit|delete] -------------- [run]

Dir-------------------- Dir ------------------- Dir

[ls] --------------- [add|delete]------------ [cd | ls -l]


To change the ownership of Dir 
> chown user:group Dir  ....................... change the user & group

> chown user Dir             ....................... change the user only

> chown :group               ....................... change the group only

### numeric method
 r --> 4  --------------------- w--> 2  ---------------------- x --> 1                                                                     
 rwx =7 --------------------- rw=6   ----------------------- rx=5                                                         
 
 ex :
 ```
chmod 755 file1 = chmod u+rwx,go=rx file1
```

 > if we wanna remove the permession we write 0 like 700 or 650
 we can use setting permession [=] to short the command --> (go=rx) =(g+rx,o+rx)

## Redirection
 >the sequence of any process is 
(0) input  -------------> processing----------->  (1)output                                                                                               
                       ------------------------>   (2) Error 

- the normal input method is from keyboard 
- the normal output method is the screen 
>redirection helps me through the automation scripts and save results & errors

- we represent input by < | 0< & output > | 1> & error 2>
- if we use one sympol > or < we overwrite the previous saves so to compine between more than one we use two symopol << for input or >> for output                       

## Inodes & Filesystem
### Anatomy of a Disk

>Hard disks can be subdivided into partitions, essentially making multiple block devices. Recall such examples as, /dev/sda1 and /dev/sda2, /dev/sda is the whole disk, but /dev/sda1 is the first partition on that disk. Partitions are extremely useful for separating data and if you need a certain filesystem, you can easily create a partition instead of making the entire disk one filesystem type.

**Partition Table**

>Every disk will have a partition table, this table tells the system how the disk is partitioned. This table tells you where partitions begin and end, which partitions are bootable, what sectors of the disk are allocated to what partition, etc. There are two main partition table schemes used, Master Boot Record (MBR) and GUID Partition Table (GPT).

**Partition**

>Disks are comprised of partitions that help us organize our data. You can have multiple partitions on a disk and they can't overlap each other. If there is space that is not allocated to a partition, then it is known as free space. The types of partitions depend on your partition table.

### Filesystem Types

>There are many different filesystem implementations available. Some are faster than others, some support larger capacity storage and others only work on smaller capacity storage. Different filesystems have different ways of organizing their data and we'll go into detail about what types of filesystems there are. Since there are so many different implementations available, applications need a way to deal with the different operations. So there is something called the Virtual File System (VFS) abstraction layer. It is a layer between applications and the different filesystem types, so no matter what filesystem you have, your applications will be able to work with it.
>You can have many filesystem on your disks, depending on how they are partitioned.

**Common Desktop Filesystem Types**

>-   ext4 - This is the most current version of the native Linux filesystems. It is compatible with the older ext2 and ext3 versions. It supports disk volumes up to 1 exabyte and file sizes up to 16 terabytes and much more. It is the standard choice for Linux filesystems.
>-   Btrfs - "Better or Butter FS" it is a new filesystem for Linux that comes with snapshots, incremental backups, performance increase and much more. It is widely available, but not quite stable and compatible yet.
>-   XFS - High performance journaling file system, great for a system with large files such as a media server.
>-   NTFS and FAT - Windows filesystems
>-   HFS+ - Macintosh filesystem

**What is an inode?**

>An inode (index node) is an entry in this table and there is one for every file. It describes everything about the file, such as:

-   File type - regular file, directory, character device, etc
-   Owner
-   Group
-   Access permissions
-   Timestamps - mtime (time of last file modification), ctime (time of last attribute change), atime (time of last access)
-   Number of hardlinks to the file
-   Size of the file
-   Number of blocks allocated to the file
-   Pointers to the data blocks of the file - most important!

>Basically inodes store everything about the file, except the filename and the file itself!



**When are inodes created?**

>When a filesystem is created, space for inodes is allocated as well. There are algorithms that take place to determine how much inode space you need depending on the volume of the disk and more.

**Soft Link (Symbolic Link) vs Hard Link**

- **Soft Link (Symbolic Link):**
  - A soft link is like a shortcut or reference to another file.
  - It points to the filename, not the actual data on disk.
  - If the original file is deleted, the soft link becomes broken (dangling link).
  - Can link to directories as well as files.
  - Created with: `ln -s target link_name`

- **Hard Link:**
  - A hard link is an additional directory entry for an existing file.
  - Both the original file and the hard link point to the same inode (same data on disk).
  - If the original file is deleted, the data remains accessible through the hard link.
  - Cannot link to directories (to prevent loops) and cannot span different filesystems.
  - Created with: `ln target link_name`

> **Note:**  
> - Use `ls -li` to see inode numbers and distinguish between hard and soft links.  
> - The number of hard links to a file is shown in the link count column of `ls -l`.


## Process management

- to list the current running  process from the current terminal
```
ps 
```

- to list the current running process from all terminal
```
ps a
```

- to list the all running process from all terminal 
```
ps aux
```
-
to stop any process
 ```
kill process ID
```

- to list all signals can be send
```
kill -l
```

- to list PID & PPID 
```
ps -ef 
```

- to list processes as a tree
```
pstree
```

- to search process ID by it's name
```
pgrep processName
```

- to kill by using process name 
```
pkill process name
```

- to run an application from terminal as a background process
```
applicationName &
```

- to list applications running on background 
```
jops
```
`
- to return the process to the shell | full ground 
```
fg %ProcessNumber 
```

- to pause any process 
```
Ctrl + Z
```

- to return the process to the background first pause it 
```
bg %ProcessNumber
```

- to show the real time to a process 
```
top --> we can kill process from it by writing k and enter it's parameters
```

- Nice value determine the periority of the process from 19 (lowest) to -20 (highest)
  it's Normal value is 0 & to assign the periority
```
nice -n periorityValue processName
```

- to change the periority of a working process 
```
renice -n periorityValue processID

```
## Networking

- `ip addr show` — Displays IP addresses and all the network interfaces
- `ip address add 192.168.0.1/24 dev eth0` — Assigns IP address 192.168.0.1 to interface eth0
- `ifconfig` — Displays IP addresses of all network interfaces
- `ping host` — Sends an ICMP echo request to test connectivity to a server or PC
- `whois domain` — Retrieves information about a domain name
- `dig domain` — Retrieves DNS information about the domain
- `dig -x host` — Performs reverse DNS lookup on a domain or IP
- `host google.com` — Performs an IP lookup for the domain name
- `hostname -i` — Displays local IP address
- `wget file_name` — Downloads a file from an online source
- `netstat -lntp` — Displays all active listening ports
- `netstat` — Displays network connections, routing tables, interface statistics, masquerade connections, and multicast memberships


## Storage Management

- `lsblk`  
  Lists information about all available or the specified block devices (disks and partitions).  
  **Example:**  
  ```
  lsblk
  ```

- `blkid`  
  Prints block device attributes, such as filesystem type and UUID.  
  **Example:**  
  ```
  blkid
  ```

- `df -h`  
  Shows disk space usage of all mounted filesystems in human-readable format.  
  **Example:**  
  ```
  df -h
  ```

- `df -i`  
  Displays inode usage for all mounted filesystems.  
  **Example:**  
  ```
  df -i
  ```

- `du -sh /path/to/dir`  
  Shows the total disk usage of a directory in human-readable format.  
  **Example:**  
  ```
  du -sh /var/log
  ```

- `fdisk -l`  
  Lists all partitions and details on all disks. Used for MBR partition tables.  
  **Example:**  
  ```
  sudo fdisk -l
  ```

- `parted -l`  
  Lists all partitions and details, supports GPT and MBR.  
  **Example:**  
  ```
  sudo parted -l
  ```

- `mkfs`  
  Creates a filesystem on a device or partition.  
  **Example:**  
  ```
  sudo mkfs.ext4 /dev/sdb1
  ```

- `tune2fs`  
  Adjusts tunable filesystem parameters on ext2/ext3/ext4 filesystems.  
  **Example:**  
  ```
  sudo tune2fs -l /dev/sda1
  ```

- `mount device-path mount-point`  
  Mounts a device or partition to a directory.  
  **Example:**  
  ```
  sudo mount /dev/sdb1 /mnt/data
  ```

- `umount mount-point`  
  Unmounts a mounted filesystem.  
  **Example:**  
  ```
  sudo umount /mnt/data
  ```

- `findmnt`  
  Displays a tree of mounted filesystems or finds a filesystem.  
  **Example:**  
  ```
  findmnt
  ```

- `ls -lh`  
  Lists files and directories with human-readable sizes.  
  **Example:**  
  ```
  ls -lh /var
  ```

- `swapoff -a` / `swapon -a`  
  Disables/enables all swap devices and files.  
  **Example:**  
  ```
  sudo swapon -a
  sudo swapoff -a
  ```

- `mkswap`  
  Sets up a Linux swap area on a device or file.  
  **Example:**  
  ```
  sudo mkswap /dev/sdb2
  ```

- `resize2fs`  
  Resizes ext2/ext3/ext4 filesystems.  
  **Example:**  
  ```
  sudo resize2fs /dev/sda1
  ```

- `dd`  
  Copies and converts files, often used for disk cloning or creating bootable USBs.  
  **Example:**  
  ```
  sudo dd if=/dev/sda of=/dev/sdb bs=4M status=progress
  ```

**Notes:**
- Always back up data before modifying partitions or filesystems.
- Use `lsblk` and `blkid` to identify devices before formatting or mounting.
- Mount points must exist as directories before mounting.
- Unmount devices before removing them to avoid data loss.