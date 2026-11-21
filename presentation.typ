#import "@preview/touying:0.7.3": *
#import themes.metropolis: *

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [A Modular Cluster for AI Research in Resource-Constrained Academic Environments],
    subtitle: [Projektovy seminar 1 -- Progress Presentation],
    author: [Bc. Filip Srsen, *Supervisor:* Mgr. Jan Kluka, PhD.],
    date: datetime.today(),
    institution: [Comenius University in Bratislava, FMFI, Department of Applied Informatics],
  ),
)

#title-slide()

= Introduction

== Thesis Topic

*Title:* A Modular Cluster for AI Research in Resource-Constrained Academic Environments


*Core problem:* The Department of Applied Informatics has several standalone GPU machines shared among students via ad-hoc scheduling (Teams channel, SSH). 

This leads to issues with:
#pause 

- *Data management* -- datasets manually transferred, duplicated across machines
- *Environment management* -- Conda environments recreated per machine
- *Scheduling* -- no centralized queue, manual availability checks


*Goal:* Design and implement a Kubernetes-based platform that solves these problems.

== Thesis Contributions

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 1em,
)[
  *1. Research*
  #linebreak()
  Analysis of current resource usage, user interviews, use-case identification
][
  *2. Design*
  #linebreak()
  Modular architecture supporting identified use-cases, scalable, cloud-native
][
  *3. Implementation*
  #linebreak()
  Kubernetes-native platform with intelligent scheduling and distributed compute
]

= User Interviews

== Methodology & Participants

*Interviews with students experienced with the current setup*

- Semi-structured interviews covering workflows, data, experiment outputs, hardware/software needs, and pain points
- Participants: students actively using the department's GPU machines for ML research
- Goal: identify use-cases, typical usage scenarios, and guide platform design

== Typical User Workflow (Current)

*How researchers interact with the standalone GPU machines today:*

#text(size: 0.9em)[
```text
Request access (supervisor) → Join Teams team → Post reservation
→ SSH into node → Transfer datasets → Rebuild Conda env → Run job
→ Manually check each node's utilization → Repeat
```
]

- Reservation: post to Teams channel with machine, start time, and estimated duration
- Development: VS Code Remote SSH for editing code directly on the node
- Compute: SSH into the chosen node, manually move data and set up environment
- Experiment tracking: some users run automated tools like Weights & Biases to log jobs and metrics
- Monitoring: no centralized view -- users `ssh` into each machine to check if it's free

#v(0.5em)
*Result:* significant overhead per job, especially when switching machines.

== Key Pain Points Identified

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 1em,
)[
  *Data Management*
  #linebreak()
  - Datasets transferred manually per machine
  - Duplicated across nodes, never cleaned up
  - File systems fill up, requiring admin intervention
][
  *Environment Management*
  #linebreak()
  - Conda environments recreated on each machine
  - Same packages installed multiple times
  - Switching machines = rebuilding environments
][
  *Scheduling*
  #linebreak()
  - Ad-hoc booking via Teams channel
  - Inaccurate time estimates, users skip posting
  - No centralized monitoring -- check each node manually
]

= Cluster Infrastructure


== Prototype architecture
#image("cluster.svg")

== Hardware & Provisioning

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
)[
  *Physical Cluster*
  - Multiple GPU worker nodes + service node + storage node
  - Consumer-grade NVIDIA GPUs
  #v(1em)
  *Provisioning*
  - K3s lightweight Kubernetes (single-binary)
  - Ansible playbooks for automated setup
  - NVIDIA GPU operator + container toolkit
][
  *Networking*
  - Traefik ingress controller
  - Let's Encrypt TLS (auto-renewing)
  - Wildcard DNS: `*.c.dai.fmph.uniba.sk`
  - Flannel mesh for inter-node connectivity
  #v(1em)
  *Key decisions*
  - Chose K3s over K8s for low overhead
  - Chose Traefik over NGINX (K3s-native)
]


// == Cluster Architecture Overview

