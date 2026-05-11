# Minecraft Cloud-Native Orchestration & Automation

This repository provides a production-grade automation framework for deploying and managing containerized Minecraft modpacks on **Oracle Cloud Infrastructure (OCI)**. It transitions away from manual server management into a fully automated **Infrastructure as Code (IaC)** workflow.

##  Key Features

- **Dynamic IaC Orchestration:** Uses **Ansible** to manage the full lifecycle of the stack. It doesn't just "install" things; it dynamically templates Docker Compose files using **Jinja2 logic** to tailor the environment based on the active modpack.
    
- **Containerized Environment:** Leverages Docker for process isolation and reproducibility, utilizing the industry-standard `itzg/minecraft-server` image for multi-loader support (Forge, NeoForge, FTB, Fabric).
    
- **Full-Stack Observability:** Integrated telemetry pipeline.
    
    - **Prometheus** scrapes real-time server metrics via `mc-monitor`.
        
    - **Grafana** provides a visual dashboard for JVM performance, player activity, and tick-rates.
        
- **Intelligent Hybrid-Cloud Backups:** A custom **rsync** pipeline designed for Linux-to-Windows synchronization. Features include:
    
    - **Automated Exclusions:** Intelligent filtering of ephemeral data (libraries, mods, logs) to minimize bandwidth and storage.
        
    - **NTFS Compatibility:** Specifically tuned to handle permission/ownership disparities between Linux and Windows (solving rsync Code 23).
        
- **Modular Modpack Library:** A centralized `modpacks.yml` configuration allows for seamless switching between packs with different Java versions and environment requirements.
    

##  Tech Stack

|**Category**|**Technology**|
|---|---|
|**Cloud Provider**|Oracle Cloud Infrastructure (OCI E5.Flex)|
|**Configuration Management**|Ansible|
|**Containerization**|Docker & Docker Compose|
|**Observability**|Prometheus, Grafana, mc-monitor|
|**Scripting**|Bash (Automation) & Jinja2 (Templating)|
|**Data Sync**|rsync over SSH|

##  How it Works

1. **Define:** Configure modpack metadata in `ansible/vars/modpacks.yml`.
    
2. **Provision:** Run the Ansible playbook. This creates the directory structure, handles firewall rules (`iptables`), templates the Docker Compose file, and orchestrates the container lifecycle.
    
3. **Observe:** Access Grafana on port `3000` to monitor server health and resource consumption.
    
4. **Sync:** Execute `scripts/local_sync.sh` to pull an optimized, world-only backup to local storage.
