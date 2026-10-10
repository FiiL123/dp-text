# KubeCon EU 2027 CFP Submissions — Working Files

Thesis → conference talk pipeline. Every file here is a **draft to edit in your own
voice before submitting**. CNCF explicitly flags AI-generated "slop" submissions for
removal from review — treat these as scaffolding, then rewrite the sentences you
would never say out loud.

## Targets and deadlines

| # | File | Event | Format | Topic bucket | CFP closes |
|---|------|-------|--------|--------------|-----------|
| 1 | `01-sovereign-day-lightning-10min.md` | Open Sovereign AI + Cloud Day (co-located, 15 Mar) | Lightning, 10 min | Sovereignty in Practice | **18 Oct 2026, 23:59 UTC+2** |
| 2 | `02-cloud-native-ai-day-lightning-10min.md` | Cloud Native AI + Inference Day (co-located, 15 Mar) | Lightning, 10 min | End-to-End AI/ML in Production / Edge AI & Specialized Environments | **18 Oct 2026, 23:59 UTC+2** |
| 3a | `03-kubecon-main-lightning-5min.md` | KubeCon + CloudNativeCon Europe main | Lightning, 5 min (1 speaker) | — (main CFP has no tracks listed per talk; pick closest at submit) | **11 Oct 2026, 23:59 CEST** |
| 3b | `04-kubecon-main-session-30min.md` | KubeCon + CloudNativeCon Europe main | Session, 30 min | Emerging + Advanced | **11 Oct 2026, 23:59 CEST** |
| 5 | `05-ccgrid27-paper.md` | CCGrid 2027, IEEE (Dallas–Fort Worth, 24–27 May) | Full paper, 10 pp, double-blind | Track 2 Software Systems (alt: Track 3 Systems for AI/ML) | abstract **24 Nov 2026**, paper **1 Dec 2026 (AoE)** |
| — | `shared-speaker-fields.md` | all | — | reusable bio / project list / resources plan | — |

Both Sessionize forms:
- Main event: https://sessionize.com/kubecon-cloudnativecon-europe-2027/
- Co-located (all 13 events, one form): https://sessionize.com/cncf-hosted-co-located-events-europe-2027/

Notifications: main **7 Dec 2026**, co-located **14 Dec 2026**.
Accepted speakers (either form) get the full All-Access pass (co-located day + all KubeCon days).

## Submission limits

- **Main CFP:** max **3 proposals** as speaker. Submitting BOTH `03` and `04` wastes a
  slot on duplicate content and looks bad — **pick one main submission**.
  Lightning on main CFP = max 1 speaker.
- **Co-located CFP:** max **10 submissions** across all co-located events (you already
  have 1 saved draft: "Filip's Session" on the Sovereign Day form). Files `01` + `02`
  use 2 more. Max one non-panel talk selected per event.
- Same talk cannot win at two LF events within a year → keep the three angles distinct.

## Differentiation matrix (do not let these blur)

| Submission | Angle | Core hook |
|-----------|-------|-----------|
| 01 Sovereign lightning | **Sovereignty**: public university, zero cloud vendors, data never leaves the building, open-source supply chain | "Sovereign AI is not only for nation-states" |
| 02 AI Day lightning | **GPU sharing without MIG**: time-slicing + vGPU + Volcano queues/fairshare/gang/preemption on consumer cards | "25 fractional GPUs from one 12 GB card" |
| 03 Main lightning | **Consolidation**: couldn't afford Slurm + K8s dual-stack → one K3s control plane, single admin | "Two stacks → one" |
| 04 Main session | **Full case study**: consolidation + GPU sharing + storage/auth + what broke, 30 min | The whole thesis |

If both a main and a co-located submission get accepted, they share a topic family but
not content — that is intentional and defensible.

## Field cheatsheet (Sessionize)

- **Description:** ≤ **1000 characters** (hard limit on co-located form; assume main too).
  Third person, full sentences, error-free — it goes on the public schedule.
- **Title:** title case, inclusive language. First letter of major words capitalized.
- **Speaker biography:** ≤ **500 characters**. Draft in `shared-speaker-fields.md`.
- **Is this a case study?** → **Yes** (all four).
- **End user company?** → **Yes** — Comenius University is an end user, not a vendor.
  This is a real acceptance advantage.
- **"Have you submitted this talk for KC+CNC EU 2027?"** → answer honestly per file:
  `01` and `02` are distinct angles → "No". If you submit `03`/`04` to main and also
  `02` to co-located, `02` is a deep-dive on one section, not the same talk → "No" is
  still honest, but be ready to explain the difference if asked.
- **Level:** `02` and `04` → Intermediate. `01` and `03` → Any/Beginner.
- **Additional resources:** highest-leverage item for a first-time speaker. Plan in
  `shared-speaker-fields.md`.

## Order of operations

1. **First:** verify the VERIFY items in each file (claims you will say on stage).
2. Record the 3–5 min speaker video (script skeleton in `shared-speaker-fields.md`).
3. Personalize all descriptions — own words, own horror stories (the Teams-channel
   scheduling story is yours; no reviewer has heard it).
4. **Submit main (`03` or `04`) by 11 Oct** — main closes a week before co-located.
5. Submit `01` and `02` by 18 Oct.
6. If main is accepted (7 Dec) and you also got a co-located lightning accepted
   (14 Dec): fine — different angles. If identical content ever collides, withdraw
   the weaker one.

## Source-of-truth facts in these drafts (from the thesis repo)

- 4-node K3s cluster (1 control plane, GPU node, service node, storage node), SQLite datastore
- 1× NVIDIA TITAN Xp (12 GB) shared into fractional GPUs via Volcano/HAMi; RTX cards 12–24 GB elsewhere
- Stack: K3s, Volcano, Kube-Ray, JupyterHub, MLflow, SeaweedFS (S3 + CSI RWX), Harbor,
  Keycloak (1 realm, 6 OIDC clients, GitHub IdP), Traefik, Ansible bootstrap, Helm + CI/CD
- CNCF project maturity: K3s = sandbox, Volcano = incubating, Harbor = graduated, Keycloak = incubating
- "Before" state: scheduling via Teams channel posts, per-machine Conda envs, manual dataset shuffling