// #align(center)[
// #box(inset: 8pt)[
// ```text
// ┌─────────────────────────────────────────────────────────────┐
// │                    IDENTITY LAYER                           │
// │                    Keycloak (OIDC/SSO)                      │
// ├──────────┬──────────┬──────────┬────────────────────────────┤
// │          │          │          │                            │
// │ JupyterHub │  MLflow  │  Harbor  │  SeaweedFS S3 Browser    │
// │ (Research  │(Experiment│ (Private │  (Dataset Browser)      │
// │  Interface)│ Tracking) │ Registry)│                         │
// ├──────────┴──────────┴──────────┴────────────────────────────┤
// │              ORCHESTRATION LAYER                            │
// │   Volcano (batch/gang scheduling)  +  Kube-Ray (distributed)│
// ├─────────────────────────────────────────────────────────────┤
// │              STORAGE LAYER                                  │
// │   SeaweedFS (S3 + CSI)  │  Local-path (databases)           │
// ├─────────────────────────────────────────────────────────────┤
// │              COMPUTE NODES (NVIDIA GPUs)                    │
// └─────────────────────────────────────────────────────────────┘
// ```
// ]]

= Deployed Services

== Keycloak -- Identity & Access

*SSO for all cluster services via OIDC*

- Centralized authentication at `auth.c.dai.fmph.uniba.sk`
- GitHub identity provider -- login with GitHub account (uniba login planned)
- Role-based access control (admin vs. user groups)
- Integrated with: JupyterHub, MLflow, SeaweedFS dataset browser
#grid(
  columns: (1fr, 1fr,1fr),
  gutter: 1em,
)[#image("jhub-sso.png")
][#image("keycloak sso.png", width: 88%)
][#image("keycloak.png")]

== JupyterHub -- Research Interface

*Multi-user notebook platform with GPU support*

- Accessible at `jhub.c.dai.fmph.uniba.sk`
- Keycloak SSO authentication
- 3 resource profiles:


#grid(
  columns: (1fr,1fr),
  gutter: 1em,
)[#image("notebooks.png")][
#image("jhub-pod.png")
]

== MLflow -- Experiment Tracking

*ML experiment management with OIDC authentication*
#grid(
  columns: (2fr,1fr),
  gutter: 1em,
)[
  - Accessible at `mlflow.c.dai.fmph.uniba.sk`
- Custom Docker image with `mlflow-oidc-auth` plugin
- Automated CI/CD pipeline (GitHub Actions -> GHCR)
- Group-based access control (`mlflow`, `mlflow-admin`)
- Experiment logging: parameters, metrics, artifacts
- Model registry for versioned model storage
- Programmatic access via Python client (Bearer token auth)][
#image("mlflow-pod.png")
]



== Volcano -- Batch Scheduling
*Intelligent GPU scheduling with virtual GPU support*


#grid(
  columns: (2fr,1fr),
  gutter: 1em,
)[
- Gang-scheduling for co-dependent tasks (all-or-nothing)
- Priority queues for fair resource sharing
- Virtual GPU (vGPU) via Hami device plugin:
  - Fractional GPU allocation (e.g., 20% GPU, 4 GB VRAM)
  - GPU memory isolation between users
  - Multiple users sharing a single physical GPU][
#image("volcano-pod.png")
]
== Kube-Ray -- Distributed Compute

*On-demand distributed Ray clusters for ML workloads*
#grid(
  columns: (2fr,1fr),
  gutter: 1em,
)[
- Always-on lightweight head pod (service node, no GPU)
- Ephemeral GPU worker pods -- scale from 0 when jobs arrive
- Idle timeout: workers destroyed after 2 min][
#image("ray-pod.png")

]



== SeaweedFS -- Distributed Storage

*S3-compatible storage with CSI and per-user dataset buckets*


#grid(
  columns: (2fr,1fr),
  gutter: 1em,
)[
- S3 API, CSI (POSIX mounts), and HTTP/WebDAV interfaces
- Single storage nodewith master + volume + filer pods

- Planned migrations:
  - MLflow artifacts -> S3
  - Harbor registry images -> S3
  - JupyterHub user homes -> CSI (RWX volumes)
][
#image("see-weed-pod.png")
]

