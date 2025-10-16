#!/bin/bash

# Kogu kõik faktid serverite kohta
ansible -i inventory.ini webservers -m setup

# Filtreeri ainult OS info
ansible -i inventory.ini webservers -m setup -a "filter=ansible_distribution*"

# Filtreeri ainult võrgu info
ansible -i inventory.ini webservers -m setup -a "filter=ansible_default_ipv4"
