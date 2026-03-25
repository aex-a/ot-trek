### Status
Implemented

### Context
This project is designed for learning IaC / terraform (moved to OpenTofu) and GitHub.

### Decisions
1. Drop _0 naming scheme for resuability in keeping with DRY.
2. Implement compute module to maintain modularity
3. Outline VM in compute module.
4. Include scripting in VM to pull from tux-utils ensuring q-length scripting
   runs on boot as a systemd-service.

### Consequences
1. Deploying the service revealed my local system (tiling window manager) had blinded me to newlines in the script on tux-utils
2. This has made me more aware of what was previously a local blindspot ("it works on my machine").
3. The startup script is a temporary means of configuring systems while I work my way through IaC (Ansible is up next).
4. There was *some* scope creep implementing the service from tux-utils but the integration was well worth it and taught me a lot.
