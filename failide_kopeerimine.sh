#!/bin/bash

# Loo testfail
echo "Test from Ansible" > test.txt

# Kopeeri kõikidesse serveritesse
ansible -i inventory.ini webservers -m copy -a "src=test.txt dest=/tmp/"

# Kontrolli kas fail jõudis kohale
ansible -i inventory.ini webservers -m shell -a "cat /tmp/test.txt"
