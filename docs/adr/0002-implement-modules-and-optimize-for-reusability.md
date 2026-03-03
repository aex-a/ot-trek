### Status
Implemented

### Context
This project is designed for learning IaC / terraform (moved to OpenTofu) and GitHub.

### Decisions
I decided to implement modules as these are more in line with what you might encounter in a workplace or enterprise setting and because it adds structure. Additionally I implemented feedback from Gemini's code review regarding redundancy, list vs string type, and implemented variables where feasible for security. I did not proceed with feedback suggesting broader sweeping firewall rules or modifying zone and region to simplify because the project is largely a proof of concept and resources are not expected to exceed a maximum of 4 VMs.

### Consequences
Not implementing additional "future proofing" suggestions does reduce their use in future projects but ideally I would start from the beginning for a new repo and project taking what I learned here.
