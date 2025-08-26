# Real-Time Stream Processing Demo Code base

This repository contains a modular setup for experimenting with **real-time stream processing** using:  
- [ksqlDB](https://ksqldb.io/)  
- [Materialize](https://materialize.com/)  

Each system is isolated under its own folder with configuration managed through Docker (via `docker-compose` or equivalent). This makes it easy to spin up, test, and compare different streaming SQL engines.  

Each folder contains:  
- **`docker-compose.yml`** → Defines the containers and networking.  
- **`publisher script (.py)`** → script that generates dummy data.  

---

##  Prerequisites  

- [Docker](https://docs.docker.com/get-docker/)  
- [Docker Compose](https://docs.docker.com/compose/install/)  

---

##  Quick Start  

Spin up any engine by navigating to its folder and running:  (Refer the runbook from the repository)

```bash
cd ksqldb      # or materialize
docker compose up -d
