#!/bin/bash

var LOGFILE = "/var/log/user_management.log"

add_user(){

read -p "Enter the username to add : " username
if id "$username" &>/dev/null; then

# This line is a common "silent check" used in Bash scripts to determine if a specific user already exists on a Linux system. 
# This is a redirection that sends both standard output (stdout) and standard error (stderr) to /dev/null. /dev/null acts like a "black hole" or "the void"; any data sent there is immediately discarded. This ensures that no text (like "id: 'user': no such user") is printed to your screen while the check is running

    
    echo "User $username already exists." | tee -a $LOGFILE

    # tee command is used for simultaneous logging. It ensures that the output of a script or command is both shown on your screen and saved to a file at the same time.

else
    useradd $username
    if [ $? -eq 0 ]; then
        echo "User $username added successfully." | tee -a $LOGFILE
    else
        echo "Failed to add user $username." | tee -a $LOGFILE
    fi
fi
}

delete_user()
{
    read -p "Enter the username to delete : " username
    if id "$username" &>/dev/null; then
        userdel $username
        echo "User $usernmae deleted successfully." | tee -a $LOGFILE
    else
        echo "User $username does not exist." | tee -a $LOGFILE
    fi
}

list_users()
{
    echo "List of users:" | tee -a $LOGFILE
    cut -d: -f1 /etc/passwd | tee -a $LOGFILE
}



while true; do    
{
    echo "User Management Menu"
    echo "1. Add User"
    echo "2. Delete User"
    echo "3. List Users"
    echo "4. Exit"
    read -p "Choose an option: " option

    case $option in 
        1) add_user ;;
        2) delete_user ;;
        3) list_users ;;
        4) echo "Exiting" ; exit 0 ;;
        *) echo "Invalid option. Please try again." ;;
    esac
done    
}