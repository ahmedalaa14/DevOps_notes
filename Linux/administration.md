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