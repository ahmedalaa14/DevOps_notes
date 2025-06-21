# Linux Commands Cheat Sheet

---

## System Information

- `uname` — Display Linux system information  
- `uname -r` — Display kernel release information  
- `uptime` — Show how long the system has been running  
- `hostname` — Display or set system hostname  
- `hostname -i` — Display the IP address of the hostname  
- `last reboot` — Show system reboot history  
- `date` — Display or set system date  
- `cal` — Display calendar  
- `w` — Show who is logged on and what they are doing  
- `whoami` — Display current username  
- `finger username` — Display information about a user  

---

## Hardware

- `dmesg` — Display kernel ring buffer messages  
- `cat /proc/cpuinfo` — Display CPU information  
- `cat /proc/meminfo` — Display memory information  
- `lshw` — Display detailed hardware information  
- `lsblk` — List block devices  
- `free -m` — Display memory usage in MB  
- `lspci -tv` — Display PCI devices in tree format  
- `lsusb -tv` — Display USB devices in tree format  
- `dmidecode` — Display hardware information from BIOS  

---

## Users

- `id` — Display user and group IDs  
- `last` — Display last logged in users  
- `who` — Display currently logged in users  
- `groupadd admin` — Add a new group named admin  
- `adduser user` — Add a new user  
- `userdel user` — Delete a user  
- `usermod` — Modify user account  

---

## Login

- `ssh user@host` — Securely connect to host as user  
- `ssh -p port_number user@host` — Securely connect to host using a specified port  
- `ssh host` — Securely connect to the system via SSH default port 22  
- `telnet host` — Connect to host via telnet default port 23  

---

## File Transfer

- `scp file1.txt server2:/tmp` — Securely copy file1.txt to server2 in /tmp directory  
- `rsync -a /home/apps/ /backup/` — Synchronize contents in /home/apps directory with /backup directory  

---

## Disk Usage

- `df -h` — Displays free space on mounted systems  
- `df -i` — Displays free inodes on filesystems  
- `fdisk -l` — Shows disk partitions, sizes, and types  
- `du -sh` — Displays disk usage in the current directory in a human-readable format  
- `findmnt` — Displays target mount point for all filesystems  
- `mount device-path mount-point` — Mount a device  

---

## Directory Traverse

- `cd ..` — Move up one level in the directory tree structure  
- `cd` — Change directory to $HOME directory  
- `cd /test` — Change directory to /test directory  

---

## File Permission

- `chmod octal filename` — Change file permissions of the file to octal  
- `chmod 777 /data/test.c` — Set rwx permissions to owner, group and everyone  
- `chmod 755 /data/test.c` — Set rwx to the owner and r_x to group and everyone  
- `chmod 766 /data/test.c` — Sets rwx for owner, rw for group and everyone  
- `chown owner user-file` — Change ownership of the file  
- `chown owner-user: owner-group file_name` — Change owner and group owner of the file  
- `chown owner-user:owner-group-directory` — Change owner and group owner of the directory  

---

## Network

- `ip addr show` — Displays IP addresses and all the network interfaces  
- `ip address add 192.168.0.1/24 dev eth0` — Assigns IP address 192.168.0.1 to interface eth0  
- `ifconfig` — Displays IP addresses of all network interfaces  
- `ping host` — ping command sends an ICMP echo request to establish a connection to server / PC  
- `whois domain` — Retrieves more information about a domain name  
- `dig domain` — Retrieves DNS information about the domain  
- `dig -x host` — Performs reverse lookup on a domain  
- `host google.com` — Performs an IP lookup for the domain name  
- `hostname -i` — Displays local IP address  
- `wget file_name` — Downloads a file from an online source  
- `netstat -lntp` — Displays all active listening ports  
- `netstat`  — Display network connections, routing tables, and network interface statistics.

---

## Process Related

- `ps` — Display currently active processes  
- `ps aux | grep 'telnet'` — Searches for the id of the process 'telnet'  
- `pmap` — Displays memory map of processes  
- `top` — Displays all running processes  
- `kill pid` — Terminates process with a given pid  
- `killall proc` — Kills / Terminates all processes named proc  
- `pkill process-name` — Sends a signal to a process with its name  
- `bg` — Resumes suspended jobs in the background  
- `fg` — Brings suspended jobs to the foreground  
- `fg n` — Brings job n to the foreground  
- `lsof` — Lists files that are open by processes  
- `renice 19 PID` — Makes a process run with very low priority  
- `pgrep firefox` — Find Firefox process ID  
- `pstree` — Visualizing processes in tree model  

---

## File Commands

- `ls -al` — Lists files - both regular & hidden files and their permissions as well  
- `pwd` — Displays the current directory file path  
- `mkdir 'directory_name'` — Creates a new directory  
- `rm file_name` — Removes a file  
- `rm -f filename` — Forcefully removes a file  
- `rm -r directory_name` — Removes a directory recursively  
- `rm -rf directory_name` — Removes a directory forcefully and recursively  
- `cp file1 file2` — Copies the contents of file1 to file2  
- `cp -r dir1 dir2` — Recursively copies dir1 to dir2. dir2 is created if it does not exist  
- `mv file1 file2` — Renames file1 to file2  
- `ln -s /path/to/file_name link_name` — Creates a symbolic link to file_name  
- `touch file_name` — Creates a new file  
- `cat > file_name` — Places standard input into a file  
- `more file_name` — Outputs the contents of a file  
- `head file_name` — Displays the first 10 lines of a file  
- `tail file_name` — Displays the last 10 lines of a file  
- `gpg -c file_name` — Encrypts a file  
- `gpg file_name.gpg` — Decrypts a file  
- `wc` — Prints the number of bytes, words and lines in a file  
- `xargs` — Executes commands from standard input  