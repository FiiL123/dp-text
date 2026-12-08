---
layout: page
title: "Timeline"
---

# Timeline

## Completed Tasks

| Date | Week | Task | Notes |
|------|------|------|-------|
| 2025-10 | W3–4 | K3s cluster provisioning with Ansible | `ansible-k3s-setup` — playbooks for install, cleanup, GPU enablement |
| 2025-10 | W4 | NVIDIA GPU support for worker nodes | Container toolkit, device plugin, runtime config |
| 2025-11 | W2–3 | Ingress controller research & evaluation | Compared Traefik, NGINX Ingress — selected Traefik for K3s integration |
| 2025-12 | W4 | Traefik ingress controller setup | Reverse proxy with dashboard ingress routes |
| 2026-01 | W3 | Traefik configuration refinements | Custom values, ingress route definitions |
| 2026-02 | W1–2 | Core services deployment | `services` repo — JupyterHub, MLflow experiment tracking |
| 2026-03 | W2 | Keycloak OIDC integration | SSO for cluster services |
| 2026-03 | W1 | Batch scheduling & Ray integration | Volcano batch scheduler, Kube-Ray operator |
| 2026-03 | W4 | KubeCon + CloudNativeCon Europe 2026 | [Conference](https://events.linuxfoundation.org/kubecon-cloudnativecon-europe/) — Amsterdam |
| 2026-04 | W1 | Harbor container registry | Private registry with ingress |
| 2026-04 | W2 | MLflow OIDC + CI pipeline | Keycloak-authenticated MLflow, automated image builds |
| 2026-04 | W2 | Thesis repository init | `dp-text` — project structure, website setup |
| 2026-04 | W2 | Ansible cluster-join playbook | `ansible-k3s-setup` — agents join via shared token, selected-IP control |
| 2026-04 | W3 | Thesis chapters | Initial chapter drafts |
| 2026-04 | W4 | SeaweedFS storage cluster | Master, volume and filer/S3 servers, CSI driver for persistent volumes |
| 2026-05 | W1 | Service-node consolidation | Keycloak and Volcano moved off GPU nodes, HAMi wired into JupyterHub, Ray dashboard behind SSO |
| 2026-05 | W2 | Datasets dashboard v0 | S3 file browser for per-user buckets |
| 2026-06 | W1 | GPU scheduling on Ray | vGPU-backed Ray workers, ray auth tools, KubeRay head sizing |
| 2026-08 | W4 | Observability stack | `services/monitoring` — kube-prometheus-stack, DCGM GPU telemetry, Thanos long-term retention in SeaweedFS S3 |
| 2026-08 | W4 | Ray provisioner service | Per-user Volcano queues and Ray clusters behind one authenticated API |
| 2026-09 | W3 | RTX 5090 nodes joined | `ansible-k3s-setup` — new compute nodes, onboarding fixes |
| 2026-10 | W1 | KubeCon + CloudNativeCon Europe 2027 talk submissions | [Conference](https://events.linuxfoundation.org/kubecon-cloudnativecon-europe/) — CFP |
| 2026-10 | W2 | RTX 5090 platform bring-up | CUDA 12.8 worker images pinned to 5090 nodes, JupyterHub CUDA profile, Harbor cache wiring |
| 2026-10 | W2 | Storage host hardening | `ansible-k3s-setup` — data-disk provisioning for 3.6 TB SSD pairs, SeaweedFS firewall, split DNS |
| 2026-10 | W2 | Telegram alerting | Alertmanager delivers Prometheus alerts to Telegram |
| 2026-10 | W3 | Ray provisioning console | Compute tab: provisioning form, cluster status, jobs, token panel, manual stop; in-process JWT verification in the provisioner |
| 2026-10 | W4 | Quota-synced console | Quota-derived form clamps, live dry-run preview, queue backlog, live worker counts |
| 2026-10 | W5 | Ray worker image release pipeline | `ray-worker-images` — GitLab group runners build and smoke-test images, then promote immutable Harbor digests with rollback support for a stable, versioned worker catalog |
| 2026-10 | W5 | Ray runtime upgrade | Ray 2.59.0 worker images and KubeRay 1.7.1, with service and image compatibility updated together across the head, provisioner, and workers |
| 2026-11 | W1 | Shared Volcano compute groups | Keycloak-managed group membership and shared CPU, memory, and vGPU queue ceilings for multi-user, quota-aware scheduling |
| 2026-11 | W3 | Compute Hub consolidation | `services/compute-hub` — brought the S3 file browser and Ray Compute console together at the new hub hostname, and added UNIBA login for platform users |
| 2026-11 | W4 | SeaweedFS storage expansion | Volume servers on two GPU nodes; monitoring rules and dashboard add per-node volume views plus host disk, RAID, and filesystem alerts |
| 2026-12 | W2 | Compute Hub administration and audit | Role-gated workload and group administration, with policy audit history showing verified usernames and recorded administrative actions |

## Planned Tasks

| Date | Task | Status |
|------|------|--------|
| 2027-01 | User and administrator documentation | Planned |
| 2027-02 | Performance evaluation and benchmarking | Planned |
| 2027-03–04 | Thesis writing and submission | Planned |
