#!/bin/bash

LOGFILE="/var/log/group_management.log"

add_group()
{
    read -p "Enter the group name to add: " groupname
    if getent group $groupname &>/dev/null ; then
        echo "Group $groupname already exists." | tee -a $LOGFILE
    else
        groupadd $groupname 
        if [ $? -eq 0 ]; then
            echo "Group $groupname added successfully." | tee -a $LOGFILE
        else
            echo "Failed to add group $groupname" | tee -a $LOGFILE
        fi
    fi
}

delete_group()
{
    read -p "Enter the group name to delete: " groupname
    if getent group $groupname &>/dev/null ; then
        groupdel "$groupname"
        if [ $? -eq 0 ]; then
            echo "Group $groupname deleted successfully." | tee -a $LOGFILE
        else
            echo "Failed to delete group $groupname" | tee -a $LOGFILE
        fi
    else
        echo "Group $groupname does not exist." | tee -a $LOGFILE
    fi
}

list_groups()
{
    echo "List of last 5 groups:" | tee -a $LOGFILE
    cut -d: -f1 /etc/group | tail -5 | tee -a $LOGFILE
}

while true; do

    echo "Group Management Menu : " 
    echo "1. Add group" 
    echo "2. Delete group"
    echo "3. List groups"
    echo "4. Exit" 
    read -p "Choose an option: " option

    case $option in 
      1) add_group ;;
      2) delete_group ;;
      3) list_groups ;;
      4) echo "Exiting" ; exit 0 ;;
      *) echo "Invalid option. Please try again." ;;
    esac

done