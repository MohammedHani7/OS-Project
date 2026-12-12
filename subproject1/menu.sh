#!/bin/bash
# Script 6: main menu
# usage: ./menu.sh      (shows the menu)
#        ./menu.sh 4    (runs choice 4 directly)

cd "$(dirname "$0")"

run_script() {
    bash "$1"
    if [ $? -eq 0 ]; then
        echo "Done successfully"
    else
        echo "Something went wrong"
    fi
}

do_choice() {
    case $1 in
        1) run_script 1_files.sh ;;
        2) run_script 2_search.sh ;;
        3) run_script 3_permissions.sh ;;
        4) run_script 4_sysinfo.sh ;;
        5) run_script 5_backup.sh ;;
        6) echo "Bye"; exit 0 ;;
        *) echo "Invalid choice" ;;
    esac
}

if [ -n "$1" ]; then
    do_choice "$1"
    exit
fi

while true
do
    echo
    echo "1) Files and directories"
    echo "2) Search and text processing"
    echo "3) Permissions and users"
    echo "4) System information"
    echo "5) Backup"
    echo "6) Exit"
    read -p "Choose: " choice || exit 0
    do_choice "$choice"
done
# my edit
