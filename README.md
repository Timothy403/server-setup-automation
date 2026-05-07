# Oceanblock OCI Automation

This repo automates the deployment, management, and backup of a high-performance Oceanblock server on Oracle Cloud Infrastructure (OCI).

	Key Features
Infrastructure as Code (IaC): Complete server provisioning via Ansible. Java 21, firewall rules, and dependencies are handled automatically.

Self-Healing: Managed by Systemd. If the server crashes or the VM reboots, the service automatically brings the world back online.

Remote Control: Integrated mcrcon for non-interactive console access. No more messing with screen or tmux.

Disaster Recovery: A hybrid-cloud backup pipeline using rsync and Cron that pulls world data to a local machine every night.

Operational Tooling: Custom Bash wrapper (manage_mc.sh) to simplify daily tasks like log tailing and graceful restarts.

	Tech Stack
Cloud: Oracle Cloud (OCI E5.Flex)

Automation: Ansible

Orchestration: Systemd

Scripting: Bash

Backups: rsync + OCI Gold Volume Policies

Admin: RCON

	How it Works
Deploy: Run the Ansible playbook from your local machine.

Play: The server starts automatically as a background daemon.

Manage: Use ./manage_mc.sh logs to see what’s happening or mcrcon to send commands.

Sleep: The Cron job on my local PC pulls a fresh backup every night at 3 AM.
