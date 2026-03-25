# ot-trek
Trek through translating cloud & local Linux experience into modular, secure, and reusable Infrastructure as Code that can be
deployed, destroyed, and rebuilt reliably.

## Table of Contents
+ [Architecture](#architecture)
+ [Automation & Integration](#automation-and-integration)
+ [Usage](#usage)

## Architecture <a name = "architecture"></a>
Currently composed of two modules:
1. Networking: VPC and firewall rule to allow SSH (we don't have any services *yet* so the access is specific and follows least priviledge principles.)
2. Compute: Deploys a reliable e2-micro Debian instance providing a familiar starting point for admins.

## Automation & Integration <a name = "automation-and-integration"></a>
The compute module implemented calls a metadata_startup_script that pulls service files from a public repo (tux-utils repo as an example),
ensuring the instance launches with the custom service running on startup. The included script handles dependencies, and service setup
in one shot to provide network monitoring and logging for the deployed instance.

## Usage <a name = "integration-and-roadmap"></a>

#### Dependencies
git, OpenTofu, and gcloud

### Install & Deploy
1. git clone
2. cd ot-trek
3. tofu init
4. tofu plan
5. tofu apply