== Harbor -- Container Registry

*Private OCI/Docker registry for custom images*

#grid(
  columns: (2fr,1fr),
  gutter: 1em,
)[
- Private registry with Keycloak-backed authentication
- Stores custom images (e.g., MLflow OIDC image, GPU Jupyter images)
- Ingress-routed, TLS-secured
- Planned: migrate image storage to SeaweedFS S3 backend 
][
#image("harbor-pod.png")
]


= Thesis Text

== Thesis Structure (LaTeX)

The thesis text (`dp-text`) is organized as:

- *Chapter 1: Introduction* -- motivation, problem statement, contributions
- *Chapter 2: Background & Related Work* -- cloud-native, HPC vs. cloud, batch vs. interactive, distributed ML, state of the art
- *Chapter 3: System Architecture Design* -- layered model, detailed component architecture, resource constraints
- *Chapter 4: Implementation & Technical Realization* -- deployment strategy, orchestration, research interface, data lifecycle

== Key Literature


*Container orchestration:*
- Verma et al. (2015) -- Borg at Google
- Burns et al. (2016) -- Borg, Omega, and Kubernetes

*Kubernetes in academia/HPC:*
- Spisakova et al. (2023) -- Using Kubernetes in Academic Environments
- Chazapis et al. (2023) -- Running Kubernetes Workloads on HPC

*Scheduling & resource management:*
- Yoo et al. (2003) -- SLURM
- Senjab et al. (2023) -- Survey of K8s Scheduling Algorithms
- Wickberg (2025) -- Slinky: Slurm in Kubernetes

*Cloud-native & platform engineering:*
- Domingus (2022) -- Cloud Native DevOps with Kubernetes
- Salatino (2024) -- Platform Engineering on Kubernetes

= Project Resources

== GitHub & Web Presence

*Services repository:* `github.com/fmfi-dai-gpu-servers/services`
- All Helm values, deployment scripts, README docs
- CI/CD workflow for custom Docker images

*Thesis repository:* `github.com/FiiL123/dp-text`
- LaTeX thesis source (compilable to PDF)
- `references.bib` with 19+ entries
- GitHub Pages website with:
  - Project description and goals
  - Timeline (completed & planned tasks)
  - Downloadable thesis PDF

*Key URLs:*
- Thesis PDF: `github.com/FiiL123/dp-text/raw/main/main.pdf`
- Project page: `FiiL123.github.io/dp-text`

= Timeline & Next Steps

== Completed & Planned

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
)[
  *Completed*
  - K3s cluster provisioning (Ansible)
  - NVIDIA GPU support
  - Traefik ingress controller
  - Keycloak SSO (OIDC)
  - JupyterHub + GPU profiles
  - MLflow + OIDC auth + CI/CD
  - Volcano batch scheduler + vGPU
  - Kube-Ray distributed compute
  - Harbor container registry
  - SeaweedFS distributed storage
  - Thesis text skeleton + bib
  - KubeCon EU 2026 attendance
][
  *Planned*
  - Expand thesis text (fill TODOs)
  - Performance benchmarks
  - User testing & feedback
  - User / admin documentation
  - SeaweedFS migrations (MLflow, Harbor, JupyterHub)
  - Evaluation chapter
  - Thesis writing & submission
]

= Summary

== What We Have


- A *fully functional Kubernetes-based AI research platform*
- *8 services deployed* with Helm, ingress-routed, TLS-secured
- *SSO authentication* across all services via Keycloak
- *GPU scheduling* with fractional vGPU support
- *Distributed compute* via Kube-Ray (scale from 0)
- *Distributed storage* via SeaweedFS (S3 + CSI)
- *Thesis text* with 4 chapter skeletons
- *GitHub Pages* project website
- *All infrastructure-as-code* (Ansible + Helm + manifests)
- *Reproducible deployment* documented for other institutions

== Questions?

*Thank you for your attention.*

#v(2em)

