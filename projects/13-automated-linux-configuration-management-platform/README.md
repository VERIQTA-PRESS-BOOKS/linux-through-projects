# Project 13 · Automated Linux Configuration Management Platform

First edition, Chapter 15. Prepare four isolated Ubuntu guests and follow the chapter to establish SSH trust, the named ansible account, and administrative access. Use your lab addresses in the inventory. Keep passwords and keys outside Git.

These are the completed workspace files. Follow the chapter’s phases to build and verify the roles. Keep the folder structure together on control01, check the inventory, and preview changes before applying them.

| Book step | File in the control01 workspace |
| --- | --- |
| Phase 13: Create Ansible Configuration | [ansible.cfg](ansible.cfg) |
| Phase 17: Build Group Variables | [inventories/production/group_vars/all.yml](inventories/production/group_vars/all.yml) |
| Web-Specific Firewall Rules | [inventories/production/group_vars/webservers.yml](inventories/production/group_vars/webservers.yml) |
| Phase 8: Create the Inventory | [inventories/production/hosts.ini](inventories/production/hosts.ini) |
| Build a Cleanup Playbook | [playbooks/cleanup.yml](playbooks/cleanup.yml) |
| Phase 15: Create the First Playbook | [playbooks/common.yml](playbooks/common.yml) |
| Phase 22: Deploy Security Gradually | [playbooks/security.yml](playbooks/security.yml) |
| Create the Users Playbook | [playbooks/users.yml](playbooks/users.yml) |
| Phase 25: Build Validation Playbooks → Web Validation | [playbooks/validate.yml](playbooks/validate.yml) |
| Create Webserver Playbook | [playbooks/webservers.yml](playbooks/webservers.yml) |
| Phase 18: Manage Timezone | [requirements.yml](requirements.yml) |
| Application Defaults | [roles/application/defaults/main.yml](roles/application/defaults/main.yml) |
| Application Handlers | [roles/application/handlers/main.yml](roles/application/handlers/main.yml) |
| Application Tasks | [roles/application/tasks/main.yml](roles/application/tasks/main.yml) |
| Create the Application Script | [roles/application/templates/veriqta-status-server.py.j2](roles/application/templates/veriqta-status-server.py.j2) |
| systemd Template | [roles/application/templates/veriqta-status.service.j2](roles/application/templates/veriqta-status.service.j2) |
| Define Common Packages | [roles/common/defaults/main.yml](roles/common/defaults/main.yml) |
| Create Common Tasks → Phase 18: Manage Timezone | [roles/common/tasks/main.yml](roles/common/tasks/main.yml) |
| Create the Handler | [roles/security/handlers/main.yml](roles/security/handlers/main.yml) |
| Configure UFW → Add SSH Tasks | [roles/security/tasks/main.yml](roles/security/tasks/main.yml) |
| Phase 21: Manage SSH Configuration Safely | [roles/security/templates/99-veriqta-hardening.conf.j2](roles/security/templates/99-veriqta-hardening.conf.j2) |
| Phase 19: Build the Users Role | [roles/users/tasks/main.yml](roles/users/tasks/main.yml) |
| Default Variables | [roles/webserver/defaults/main.yml](roles/webserver/defaults/main.yml) |
| Nginx Handler | [roles/webserver/handlers/main.yml](roles/webserver/handlers/main.yml) |
| Create Webserver Tasks | [roles/webserver/tasks/main.yml](roles/webserver/tasks/main.yml) |
| Create Website Template | [roles/webserver/templates/index.html.j2](roles/webserver/templates/index.html.j2) |
| Create the Nginx Template | [roles/webserver/templates/veriqta.conf.j2](roles/webserver/templates/veriqta.conf.j2) |
| Build the Master Playbook | [site.yml](site.yml) |

The assembled files were used in a four-host Ubuntu lab with the required inventory substitutions. Deployment passed, the repeat run reported zero changes, and cleanup removed the project services and files. Follow the book to verify both web servers and the application endpoint.
