#!/bin/bash

LOGFILE="/var/log/file_management.log"

create_dir()
{
    read -p "Enter the full path of the directory to create:" dirpath

    if [ -d "$dirpath"]; then
        echo " Directory $dirpath already exists." | tee -a $LOGFILE
    else
        mkdir -p $dirpath
        if [ $? -eq 0 ]; then
            echo "Directory $dirpath created successfully." | tee -a $LOGFILE
        else
            echo "Failed to create directory $dirpath." | tee -a $LOGFILE
        fi
    fi
}

set_permissions()
{
    read -p "Enter the full path of the directory or file :" dirpath
     if [ ! -e "$dirpath" ]; then
        echo "File or directory $dirpath does not exist." | tee -a $LOGFILE
    else
        read -p "Enter the permissions (e.g., 755): " permissions
        chmod $permissions $dirpath
        if [ $? -eq 0 ]; then
            echo "Permissions $permissions set successfully for $dirpath." | tee -a $LOGFILE
        else
            echo "Failed to set permissions $permissions." | tee -a $LOGFILE
        fi
    fi
}

check_disk_usage()
{
    echo "Disk usage:" | tee -a $LOGFILE
    df -h | tee -a $LOGFILE
}

while true; do 

    echo "File Management Menu:"
    echo "1. Create directory"
    echo "2. Set permissions"
    echo "3. Check disk usage"
    echo "4. Exit" 
    
    read -p "Choose an option : " option

    case $option in
        1) create_dir ;;
        2) set_permissions ;;
        3) check_disk_usage ;;
        4) echo "Exiting" ; exit 0 ;;
        *) echo "Invalid option. Please try again." ;;
    esac
done