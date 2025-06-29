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

- `free -h `  free displays the total, used, and free memory (RAM and swap) in the system.
The -h flag shows the values in a human-readable format (e.g., MB, GB).cat /proc/meminfo
- or `cat /proc/meminfo`

**Notes:**
- Always back up data before modifying partitions or filesystems.
- Use `lsblk` and `blkid` to identify devices before formatting or mounting.
- Mount points must exist as directories before mounting.
- Unmount devices before removing them to avoid data loss.


## Understanding Boot Process
----- 

### What happen when we turn on our machine ?

> 1- POST  check minimal hardware required to boot. 
> 2- BIOS find the bootable devices and compare it with settings.
> 3- Load IPL that excute Boot Loader. 
> 4- Start Boot Loader (Grub For Linux).
> 5- Boot Loader Load Kernel.
> 6- Kernel start Systemd.
> 7- Systemd calls daemons.

In a simple form ..
![[Pasted image 20220820192605.png]]

### **1. BIOS**

BIOS stands for Basic Input/Output System. In simple terms, the BIOS loads and executes the Master Boot Record (MBR) boot loader.

When you first turn on your computer, the BIOS first performs some integrity checks of the HDD or SSD.

Then, the BIOS searches for, loads, and executes the boot loader program, which can be found in the Master Boot Record (MBR).
### **2. MBR**

MBR stands for Master Boot Record, and is responsible for loading and executing the GRUB boot loader.

The MBR is located in the 1st sector of the bootable disk, which is typically  /dev/hda , or /dev/sda , depending on your hardware. The MBR also contains information about GRUB

Boot Loader consists of 2 stages, First located at MBR & Second at /boot


### 3. GRUB

The GRUB splash screen is often the first thing you see when you boot your computer. It has a simple menu where you can select some options. If you have multiple kernel images installed, you can use your keyboard to select the one you want your system to boot with. By default, the latest kernel image is selected.

The splash screen will wait a few seconds for you to select and option. If you don't, it will load the default kernel image.

In many systems you can find the GRUB configuration file at  /boot/grub/grub.conf or /etc/grub.conf

### **4. Kernel**

The kernel is often referred to as the core of any operating system, Linux included. It has complete control over everything in your system.

In this stage of the boot process, the kernel that was selected by GRUB first mounts the root file system that's specified in the  grub.conf file. Then it executes the /sbin/init program (systemd) , which is always the first program to be executed. You can confirm this with its process id (PID), which should always be 1.

The kernel then establishes a temporary root file system using Initial RAM Disk (initrd) until the real file system is mounted.

First mount / with RO Permissions then if there is no corruption, remount It with RW Permissions.

### 5. Systemd

At this point, your system executes runlevel programs. At one point it would look for an init file, usually found at /etc/systemd to decide the Linux run level.

## Understanding systemd
______

### Difference between init & systemd
 
	           init                                       systemd             
	- Series process                         - Parallel process      
	- Means (Process by process)             - Means(all processes start at same time)         
	- Slow                                   - Run system faster than init        
	- Every service has init script          - Every service has unit file var=val    
	- Difficult at troubleshotting           - Eaiser at troubleshotting        
	- Has more than command for every task   - Has systemctl for any task

Systemd combatable with init How? 

>If there is any service using init -->  systemd will call init and run the init script for this service

	 systemd   --->     init     --->  run_service


### Let's Practice
--- 

 - To know status of any service using systemd
``` 
systemctl status serviceName
```

>ex : systemctl status crond 

- To know status of any service using init
 ```
 service serviceName status 
 ```

> ex : service crond status 


- We have two important meanings (active , enabled) (inactive ,disabled) 
	Active means that process is running now 
	Enabled means that the process will run when we boot up our machine


- To start any service using systemd 
``` 
systemctl start serviceName
```

- To start any service using init 
 ```
 service serviceName start 
 ```

- To stop any service using systemd
```
systemctl stop serviceName 
```

- To stop any service using init 
 ```
 service serviceName stop  
```

- To enable any service using systemd
 ``` 
systemctl enable serviceName
```

- To enable any service using init
 ``` 
chkconfig serviceName on
```

- To disable any service using systemd
 ``` 
systemctl disable serviceName
```

- To disable any service using init
 ``` 
chkconfig serviceName off 
```

- To check status of any service enabled or not 
 ``` 
systemctl is-enabled serviceName
```

- To check status of any service Active or not
 ``` 
systemctl is-active serviceName
```

- If we have two services have the same usage and we want to use one of them only and stop the other service without any future mistakes ,we should mask it. 
```
systemctl mask serviceName 
```

