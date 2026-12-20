# iac-5g-core-benchmark

![Terraform](https://img.shields.io/badge/TERRAFORM-PROVISIONING-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Ansible](https://img.shields.io/badge/ANSIBLE-AUTOMATION-EE0000?style=for-the-badge&logo=ansible&logoColor=white)
![Proxmox VE](https://img.shields.io/badge/PROXMOX-VE-E57000?style=for-the-badge&logo=proxmox&logoColor=white)

Infrastructure as Code testbed automation for reproducible provisioning, deployment, and benchmarking of 5G Core control planes. Compares [**Open5GS**](https://open5gs.org/) (native systemd) and [**Aether SD-Core**](https://docs.sd-core.aetherproject.org/) (RKE2 Kubernetes via [OnRamp](https://aetherproject.org/onramp/)) in Proxmox Virtual Environment.

## Infrastructure Lifecycle

![Infrastructure Lifecycle](docs/infrastructure-lifecycle.drawio.png)

The diagram shows the target lifecycle of each testbed run. The testbed is provisioned, deployed, and configured from a Cloud-Init template, then benchmarked and destroyed upon completion. This allows comparing control-plane performance across different 5G Core architectures in a reproducible environment.

## Milestones

- [x] **Single-Node Core Deployment:** Automated provisioning, deployment, and configuration of Open5GS and Aether SD-Core with internal databases.
- [ ] **Database Decoupling:** Dedicated MongoDB VMs separated from the core nodes.
- [ ] **SSoT Subscriber Provisioning:** Automated bulk subscriber seeding shared across both cores.
- [ ] **RAN/UE Simulation:** Dedicated UE/gNB node and health checks.
- [ ] **Automated Benchmark Suite:** Control-plane load testing with benchmark and IaC lifecycle metric exports.

## Prerequisites

- **Proxmox VE** host with an Ubuntu Cloud-Init VM template (`vm_id = 9000`) and bridge network (`vmbr1`).
- **Management node** with Terraform and Ansible installed.
- **Proxmox API token** and SSH keys configured in `terraform/terraform.tfvars`.
