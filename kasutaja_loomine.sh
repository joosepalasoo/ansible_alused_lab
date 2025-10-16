#!/bin/bash

# Loo testkasutaja
ansible -i inventory.ini webservers -m user -a "name=testuser shell=/bin/bash" --become --ask-become-pass

# Kontrolli
ansible -i inventory.ini webservers -m shell -a "id testuser" --become --ask-become-pass
