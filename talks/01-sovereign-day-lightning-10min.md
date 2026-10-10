# Open Sovereign AI + Cloud Day — Lightning Talk (10 min, 1 speaker)

Status: DRAFT — personalize before submitting
Sessionize: co-located form → event "Open Sovereign AI + Cloud Day" → topic "Sovereignty in Practice"

## Paste-ready fields

**Session Title**

No Cloud, No Vendors: A Public University's Sovereign AI Lab on Open Source

**Description (≤1000 chars)**

<!-- DESCRIPTION-BEGIN -->
Public universities need GPU compute for AI research but face rising cloud bills, data-residency pressure, and no budget for vendor lock-in. At the Department of Applied Informatics, Comenius University Bratislava, we built a sovereign AI compute platform entirely from open source, running on four consumer-grade machines owned by the department. This lightning talk shows how K3s, Volcano, Keycloak, Harbor, SeaweedFS, and JupyterHub combine into a multi-user research platform where datasets never leave the building, identities stay under university control, and every layer is replaceable. Expect an honest report from production: what sovereignty costs, what it saves, and what we would choose again.
<!-- DESCRIPTION-END -->

**Benefits to the ecosystem**

Sovereign AI is usually debated at national-cloud scale, while public-sector organizations stall earlier: they lack a working pattern for small, vendor-free AI compute. This talk contributes a replicable reference built entirely from CNCF and open source projects, with configurations published for reuse. It also feeds field evidence back to K3s, Volcano, and Keycloak about operating outside enterprise data centers, for users with zero staff and zero license budget.

**Other fields**

- Is this a case study? → **Yes**
- Level → Any
- Submitted this talk for KC+CNC EU 2027? → **No** (main submission, if any, is the consolidation case study — different angle)
- Open Source Projects Used → from `shared-speaker-fields.md`

## Talk outline (10 × 60s beats)

1. **0:00–1:00** The situation: a department with GPUs, researchers queueing through a
   Teams channel, and a cloud quote nobody can sign.
2. **1:00–2:30** Sovereignty decoded for a lab: data residency, identity under our roof,
   replaceable supply chain — the same three letters as for nations, student-budget scale.
3. **2:30–5:30** The stack tour: K3s control plane on six owned machines, Keycloak realm
   with university + GitHub identities, Harbor for images, SeaweedFS for datasets,
   JupyterHub as the front door.
4. **5:30–7:30** What sovereignty costs: you are the SLA. Outages, upgrades, backups,
   2 a.m. disks-full stories.
5. **7:30–9:00** What it saves: license-zero, egress-zero, lock-in-zero — with numbers.
6. **9:00–10:00** Fork it: repository link, three takeaways, one honest warning.

## Verify before submitting

- [ ] "Four consumer-grade machines" matches final defense state of the cluster
- [ ] Department/institution naming is what you are allowed to say publicly
- [ ] Cost numbers for beat 5 exist (even rough: hardware one-off vs. 2 years of GPU cloud quotes)
- [ ] Repo/manifests link is public — "published for reuse" must be true

## Personalize before submitting

- [ ] Rewrite in your voice; keep your own anecdote for beat 4 (disk-full clean-ups are in the thesis problem statement)
- [ ] Read aloud once; lightning must be speakable in 10 min with breathing room
