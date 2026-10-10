# CCGrid 2027 (IEEE) — Full Paper (10 pp, double-blind)

Status: IDEA / assessment — biggest effort item in this folder
Venue: 26th IEEE Int. Symposium on Cluster, Cloud and Internet Computing
**Dallas–Fort Worth, Texas, 24–27 May 2027** (hosted by University of North Texas + HPCC Lab)
Submit: https://easychair.org/conferences/?conf=ccgrid2027

## Deadlines

| Milestone | Date |
|---|---|
| Abstract submission | **24 Nov 2026 (AoE)** |
| Full paper submission | **1 Dec 2026 (AoE)** |
| Notification | 1 Feb 2027 |
| Camera-ready | 16 Mar 2027 |
| Conference | 24–27 May 2027 |

Rules that matter: 10 pages IEEE template incl. references; **double-blind**; original +
unpublished + not under review elsewhere; IEEE policy on AI-generated text (same
discipline as CNCF's slop rule — write it yourself). Accepted → IEEE Xplore. No free
travel/pass (unlike KubeCon speakerships).

## Fit assessment

Better conceptual fit than KubeCon — this is a thesis's *natural* genre (peer-reviewed
systems paper). The CFP explicitly invites "practical experiences, deployed systems, and
applied research with tangible impact" — a deployed university platform qualifies.

- **Track 2 (Software Systems, Storage, Programming Models)** — primary: "General-purpose
  resource management—including scheduling, elasticity, autoscaling, and placement …
  deployment, interoperability, and lifecycle management."
- **Track 3 (Systems for AI/ML)** — alternative if GPU-sharing numbers become the
  strongest result: "accelerator-aware … resource sharing; MLOps; AI/ML workload
  characterization." Requires "substantive systems contribution" — this is one.
- Track 5 (performance) only if a rigorous perf methodology emerges — unlikely by Dec.
- Workshops/PhD-forum: CCGrid traditionally runs co-located workshops with lighter CFPs —
  fallback if the full-paper evaluation isn't ready; check the venue site later in autumn.

## The gap that decides everything

Thesis TOC currently ends at ch. 4 (Implementation & Operational Experience). **There is
no evaluation chapter.** A "we built X and it works" systems paper gets rejected at
CCGrid; reviewers demand measurements, baselines, and generalizable insight. The paper
and thesis ch. 5 are the same work — write them once.

## Paper skeleton (working)

**Title (working):** One Control Plane for Batch and Interactive AI: Consolidating an
Academic GPU Lab on Lightweight Kubernetes

**Research questions:**
- **RQ1** — Can a K3s control plane with Volcano deliver Slurm-equivalent batch semantics
  (fair share, gang scheduling, preemption) on consumer hardware, and at what
  control-plane resource cost?
- **RQ2** — How much usable concurrency can software-only GPU sharing (time-slicing +
  vGPU device plugin) extract from non-MIG consumer GPUs, and what is the
  interference/isolation penalty vs. exclusive allocation?
- **RQ3** — What utilization and operations gains does consolidation deliver in a real
  department (workload characterization + operational experience)?

**Section map (10 pp):**
1. Introduction — dual-stack unaffordability, single-admin constraint (1 pp)
2. Background & Related Work — Slurm vs. K8s studies, Volcano, GPU-sharing (rCUDA/HAMi/
   MIG) literature; position: constraint-driven design for the un-served small-lab class
   (1.5 pp)
3. Architecture — from thesis ch. 3, compressed; design decisions as first-class
   contributions (2 pp)
4. Implementation — thesis ch. 4, compressed to what affects results (1 pp)
5. **Evaluation — the make-or-break section (3.5 pp)**, see experiment plan below
6. Operational experience — driver-mismatch case study, agentic-AI-in-ops anecdote as
   reliability discussion (0.5 pp)
7. Limitations + Conclusion (0.5 pp)

## Evaluation experiment plan (do these on the live cluster)

Data sources already available: Prometheus/Grafana tiered metric storage (thesis §4.5),
`compute-demo/` Ray workloads, `ansible-k3s-setup/` for reproducible re-runs.

1. **Control-plane overhead (RQ1):** K3s (SQLite) CPU/RAM steady-state per node from
   Prometheus; control-plane latency under load (pod launch rate, scheduler throughput).
2. **Scheduling semantics (RQ1):** micro-benchmarks — fair-share under two competing
   queues; gang scheduling success vs. naive scheduler under fragmentation; preemption
   latency for priority inversion. Compare against documented Slurm behavior or a
   same-hardware Slurm run if feasible.
3. **GPU sharing (RQ2):** fixed kernel/workload (e.g., matmul sweep + small LLM
   inference) run exclusively vs. 2/4/8 concurrent time-sliced; throughput + latency
   degradation curves; vGPU slice count vs. OOM probability; interference matrix across
   TITAN Xp and one RTX card.
4. **Workload characterization (RQ3):** classify historical Prometheus traces into
   interactive vs. batch; utilization before (manual era, if any data) vs. after;
   queue-wait distribution.
5. **Artifact:** open-source the Ansible + Helm stack; paper claims reproducibility —
   this also satisfies the KubeCon "published in full" promises.

## Double-blind checklist

- [ ] No Comenius/FMFI/DAI names, no `*.fmph.uniba.sk` hostnames, no identifying URLs
- [ ] Cite own prior work in third person
- [ ] Artifact link: anonymous repo (e.g., anonymized GitHub / Zenodo anon) for review;
      de-anonymize at camera-ready

## Coordination with the KubeCon plan

- No rule conflicts: paper (IEEE) vs. talks (LF) are different artifacts; content may
  overlap freely.
- Timeline stacking: KubeCon abstracts due 11/18 Oct → CCGrid abstract 24 Nov, paper
  1 Dec → KubeCon notifications 7/14 Dec → CCGrid notification 1 Feb → camera-ready
  16 Mar sits on top of KubeCon week (15–18 Mar). Autumn is the writing crunch; plan
  experiments on the cluster before mid-November.
- Reality check: 12 weeks to a 10-page evaluated systems paper while finishing a thesis
  is aggressive but the evaluation work is shared. If the eval isn't done by mid-Nov,
  submit the abstract anyway (abstract deadline is cheap), then decide at full-paper
  deadline; workshop fallback stays open.

## Verify before claiming on stage/page

- [ ] Utilization "before" data exists (manual era may predate Prometheus — interview
      data may have to substitute; do not invent numbers)
- [ ] vGPU slice counts and OOM rates from real runs, not config intent
- [ ] University thesis-publication rules on self-overlap (thesis in repository vs.
      journal/conference publication) — check with supervisor before signing IEEE form
