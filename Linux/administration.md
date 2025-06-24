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

- notes for permisssions numeric method ( read -> 4  ,  write -> 2  , excute -> 1)
> Defualt permissions for file is 666  
> Defualt permissions for directory is 777

