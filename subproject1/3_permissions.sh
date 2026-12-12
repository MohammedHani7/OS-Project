#!/bin/bash
# Script 3: permissions and users/groups

cd "$(dirname "$0")"
mkdir -p my_project/data/test_dir
echo "test" > my_project/data/test_file.txt

echo "r = read (4), w = write (2), x = execute (1)"
echo "order: owner - group - others"

echo "--- before chmod ---"
ls -ld my_project/data/test_file.txt my_project/data/test_dir

chmod 600 my_project/data/test_file.txt
echo "--- chmod 600 (owner can read and write only) ---"
ls -l my_project/data/test_file.txt

chmod u+x my_project/data/test_file.txt
echo "--- chmod u+x (add execute to owner) ---"
ls -l my_project/data/test_file.txt

chmod 750 my_project/data/test_dir
echo "--- chmod 750 on directory (owner rwx, group r-x, others nothing) ---"
ls -ld my_project/data/test_dir

echo "--- user and group info ---"
whoami
id
groups

# admin commands need sudo, so we ask first
read -p "Run the sudo user/group demo? (y/n): " answer
if [ "$answer" = "y" ]; then
    # stop if the names are already used, so we never delete a real user
    if id testuser >/dev/null 2>&1 || getent group testgroup >/dev/null; then
        echo "testuser or testgroup already exists, demo skipped"
    elif sudo groupadd testgroup && sudo useradd testuser; then
        sudo usermod -aG testgroup testuser
        id testuser
        sudo userdel testuser
        sudo groupdel testgroup
        echo "test user and group removed"
    else
        echo "demo failed"
        exit 1
    fi
fi
