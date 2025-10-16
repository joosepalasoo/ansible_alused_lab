#!/bin/bash

# Paigalda htop (vajab sudo õigusi)
ansible -i inventory.ini webservers -m apt -a "name=htop state=present" --become --ask-become-pass
# Sisesta sudo parool: ansible123

# Kontrolli installatsiooni
ansible -i inventory.ini webservers -m shell -a "which htop"