- We can not start any service masked without unmasking it first
```
systemctl unmask serviceName 
```

- To restart any service 
```
systemctl restart serviceName 
```

- To make any service reread its configrations files
```
systemctl reload serviceName
```


### Systemd targets && Init runlevel

init target's name is runlevel
init has 7 runlevels from 0 to 6
runlevel 0 --> poweroff
runlevel 1 --> single user mode (troubleshotting )
runlevel 2 --> multi user mode without gui & nfs 
runlevel 3 --> tty only (multi user mode without gui) --> servermode
runlevel 4 --> unused
runlevel 5 --> multi user mode with gui 
runlevel 6 --> reboot
![[Pasted image 20230325171928.png]]
- To run any runlevel just type 
```
init Or telinit
```

Systemd targets
- multiuser.taget (include init 2,3)
- graphical.target (include init 5)
- rescue.target (inculde init 1)
- reboot (init 6)
- poweroff (init 0)
![[Pasted image 20230325172131.png]]

- To know which default target when boot up 
```
systemctl get-default
```

- To change default target when boot up 
```
systemctl set-default targetName 
```

- To know which default target using init commands
```
runlevel 
```

- To swich target without reboot machine 
```
systemctl isolate targetName
```

________ 

- How can systemd enable or disable its services?
	First you have to know that the configration files are saved on /etc/systemd. 
	To enable service --> systemd take a softlink from /user/lib/sytemd & put it to /etc/systemd.
	& To disable it just remove this softlink. 

- To list service units and its status
```
systemctl list-units
```

- How can init enable or disable its services?
	If init wants to enable service it puts " S " before service -- ex: S01ssh,S03apatche
	& To disable it it puts " K " before it -- ex:K02ssh
	S for start & K for kill
	01 ,02, 03, ..... represent sequence of starting process

## Grub Boot Loader
_____
- What is the difference between GPT & MBR ?

		MBR                                                              GPT 
		Called MSDOS,LBA (Logical Block Addressing)         Called GUID,EFI,UEFI 
		32-bit sector addresses                             64-bit sector addresses
		4 partitions per disk Supports                      up to 128 partitions per disk 
		64Byte Partiotin Table                              depends on the size of
		.                                                   the disk it is being used on 

> MBR volume is 512 Byte ( 64B Partition Table & 446B Boot Loader & 2B Magic Number) 

![[Pasted image 20230326152637.png]]



Note :
>	The names of (sda, sdb, hda, vda) named by kernel but when we boot up our machine
>	grup loaded before kernel so the first disk shown by grub is hd0 and the second hd1,...etc 
>	The fisrt partion shown by grub is named msdos1 , the second msdos2 ,.... etc
>	If the grub is installed on GPT(GUID,EFI,UEFI) the names of harddisks is (hd0,gpt1),(hd0,gpt2),....etc



> 	To convert disk from MBR to GPT or from GPT to MBR we must reset the hard disk to raw space (acutally there are programs can make this conversion without data loss but the mentioned way is the correctest )

- How Can i reset Boot Loader Configrations?
>First we must generate the grup configration then save it at /boot/grub2/grub2.cfg

- To generate the grup configration & pass it to /boot/grub2/grub2.cfg
```
grub2-mkconfig -o /boot/grub2/grub2.cfg
```

- if we want to save configration of grub we should edit 
>**/etc/sysconfig/grub** then **regenerate the grub config**  
_____________
### Resetting root password

For security 
-------> SElinux : every file named by labels & to list it use Z
```
 ls -lZ /etc/passwd 
```

Note :
> Recovery mode doesn't support SElinux so when we reset password we must regenerate labels

- **How can we reset root password?**

> From menuentery we press " e " for edit then type rd.break after kernel row
> to take root permessions then "CTRL + x" to start 
> you will find that the kernel has / like root and root mounted on /sysroot with ro permission
> so we must remount root with rw permission then change root file form memory to /sysroot/
> then regenerate label
 
to switch from / kernel to root with rw permission just type 
``` 
mount -o remount,rw /sysroot/
```
to change to root just type
```
chroot /sysroot/
```
and to make lablel to it just type
```
touch /.autorelabel
```
----- 

## disable Ctrl-alt-del.target (used to reboot)
to disable it we must mask it  
```
systemctl mask ctrl-alt-del.target
```
and make daemon reload (used if i made an eddition on targets)
```
systemctl daemon-reload
```
----- 
Note :
> systemd first read the configration form /etc/systemd & if not found read it from /usr/lib/systemd


## configure network
----

- To list the ip address of machine
```
ip addr show  .... can be shorted to ip a s
```

