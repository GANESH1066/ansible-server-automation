
# Ansible Server Automation & Monitoring

This project uses Ansible to automate the provisioning and monitoring of a Linux Web Server.

<img width="1353" height="818" alt="image" src="https://github.com/user-attachments/assets/dd4c7f91-52ed-4574-8c32-822443001408" />

## What this Playbook does:
1. Updates all system packages (`dnf` module).
2. Installs and starts the Nginx Web Server (`dnf` & `systemd` modules).
3. Deploys a custom Bash script (`disk.sh`) to `/usr/local/bin/` (`copy` module).
4. Sets up a Cron job for the `root` user to run the script every 5 minutes and log the output (`cron` module).

## How to run it:
`ansible-playbook -i inventory.ini playbook.yml -K`

