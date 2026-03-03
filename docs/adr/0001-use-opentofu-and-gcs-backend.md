### Status
Accepted

### Context
This project is designed for learning IaC / terraform (moved to OpenTofu) and GitHub.

### Decisions
I initially intended to run this using terraform and libvirt. The decision to move to Google Cloud was primarily driven by a desire to create a greater degree of separation between personal and professional resources (device and system data).

The move from terraform to OpenTofu was done for ease of software management. OpenTofu is available in existing repositories on both Fedora and OpenSUSE (the distro's installed on devices supporting this project) whereas terraform looked increasingly like it would require building from source in OpenSUSE and relying on 3rd party repos in Fedora.

### Consequences
The consequences of moving from libvirt to Google Cloud are the Cost constraints that now restrict the project's scope and size.

Consequences of swapping to OpenTofu primarily revolve around the fact that it is less well known.
