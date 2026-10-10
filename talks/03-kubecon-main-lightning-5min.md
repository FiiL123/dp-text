# KubeCon + CloudNativeCon Europe (main CFP) — Lightning Talk (5 min, 1 speaker)

Status: DRAFT — personalize before submitting. **Pick either this file OR `04` for the
main CFP — not both** (3-proposal limit, duplicate content).
Sessionize: main form → format "Lightning Talk"
Deadline: **11 Oct 2026, 23:59 CEST**

## Paste-ready fields

**Session Title**

We Couldn't Afford Two Stacks: One K3s Cluster for Batch and Interactive AI

**Description (≤1000 chars)**

<!-- DESCRIPTION-BEGIN -->
Small research labs are told to run Slurm for training jobs and Kubernetes for everything else — two stacks, two skill sets, and more administration than a solo admin-teacher can manage. Our university department collapsed both onto a single K3s control plane on six consumer-grade machines: Volcano brings the HPC muscle with fair share, gang scheduling, and preemption; JupyterHub and Kube-Ray serve interactive work; SeaweedFS and Harbor make environments reproducible. Five minutes, one administrator, zero cloud spend: the architecture, the outages, and an honest checklist for consolidating AI workloads on hardware you already own.
<!-- DESCRIPTION-END -->

**Benefits to the ecosystem**

Thousands of labs and small companies are stuck between an HPC cluster they cannot run and a cloud bill they cannot pay. The CNCF lightweight stack — K3s, Volcano, Harbor, Keycloak — is built for exactly them, but end-to-end accounts of composing it into a multi-tenant AI platform are rare. This talk publishes the full reference: Ansible bootstrapping, Helm charts, and scheduling policies others can fork, plus field feedback to Volcano on how HPC semantics survive on a tiny cluster.

**Other fields**

- Is this a case study? → **Yes**
- Submitted this talk before at an LF event? → No
- Open Source Projects Used → from `shared-speaker-fields.md`

## Talk outline (5 × 60s beats)

1. **0:00–1:00** The old world: scheduling by Teams post, Conda envs per machine,
   datasets filling disks. (One screenshot of a Teams channel is worth a minute.)
2. **1:00–2:00** The dual-stack trap: Slurm + K8s = two skill sets; the lab has one admin.
3. **2:00–3:30** The consolidation: one K3s control plane; where each Slurm feature went
   (fair share → Volcano queues, gang scheduling → Volcano, interactive → JupyterHub).
4. **3:30–4:30** What broke: the two best war stories, 30 seconds each.
5. **4:30–5:00** The checklist + repo link. Sit down.

## Verify before submitting

- [ ] Node count and "one administrator" claim match final thesis state
- [ ] Repo link public (the checklist's "fork it" line depends on it)

## Personalize before submitting

- [ ] Rewrite in your voice; 5 minutes means ~700 spoken words — practice with a timer
- [ ] The Teams-channel scheduling anecdote is your differentiator; say it your way
