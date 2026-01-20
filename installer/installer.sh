#!/bin/bash
# if the user is passing some envs/files/etc., right here is where you'd make asserts.

ansible-playbook -i /installer/inventory /installer/installer-playbook.yaml
