# KubeCon + CloudNativeCon Europe (main CFP) — Session (30 min, 1–2 speakers)

Status: DRAFT — personalize before submitting. **Pick either this file OR `03` for the
main CFP — not both.** Longer format = stronger "case study" signal but stiffer
competition for a first-time speaker; a 30-min acceptance also means real slide work
before March 2027.
Sessionize: main form → format "Session Presentation" → closest track: Emerging + Advanced
Deadline: **11 Oct 2026, 23:59 CEST**

## Paste-ready fields

**Session Title**

No MIG, No InfiniBand, No Staff: An Academic AI Lab on a Single-Admin K3s Cluster

**Description (≤1000 chars)**

<!-- DESCRIPTION-BEGIN -->
Small academic AI labs run on consumer hardware and goodwill — not on A100s, InfiniBand, or a platform team. Scheduling ran through a Teams channel, Conda environments lived and died on individual nodes, and datasets filled disks. The textbook answer — Slurm for batch jobs plus Kubernetes for services — costs two stacks a small department cannot maintain. We consolidated both onto one K3s control plane on four heterogeneous consumer machines, operated by a single administrator: Volcano queues, gang scheduling, and preemption replace Slurm-style fair share; time-slicing and vGPU scheduling share GeForce and TITAN cards lacking MIG; SeaweedFS provides RWX storage; an S3-backed Harbor registry makes environments reproducible; JupyterHub, Kube-Ray, and MLflow run behind one Keycloak realm. This case study covers the control plane's footprint, what broke, what HPC users genuinely miss, and a reference architecture — published in full — for multi-user AI on hardware you already own.
<!-- DESCRIPTION-END -->
**Benefits to the ecosystem**

Universities, research groups, and small companies are trapped between an HPC cluster they cannot operate and a cloud bill they cannot pay, while enterprise AI-platform talks assume MIG, InfiniBand, and platform teams. This talk contributes a complete, openly published reference — Ansible bootstrap, Helm charts, Volcano scheduling policies — for the lightweight end of the CNCF ecosystem: K3s, Volcano, Harbor, Keycloak, SeaweedFS. It also gives project maintainers field evidence from a class of users they rarely hear from: single administrators running multi-tenant GPU platforms with no staff and no license budget.

**Other fields**

- Is this a case study? → **Yes** (real-world implementation + how well it worked)
- End user? → **Yes**, university
- Previous LF event? → No
- Open Source Projects Used → from `shared-speaker-fields.md`
- If submitting jointly with `02` accepted at Cloud Native AI Day: content differs —
  survey vs. GPU-sharing deep dive

## Talk outline (30 min)

1. **0–4 min** Life before: Teams-channel scheduling, per-machine Conda, disk clean-ups.
   Real screenshots, real pain.
2. **4–10 min** The design: why not dual-stack; K3s + SQLite control plane on 4 nodes;
   role-separated workers (GPU / service / storage); single-admin TCO as the north star.
3. **10–20 min** The three hard problems:
   - Slurm semantics on Kubernetes: Volcano queues, fair share, gang scheduling, preemption
   - GPU sharing without MIG: time-slicing, vGPU device plugin, quotas, OOM war stories
   - Reproducibility: Harbor + SeaweedFS (S3 + RWX), JupyterHub profiles, Kube-Ray, MLflow, Keycloak OIDC
4. **20–25 min** Reality check: what broke, what HPC users miss, control-plane footprint
   numbers, what we would do differently.
5. **25–30 min** The fork-it reference architecture + checklist. Q&A.

## Verify before submitting

- [ ] All cluster facts against final thesis state (node count, versions, GPU models)
- [ ] At least three concrete numbers for section 4 (RAM footprint, utilization before/after, queue wait)
- [ ] Repo public; "published in full" is a promise in the abstract — keep it

## Personalize before submitting

- [ ] Rewrite in your voice; co-chairs read hundreds of abstracts — yours must sound like you
- [ ] If 30 min feels heavy before a thesis defense, submit `03` (5-min lightning) instead — same story, one-fifth the prep