```
ifconfig
```

>the loop back usage is Tcp/ip implementation is exsited (127.0.0.1)

- to stop any interface
```
ifdown interfaceName
```
- To enable it again 
```
ifup interfaceName
```

- The utility we use in network manger 
```
nmcli
```
- To show the profile connections
```
nmcli connection show 
```
- To delete the profile connection
```
nmcli connection delete
```
- To add new profile 
```
nmcli connection add con-name connectionName ifName interfaceName type connectionType autoconnect yes or no 
```
- To modify connection 
```
nmcli connection modify connectionName option 
```
- To modify ip4
```
nmcli connection modify ipv4.method manual ipv4.addresses ipAddress ipv4.gateway gatway ipv4.dns dns 
```
- To deactivate connection
```
nmcli connection down
```
- To activate connection
``` 
nmcli connection up 
```
- The configration of network saved on 
```
/etc/sysconfig/network-scripts/ifcfg-work
```

- To show the status of physical interface 
``` mii-tool interfaceName ```
``` ethtool interfaceName ``` 
- To create link local  ipv6 from mac adderess
we have mac address 00:d1:97:f4:90:49
we add fe80 at the beginning and fffe at the middle and the rest : :
so we have fe80: : d1:97ff:fef4:9049
then we must toggle the 7th bit of 00d1
so the link local will be 
fe80: : d3:97ff:fef4:9049
sitelocal and linklocal can not connect to internet but sitelocal is routable 
- To modify linklocal to static ipv6
``` nmcli connection modify ipv6.addresses 'ipv6' ```
``` nmcli connection modify ipv6.method manual ```

## Network-Tshoot
we will follow some steps 
-  list all interfaces
``` ifconfig -a ```
- check physical connectivity
``` mii-tool interfaceName ```
- check ips 
``` ifconfig | grep inet ```
- check netmask
> any subnet /32 has one host so can not see another device & we can use this command
 
``` route -n ```
- To add route 
``` ip route add ip/subnet via ip ```
- To add default gw
``` route add defalut gw &gw ```
- how to access resolving procecc
``` /etc/resolv.conf & add DNSs ```
- To resolve it manually with out using DNS
``` /etc/hosts --> ip and its names ```
the machine first search /etc/hosts then search /etc/resolv.conf
due to /etc/nsswitch.conf configration 

- Nic teaming


## RAID
**redundant array of independent disks** (HW) or **redundant array of inexpensive disks** (SW)
- To create array 
``` mdadm ```
## LVM
Logical Volume Manager 
How to craete LVM ?   
- first you covert your physical partion to physical volume
``` pvcreate /dev/sd... /dev/sd... ....```
- To display the status of volumes 
``` pvs or pvdisplay ```
- Then you create volume group 
``` vgcreate /dev/sd... /dev/sd...```
- To display the status of volume group 
``` vgs or vgdisplay ```
- To create logical volume 
``` lvcreate --size volumeSize --name volumeName volumeGroup ```
- To show backup
``` less /etc/lvm/backup/volumeGroup ```
- To remove logical volume 
``` lvremove /dev/volumeGroup/logicalVolume ```
- To remove volume group
``` vgremove /dev/volumeGroup ```
- To covert physical volume to physical partition 
``` pvremove /dev/sd.. /dev/sd.. ```


>Every logical volume consist of logical extent with a specific size , defalut extent size = 4MB

- To extend LVM 
``` lvextend --size extendedSize Dev ```
& must update fileSytem 
``` resize2fs /dev/... ```
- To shrink LVM we must unmount dev first then check fileSystem then reduce fileSystem then reduce logical volume
``` umonut /mountpoint ```
`` e2fsck -f mountPoint ```
``` resize2fs /dev/... wantedVolume ```
``` lvreduce --size sizeReduced /dev/... ``` 
```mount mountPoint ```
> when we create LVM itś default writing is linear so to make it  strips we shoud add -i NumberOfStrips to the command lvcreate
- We can compine between RAID and LVM 
- To create snapshot
``` lvcreate --size snapSize --name snapName --snapshot volumeSnaped ```
## SWAP 
by file 
by partition --> LV 
$ 93879622
## quota 
mount --> support quota 
enable quota 
quota  db 
``` mount -o usrquota,grpquota /dev/... .....```
/etc/fstab configration
/dev/mapper/vg-oracle           /root/oracle            ext4    defaults,usrquota,grpquota 0 0
quotaon /mountPoint 
quotacheck -cvug to create  quota db 
edquota -u userName 
repqutoa to list quota state
quotaoff /mountPoint
