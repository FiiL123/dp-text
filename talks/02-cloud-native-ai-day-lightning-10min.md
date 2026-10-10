# Cloud Native AI + Inference Day — Lightning Talk (10 min, 1 speaker)

Status: DRAFT — personalize before submitting
Sessionize: co-located form → event "Cloud Native AI + Inference Day" → topic "End-to-End AI/ML in Production (MLOps/AIOps)" (alt: "Edge AI & Specialized Environments")

## Paste-ready fields

**Session Title**

No MIG, No Problem: Sharing Consumer GPUs Across a Research Lab in Software

**Description (≤1000 chars)**

<!-- DESCRIPTION-BEGIN -->
Enterprise GPU sharing assumes MIG, but consumer cards — what most labs and startups actually own — have no hardware partitioning. Our academic AI lab runs many simultaneous researchers on NVIDIA GPUs from 12 to 24 GB by enforcing sharing entirely in software: Volcano queues with fair share, gang scheduling, and preemption replace Slurm-style policies, while time-slicing and vGPU scheduling carve one card into dozens of fractional GPUs for notebooks, training, and inference. This lightning talk walks through the sharing stack — device plugins, scheduler policies, quotas, and the out-of-memory failures that taught us the limits — so attendees can share the GPUs they already own instead of buying hardware they cannot afford.
<!-- DESCRIPTION-END -->

**Benefits to the ecosystem**

Accelerator talks usually assume MIG-capable data-center GPUs or commercial schedulers, yet most GPUs in the wild are consumer cards without hardware partitioning, and Kubernetes support for sharing them is fragmented across time-slicing, device plugins, and community vGPU projects. This talk contributes a real-world, openly published configuration combining Volcano with GPU sharing on pre-Ampere hardware, and gives the Volcano and GPU-sharing communities concrete feedback on failure modes under memory pressure and multi-tenant load.

**Other fields**

- Is this a case study? → **Yes**
- Level → Intermediate
- Submitted this talk for KC+CNC EU 2027? → **No** — this is a deep dive on one subsystem; the main submission (if any) is the platform consolidation case study
- Open Source Projects Used → from `shared-speaker-fields.md` (GPU-relevant: Volcano, K3s, HAMi/vGPU device plugin, NVIDIA device plugin / time-slicing)

## Talk outline (10 × 60s beats)

1. **0:00–1:30** Hook: one 12 GB TITAN Xp, many users, no MIG — and no money for an A100.
2. **1:30–3:30** Why sharing is hard: VRAM is not partitionable on consumer cards, OOM
   blast radius, noisy neighbors, partial placement waste.
3. **3:30–7:00** The software sharing stack: NVIDIA time-slicing → vGPU scheduling
   (HAMi device plugin) → Volcano queues, fair share, gang scheduling, preemption.
   One slide per layer, config snippets real.
4. **7:00–8:30** The failures that taught us: OOM kills, isolation limits, when fractional
   GPUs are the wrong tool (20 GB training job story).
5. **8:30–10:00** Published config + decision rule: share for interactive/small work,
   exclusive queue for big training, buy bigger cards only when the queue proves it.

## Verify before submitting

- [ ] The "dozens of fractional GPUs" number — wiki says up to 25 vGPU slices from the
      TITAN Xp; confirm the exact figure and name it precisely on stage
- [ ] GPU models + VRAM range (12–24 GB) match the final cluster state
- [ ] Demo/screenshot material exists (scheduler queue view, vGPU allocations from monitoring)

## Personalize before submitting

- [ ] Rewrite in your voice; insert the one failure story you actually lose sleep over
- [ ] Cut to the beats you can tell in 10 minutes — drop layer 3 detail, not the failures
