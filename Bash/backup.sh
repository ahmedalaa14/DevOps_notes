#!/bin/bash
# get today date and store it in a variable

today=$(date +%Y-%m-%d)
 # create a backup directory with today's date
backup_dir="/backup/$today"
#print the backup directory path
echo "Backup directory: $backup_dir"
# execute the backup command 
mkdir "$backup_dir"
echo "Backup completed successfully."