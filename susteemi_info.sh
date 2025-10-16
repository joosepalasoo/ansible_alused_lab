#!/bin/bash

# Küsi serverite hostname
ansible -i inventory.ini all -m shell -a "hostname"

# Küsi OS infot
ansible -i inventory.ini webservers -m shell -a "lsb_release -a"

# Vaata mälu kasutust
ansible -i inventory.ini all -m shell -a "free -h"

# Kontrolli kettaruumi
ansible -i inventory.ini all -m shell -a "df -h"
